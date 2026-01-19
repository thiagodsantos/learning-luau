local Pessoa = {}
Pessoa.__index = Pessoa

export type Pessoa = {
    nome: string,
    idade: number,
    saudar: (self: Pessoa) -> string
}

function Pessoa.new(nome: string, idade: number): Pessoa
    local self = setmetatable({
        nome = nome,
        idade = idade
    }, Pessoa)
    return self
end

function Pessoa:saudar(): string
    return `Olá, {self.nome}! Você tem {self.idade} anos.`
end

function Pessoa:festa(): string
    return self.idade >= 18 and "Pode entrar na festa!" or "Volte quando crescer."
end

return Pessoa
