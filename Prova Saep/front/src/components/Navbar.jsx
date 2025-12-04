import { Link, useNavigate } from "react-router-dom";

export default function Navbar() {
  const navigate = useNavigate();

  function logout() {
    localStorage.removeItem("access");
    navigate("/");
  }

  return (
    <nav className="navbar">
      <Link to="/produtos">Produtos</Link>
      <Link to="/movimentacoes">Movimentações</Link>
      <button onClick={logout}>Sair</button>
    </nav>
  );
}