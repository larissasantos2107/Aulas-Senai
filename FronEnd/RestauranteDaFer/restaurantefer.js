function CalcularTotal(){
    let precoPrato = parseFloat(document.getElementById("prato").value);
    let quantidade = parseInt(document.getElementById("quantidade").value);

    if(precoPrato === 0 || quantidade < 0){
        alert("Deu ruim");
        document.getElementById("resultado").textContent = "Verifique as seleções"
    }
    else{
        let total = precoPrato * quantidade
        document.getElementById("resultado").textContent = `O valor total é de ${total}`
    }
}