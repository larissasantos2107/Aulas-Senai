import { Link, useNavigate } from "react-router-dom";
import { House } from "lucide-react";
import { useEffect, useState } from "react";
import "../styles/header.css";

export default function Header() {
  const navigate = useNavigate();
  const [userName, setUserName] = useState("");

  useEffect(() => {
    const storedUser = localStorage.getItem("user_name");
    if (storedUser) {
      setUserName(storedUser);
    }
  }, []);

  function handleLogout() {
    localStorage.removeItem("access_token");
    localStorage.removeItem("user_name");
    navigate("/");
  }

  return (
    <header className="app-header">
      <div className="header-left">
        <Link to="/home" className="home-icon">
          <House size={28} />
        </Link>
        <h1>Dashboard</h1>
      </div>

      <div className="header-right">
        <span className="user-name">Olá, {userName}</span>
        <button className="logout-btn" onClick={handleLogout}>
          Logout
        </button>
      </div>
    </header>
  );
}
