import { useEffect, useState } from "react";
import { useParams, useNavigate } from "react-router-dom";
import api from "../api";
import Header from "../components/header";
import "../styles/EditarProduto.css";

export default function EditarProduto() {
  const { id } = useParams();
  const navigate = useNavigate();

  const [produto, setProduto] = useState({
    name: "",
    category: "",
    quantity: 0,
    weight: "",
    description: "",
    min_quantity: 0,
  });

  useEffect(() => {
    async function carregarProduto() {
      try {
        const res = await api.get(`/produtos/${id}/`);
        setProduto(res.data);
      } catch (err) {
        alert("Erro ao carregar produto");
        console.error(err);
      }
    }

    carregarProduto();
  }, [id]);

  function handleChange(e) {
    const { name, value } = e.target;
    setProduto({ ...produto, [name]: value });
  }

  async function handleSubmit(e) {
    e.preventDefault();

    try {
      await api.put(`/produtos/${id}/`, produto);
      alert("Produto atualizado com sucesso!");
      navigate("/produtos");
    } catch (err) {
      alert("Erro ao atualizar produto!");
      console.error(err);
    }
  }

  return (
    <>
      <Header />

      <div className="editar-container">
        <h2>Editar Produto</h2>

        <form onSubmit={handleSubmit} className="editar-form">
          <input
            type="text"
            name="name"
            placeholder="Nome"
            value={produto.name}
            onChange={handleChange}
            required
          />

          <input
            type="text"
            name="category"
            placeholder="Categoria"
            value={produto.category}
            onChange={handleChange}
          />

          <input
            type="number"
            name="quantity"
            placeholder="Quantidade"
            value={produto.quantity}
            onChange={handleChange}
          />

          <input
            type="number"
            name="min_quantity"
            placeholder="Estoque mínimo"
            value={produto.min_quantity}
            onChange={handleChange}
          />

          <input
            type="text"
            name="weight"
            placeholder="Peso"
            value={produto.weight}
            onChange={handleChange}
          />

          <textarea
            name="description"
            placeholder="Descrição"
            value={produto.description}
            onChange={handleChange}
          />

          <button type="submit">Salvar Alterações</button>
        </form>
      </div>
    </>
  );
}
