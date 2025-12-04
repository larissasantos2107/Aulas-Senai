//Bloco de código reutilizavel, a fim de ficar disponinível sempre que necessário.

//function nome da função + parametros e {}
//Para que uma função seja executada eu preciso chama-la

function saudar(){
    alert("Parabéns vocês voltaram a vida normal, espero!")
}

//Passagem de parametros

function soma(a, b){
    //Retorno para quem chamou a função
    return a + b
}

function somaVarios(a = 0, b = 0, c = 0, d = 0){
    return a + b + c + d

}

//Arrow Function, é colocar uma funcionalidade curta em uma única linha de código.

const dividir = (v1, v2) => v1/v2

//Manipulação de String
//upper

function converteMaiusculo(texto){
    return texto.toUpperCase();
}

//remove espaços

function removeEspacos(fraseComEspaco){
    return fraseComEspaco.trim();
}

saudar();

let resultado = soma(10,30)
document.write(`O resultado da soma é de ${resultado}<br>`)

let resposta = somaVarios(100, 100, 100, 200)
document.write(`O resultado da soma de varios é de ${resposta}<br>`)

document.write(`O resultado da arrow function é de ${dividir(100,2)}<br>`)

let frase = prompt("Digite uma frase")
let fraseMaiuscula = converteMaiusculo(frase)
document.write(`A frase em maiusculo é: ${fraseMaiuscula} <br>`)

let fraseComEspaco = prompt("Digite uma frase")
let fraseSomEspaco =  removeEspacos(fraseComEspaco)
document.write(`A frase sem espaço é: ${fraseComEspaco}<br>`)