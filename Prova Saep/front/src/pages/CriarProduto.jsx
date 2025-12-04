import { useState } from "react";
import api from "../api";
import Header from "../components/Header";
import "../styles/CriarProduto.css";

export default function CriarProduto() {
  const [name, setName] = useState("");
  const [description, setDescription] = useState("");
  const [quantity, setQuantity] = useState(0);
  const [minQuantity, setMinQuantity] = useState(1);
  const [weight, setWeight] = useState(0);
  const [size, setSize] = useState("");

  const handleCreate = async (e) => {
    e.preventDefault();

    const token = localStorage.getItem("access");

    try {
      await api.post(
        "/produtos/",
        {
          name,
          description,
          quantity,
          min_quantity: minQuantity,
          weight,
          size,
        },
        {
          headers: { Authorization: `Bearer ${token}` },
        }
      );

      alert("Produto criado com sucesso!");
      window.location.href = "/produtos";
    } catch {
      alert("Erro ao criar produto.");
    }
  };

  return (
    <>
      <Header />

      <div className="criar-produto-container">
        <h1>Criar Produto</h1>

        <form onSubmit={handleCreate}>
          <input
            type="text"
            placeholder="Nome"
            value={name}
            onChange={(e) => setName(e.target.value)}
            required
          />

          <textarea
            placeholder="Descrição"
            value={description}
            onChange={(e) => setDescription(e.target.value)}
          />

          <input
            type="number"
            placeholder="Quantidade"
            value={quantity}
            onChange={(e) => setQuantity(Number(e.target.value))}
          />

          <input
            type="number"
            placeholder="Estoque mínimo"
            value={minQuantity}
            onChange={(e) => setMinQuantity(Number(e.target.value))}
          />

          <input
            type="number"
            placeholder="Peso"
            value={weight}
            onChange={(e) => setWeight(Number(e.target.value))}
          />

          <input
            type="text"
            placeholder="Tamanho"
            value={size}
            onChange={(e) => setSize(e.target.value)}
          />

          <button type="submit">Criar</button>
        </form>
      </div>
    </>
  );
}
