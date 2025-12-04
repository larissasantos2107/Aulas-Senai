import { BrowserRouter, Routes, Route } from "react-router-dom";
import Login from "./pages/Login";
import Produtos from "./pages/Produtos";
import CriarProduto from "./pages/CriarProduto";
import EditarProduto from "./pages/EditarProduto";
import Movimentacoes from "./pages/Movimentacoes";
import PrivateRoute from "./components/PrivateRoute";
import Home from "./pages/home";

export default function App() {
  return (
    <BrowserRouter>
      <Routes>

        {/* LOGIN */}
        <Route path="/" element={<Login />} />

        {/* ROTAS PRIVADAS */}
        <Route element={<PrivateRoute />}>
          <Route path="/home" element={<Home />} />
          <Route path="/produtos" element={<Produtos />} />
          <Route path="/produtos/novo" element={<CriarProduto />} />
          <Route path="/produtos/editar/:id" element={<EditarProduto />} />
          <Route path="/movimentacoes" element={<Movimentacoes />} />
        </Route>

      </Routes>
    </BrowserRouter>
  );
}
