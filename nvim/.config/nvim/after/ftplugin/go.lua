vim.opt_local.expandtab = false
vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2

vim.cmd.compiler("go")
vim.opt_local.makeprg = "go vet ."
vim.opt_local.errorformat = table.concat({
  "%-G#%.%#",               -- pomiń nagłówek "# example.com/pkg"
  "%Evet:\\ %f:%l:%c:\\ %m",-- vet: plik.go:l:c: komunikat  <-- to naprawia %f
  "%Evet:\\ %f:%l:\\ %m",   -- to samo bez kolumny
  "%E%f:%l:%c:\\ %m",       -- zwykłe błędy kompilatora, bez prefiksu
  "%E%f:%l:\\ %m",
  "%C%*\\s%m",              -- wcięta kontynuacja komunikatu
  "%-G%.%#",                -- resztę ignoruj
}, ",")
