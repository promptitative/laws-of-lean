import LawsOfLean

/-!
Writes `REPORT.md` from the ledger and fails if the ledger is malformed: a duplicate id, or a
flaw that does not match its verdict. Run with `lake exe report`.
-/

open LawsOfLean

def verdicts : List String := ["proved", "witnessed", "computed", "repaired", "refuted", "premise"]

def chapters : List Chapter :=
  [.preface] ++ (List.range 48).map (fun n => .ch (n + 1)) ++ [.cross]

def cell (s : String) : String := (s.replace "|" "\\|").replace "\n" " "

def countBy (cs : List Claim) (v : String) : Nat := (cs.filter (·.verdict.tag == v)).length

def row (label : String) (cs : List Claim) : String :=
  s!"| {label} | {cs.length} | " ++ " | ".intercalate (verdicts.map (toString ∘ countBy cs)) ++
  s!" | {(cs.filter (·.flaw.isSome)).length} | {(cs.filter (·.minor)).length} |"

def jstr (s : String) : String :=
  "\"" ++ (s.foldl (fun acc c =>
    acc ++ (match c with
      | '"' => "\\\""
      | '\\' => "\\\\"
      | '\n' => "\\n"
      | '\t' => "\\t"
      | c => if c.toNat < 32 then "" else c.toString)) "") ++ "\""

def chapterOrder : Chapter → Nat
  | .preface => 0
  | .ch n => n
  | .cross => 49

def claimJson (c : Claim) : String :=
  "{" ++ ", ".intercalate [
    s!"\"id\": {jstr c.id}",
    s!"\"chapter\": {chapterOrder c.chapter}",
    s!"\"section\": {jstr c.section_}",
    s!"\"text\": {jstr c.text}",
    s!"\"kind\": {jstr c.kind.label}",
    s!"\"reading\": {jstr c.reading}",
    s!"\"verdict\": {jstr c.verdict.tag}",
    s!"\"flaw\": " ++ (match c.flaw with | some f => jstr f.label | none => "null"),
    s!"\"minor\": {c.minor}",
    s!"\"note\": {jstr c.note}"] ++ "}"

def leanFiles : IO (List System.FilePath) := do
  let dir ← System.FilePath.readDir "LawsOfLean"
  return ("LawsOfLean.lean" :: (dir.toList.map (·.path)).filter (·.extension == some "lean"))

def main : IO UInt32 := do
  let cs := allClaims
  let ids := cs.map (·.id)
  let dups := ids.filter (fun i => (ids.filter (· == i)).length > 1) |>.eraseDups
  let bad := cs.filter (!·.wellFormed)
  if !dups.isEmpty then
    IO.eprintln s!"duplicate ids: {dups}"; return 1
  if !bad.isEmpty then
    IO.eprintln s!"flaw does not match verdict, or flaw without note: {bad.map (·.id)}"; return 1
  for ch in chapters do
    let rows := cs.filter (·.chapter == ch)
    if !(rows.any (·.prop.isSome)) then
      IO.eprintln s!"no checked entry for {ch.label}"
      return 1
  if cs.any (fun c => !chapters.contains c.chapter || c.reading.isEmpty || c.text.isEmpty) then
    IO.eprintln "unknown law or empty reading"
    return 1
  -- Source statistics.
  let files ← leanFiles
  let mut lines := 0
  let mut thms := 0
  for f in files do
    let src ← IO.FS.readFile f
    let ls := src.trimAsciiEnd.toString.splitOn "\n"
    lines := lines + ls.length
    thms := thms + (ls.filter fun l => l.startsWith "theorem " || l.startsWith "lemma ").length
  let flawed := cs.filter (·.flaw.isSome)
  let mut md := "# The 48 Laws of Power in Lean\n\n"
  md := md ++ "Selected arguments, advice and examples from the preface and all 48 laws. Read each result with its stated interpretation. Numbers in hypothetical models are illustrative. The historical accounts and psychological predictions have not been independently verified.\n\n"
  md := md ++ "Lean checks conditional deductions (`proved`), possible examples (`witnessed`) and arithmetic (`computed`). A `repaired` inference has a counterexample and a proved alternative. A `refuted` inference has a counterexample alone. A `premise` records a claim in words and carries no proof.\n\n"
  md := md ++ s!"**{cs.length} entries** · **{flawed.length} inference gaps** · {thms} theorems · {lines} lines of Lean\n\n"
  md := md ++ "## By law\n\n| Part | Entries | Proved | Witnessed | Computed | Repaired | Refuted | Premise | Flaws | of which minor |\n|---|---|---|---|---|---|---|---|---|---|\n"
  for ch in chapters do
    md := md ++ row ch.label (cs.filter (·.chapter == ch)) ++ "\n"
  md := md ++ row "**Total**" cs ++ "\n\n"
  md := md ++ "## By flaw\n\n| Flaw | Count | of which minor |\n|---|---|---|\n"
  let flawKinds := (flawed.filterMap (·.flaw)).eraseDups
  for fl in flawKinds do
    let xs := flawed.filter (·.flaw == some fl)
    md := md ++ s!"| {fl.label} | {xs.length} | {(xs.filter (·.minor)).length} |\n"
  md := md ++ "\n## Inferences with counterexamples\n\n`repaired`: a counterexample to the stated inference and a proof of a narrower one. `refuted`: false as stated, with no repair offered.\n\n"
  for ch in chapters do
    let fs := flawed.filter (·.chapter == ch)
    unless fs.isEmpty do
      md := md ++ s!"### {ch.label}\n\n"
      for c in fs do
        let fl := (c.flaw.map Flaw.label).getD "" ++ (if c.minor then ", minor" else "")
        md := md ++ s!"- **`{c.id}`** ({fl}, {c.verdict.tag}). *{c.text}* {c.note}\n"
      md := md ++ "\n"
  md := md ++ "## The full ledger\n\n"
  for ch in chapters do
    let xs := cs.filter (·.chapter == ch)
    unless xs.isEmpty do
      md := md ++ s!"### {ch.label}\n\n| Id | Section | Kind | Verdict | Claim | Reading |\n|---|---|---|---|---|---|\n"
      for c in xs do
        md := md ++ s!"| `{c.id}` | {cell c.section_} | {c.kind.label} | {c.verdict.tag} | {cell c.text} | {cell c.reading} |\n"
      md := md ++ "\n"
  IO.FS.writeFile "REPORT.md" (md.trimAsciiEnd.toString ++ "\n")
  IO.FS.createDirAll "site/data"
  IO.FS.writeFile "site/data/claims.json"
    ("[\n" ++ ",\n".intercalate (cs.map claimJson) ++ "\n]\n")
  IO.println s!"{cs.length} entries, {flawed.length} gaps, {thms} theorems, {lines} lines"
  for v in verdicts do
    IO.println s!"  {v}: {countBy cs v}"
  IO.println "wrote REPORT.md"
  return 0
