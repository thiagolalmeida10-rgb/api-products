const express = require("express");
const db = require("./src/db");

const app = express();

app.use(express.json());

app.get("/", (req, res) => {
  res.json({
    message: "API de produtos funcionando!",
  });
});

app.get("/produtos", async (req, res) => {
  try {
    const [produtos] = await db.query(
      "SELECT * FROM produtos"
    );

    res.json(produtos);
  } catch (error) {
    console.error(error);

    res.status(500).json({
      error: "Erro ao buscar produtos",
    });
  }
});

app.post("/produtos", async (req, res) => {
  try {
    const { nome, preco } = req.body;

    const [result] = await db.execute(
      "INSERT INTO produtos (nome, preco) VALUES (?, ?)",
      [nome, preco]
    );

    res.status(201).json({
      id: result.insertId,
      nome,
      preco,
    });
  } catch (error) {
    console.error(error);

    res.status(500).json({
      error: "Erro ao cadastrar produto",
    });
  }
});

app.listen(3000, () => {
  console.log("API rodando na porta 3000");
});