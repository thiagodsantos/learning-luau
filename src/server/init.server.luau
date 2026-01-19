
local Pessoa = require("@shared/Pessoa")

local joao = Pessoa.new("João", 18)

print(joao:saudar())
print(joao:festa())