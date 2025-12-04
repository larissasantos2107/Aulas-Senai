import { useEffect, useState } from "react";
import api from "../api";
import { Link } from "react-router-dom";
import Header from "../components/header";
import { Trash2 } from "lucide-react";
import "../styles/Produtos.css";

export default function Produtos() {
  const [produtos, setProdutos] = useState([]);
  const [busca, setBusca] = useState("");

  // ✅ CARREGAR COM OU SEM BUSCA
  async function carregar(term = "") {
    const res = await api.get("/produtos/", {
      params: term ? { search: term } : {}
    });
    setProdutos(res.data);
  }

  useEffect(() => {
    carregar();
  }, []);

  // ✅ CONFIRMAR BUSCA
  function handleBuscar(e) {
    e.preventDefault();
    carregar(busca);
  }

  async function excluirProduto(id) {
    const confirmar = window.confirm("Tem certeza que deseja excluir este produto?");
    if (!confirmar) return;

    try {
      await api.delete(`/produtos/${id}/`);
      setProdutos((prev) => prev.filter((p) => p.id !== id));
      alert("Produto excluído com sucesso!");
    } catch (err) {
      alert("Erro ao excluir o produto!");
      console.error(err);
    }
  }

  return (
    <>
      <Header />

      <div className="produtos-container">
        <h2>Produtos</h2>

        {/* ✅ CAMPO DE BUSCA */}
        <form className="busca-form" onSubmit={handleBuscar}>
          <input
            type="text"
            placeholder="Buscar produto pelo nome"
            value={busca}
            onChange={(e) => setBusca(e.target.value)}
          />
          <button type="submit">Buscar</button>
        </form>

        <Link className="btn" to="/produtos/novo">
          + Novo Produto
        </Link>

        <table>
          <thead>
            <tr>
              <th>Nome</th>
              <th>Qtd</th>
              <th>Mínimo</th>
              <th>Status</th>
              <th>Ações</th>
            </tr>
          </thead>

          <tbody>
            {produtos.length === 0 ? (
              <tr>
                <td colSpan="5">Nenhum produto encontrado</td>
              </tr>
            ) : (
              produtos.map((p) => (
                <tr key={p.id}>
                  <td>{p.name}</td>
                  <td>{p.quantity}</td>
                  <td>{p.min_quantity}</td>
                  <td>
                    {p.quantity < p.min_quantity ? (
                      <span className="alerta">⚠ Baixo</span>
                    ) : (
                      "OK"
                    )}
                  </td>
                  <td className="acoes">
                    <Link to={`/produtos/editar/${p.id}`} className="btn-editar">
                      Editar
                    </Link>

                    <button
                      className="btn-excluir"
                      title="Excluir"
                      onClick={() => excluirProduto(p.id)}
                    >
                      <Trash2 size={18} />
                    </button>
                  </td>
                </tr>
              ))
            )}
          </tbody>
        </table>
      </div>
    </>
  );
}
