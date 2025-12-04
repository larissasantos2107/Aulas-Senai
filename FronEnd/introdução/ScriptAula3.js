//Algoritmos
//Abstração: Entender um problema real e ver uma solução computacional
//Estrutura de Dados: Declaração das variaveis para performar o código
//let(Valores flexiveis, posso manipular durante a execução),
//const(Valores fixos, ou "crachados")
//var(É a forma legada de como interagir com as variaveis)
//Array(É uma única variavel que tem vários valores dentro dele. Acomposição é indexada)
//Simplicidade: Manutenivel - documentação, tem que ter um código legivel, de facíl manutenção que tenha a melhor performace possivel
//Modularidade: Funções e Orientação a Objeto é como dividimos o código a ponto dele ser reutilizavél


//Declaração é feita com []

numeros = [10,20,30,40,50]

nomes = ["Rafa", "Jiu", "Lucas", "Duda", "Lari", "Ge"]

for (let indice in numeros){
    document.write(`${indice} ,`)
}
document.write(`<p> Valores do Array`)
for (let indice in numeros){
    document.write(`${indice} ,`)
}

// Editar valores expecificos

numeros[2] = 50

//Percorrer Array: o comando mais apropriado é o forEach

document.write(`<p> Usando ForEach<br>`)
numeros.forEach(function(valor){
    document.write(`${valor}<br><br>`)
})

nomes.forEach(item => document.write(`${item} <p>`))

//Para inserir um valor no final do Array eu posso usar o comando PUSH

numeros.push(60)
nomes.push("Deh")

document.write(`${nomes}<br><br>`)
document.write(`${numeros}<br><br>`)


//Inserindo um elemento inicial ao meu Array

numeros.unshift(0)
document.write(`${numeros}<br><br>`)

//Excluindo o último elemento do Array

numeros.pop()
document.write(`${numeros}<br><br>`)

//Excluindo o primeiro elemento

nomes.shift()
document.write(`${nomes}<br><br>`)


//Função callback: MAP, Filter and Find
//MAP: EU declaro uma segunda variavél para obter uma resposta de tratativa de um Array original

let metade = numeros.map(n => n / 2)
document.write(`${metade}<br><br>`)

//Manipulação de texto

let grandao = nomes.map(nome => nome.toUpperCase())
document.write(`${grandao}<br><br>`)

//Filter: filtra todos os valores do Array que atendam uma condição

let numDiv3 = numeros.filter(function(numero){
    return numero % 3 === 0
})
document.write(`${numDiv3}<br><br>`)

//Find: percorre o Array inteiro e PARA no 1 primeiro valor que atender a condição

let primeiroPar = numeros.find(function(numeros){
    return numeros % 2 === 0
})
document.write(`${primeiroPar}<br><br>`)

//Spread: Concatenação de 2 Array

livrosP = ["Percy Jackson", "Diario de um banana", "O pequeno princepe"]
livrosC = ["Os 7 maridos de Evilyn Hugo", "Uma chama entre as cinzas", "Como eu era antes de você"]
let catalogo = [...livrosP, ...livrosC]
document.write(catalogo)
