import { useEffect, useState } from "react";
import api from "../api";
import Header from "../components/header";
import "../styles/Movimentacoes.css";

export default function Movimentacoes() {
  const [produtos, setProdutos] = useState([]);
  const [movimentacoes, setMovimentacoes] = useState([]);
  const [produtoId, setProdutoId] = useState("");
  const [quantidade, setQuantidade] = useState("");
  const [tipo, setTipo] = useState(""); 
  async function carregarProdutos() {
    const res = await api.get("/produtos/");
    setProdutos(res.data);
  }

  async function carregarMovimentacoes() {
    const res = await api.get("/movimentacoes/");
    setMovimentacoes(res.data);
  }

  useEffect(() => {
    carregarProdutos();
    carregarMovimentacoes();
  }, []);

  function registrarMovimentacao(e) {
    e.preventDefault();

    if (!produtoId || !tipo || !quantidade) {
      alert("Preencha todos os campos!");
      return;
    }

    const qtd = Number(quantidade);

    setProdutos((prev) =>
      prev.map((p) => {
        if (p.id === Number(produtoId)) {
          return {
            ...p,
            quantity:
              tipo === "entrada"
                ? p.quantity + qtd
                : p.quantity - qtd >= 0
                ? p.quantity - qtd
                : p.quantity,
          };
        }
        return p;
      })
    );

    const produto = produtos.find((p) => p.id === Number(produtoId));

    setMovimentacoes((prev) => [
      {
        id: Date.now(),
        product_name: produto?.name || "Produto",
        movement_type: tipo === "entrada" ? "IN" : "OUT",
        quantity: qtd,
        responsible: "Sistema",
        created_at: new Date().toISOString(),
      },
      ...prev,
    ]);

    alert("Movimentação registrada!");

    setQuantidade("");
    setTipo("");
  }

  function formatarData(dataIso) {
    const data = new Date(dataIso);
    return data.toLocaleString("pt-BR");
  }

  return (
    <>
      <Header />

      <div className="mov-container">
        <h2>Movimentação de Produtos</h2>

        <form className="mov-form" onSubmit={registrarMovimentacao}>
          <label>Produto</label>

          <select
            value={produtoId}
            onChange={(e) => setProdutoId(e.target.value)}
          >
            <option value="">Selecione</option>
            {produtos.map((p) => (
              <option key={p.id} value={p.id}>
                {p.name} — Estoque: {p.quantity}
              </option>
            ))}
          </select>

          <label>Tipo</label>

          <div className="tipo-buttons">
            <button
              type="button"
              className={tipo === "entrada" ? "ativo" : ""}
              onClick={() => setTipo("entrada")}
            >
              Entrada
            </button>

            <button
              type="button"
              className={tipo === "saida" ? "ativo" : ""}
              onClick={() => setTipo("saida")}
            >
              Saída
            </button>
          </div>

          <label>Quantidade</label>

          <input
            type="number"
            min="1"
            value={quantidade}
            onChange={(e) => setQuantidade(e.target.value)}
          />

          <button type="submit" className="btn-registrar">
            Registrar
          </button>
        </form>

        <hr />

        <h3>Histórico de Movimentações</h3>

        <table className="mov-table">
          <thead>
            <tr>
              <th>Produto</th>
              <th>Tipo</th>
              <th>Qtd</th>
              <th>Responsável</th>
              <th>Data / Hora</th>
            </tr>
          </thead>

          <tbody>
            {movimentacoes.map((m) => (
              <tr key={m.id}>
                <td>{m.product_name}</td>
                <td>{m.movement_type === "IN" ? "Entrada" : "Saída"}</td>
                <td>{m.quantity}</td>
                <td>{m.responsible}</td>
                <td>{formatarData(m.created_at)}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </>
  );
}
