import LeapsInBounds.Proofs.Z14129.GenMod

/-- Read-only expansion of the 13 compressed source blocks. This command does
not elaborate the expanded source, which is checked in the original modules. -/
def main (args : List String) : IO Unit := do
  let [output] := args | throw (IO.userError "need one output directory")
  IO.FS.createDirAll output
  let mut blocks := 0
  for base in ["AssemblyInv", "Merged"] do
    let input ← IO.FS.readFile s!"src/LeapsInBounds/Proofs/Z14129/{base}.lean"
    let mut items := 0
    for line in input.splitOn "\n" do
      if line.startsWith "¡gen " then
        let [_, s, size] := line.splitOn "\"" | throw (IO.userError "syntax")
        let some n := size.trimAscii.toString.toNat? | throw (IO.userError "bad length")
        let source := G91.dzStr s n
        unless source.utf8ByteSize == n do throw (IO.userError "size mismatch")
        items := items + 1
        blocks := blocks + 1
        let name := s!"{base}-{items}.lean.txt"
        IO.FS.writeFile (System.FilePath.mk output / name) source
        IO.println s!"{name} {n} bytes"
  unless blocks == 13 do throw (IO.userError "wrong number of blocks")
  IO.println "PASS 13 source blocks"
