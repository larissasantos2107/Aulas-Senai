import "../styles/home.css";
import { Link } from "react-router-dom";
import Header from "../components/header";

export default function Home() {
  return (
    <div className="home-container">
      <Header />

      <div className="home-cards">
        <Link to="/produtos/novo" className="card">
          <h2>Cadastrar Produto</h2>
        </Link>

        <Link to="/movimentacoes" className="card">
          <h2>Movimentação</h2>
        </Link>

        <Link to="/produtos" className="card">
          <h2>Gerenciar Produtos</h2>
        </Link>
      </div>
    </div>
  );
}
