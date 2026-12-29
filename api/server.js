import express from 'express';
import pg from 'pg';

const app = express();
const db = new pg.Pool({ connectionString: process.env.DATABASE_URL });
app.use(express.json());

app.get('/health', async (req, res) => {
  const { rows } = await db.query('SELECT NOW() AS agora');
  res.json({ ok: true, banco: rows[0].agora });
});

app.post('/chamados', async (req, res) => {
  const { titulo, descricao, categoria, prioridade = 'media', solicitante_id } = req.body ?? {};

  if (!titulo || !descricao || !solicitante_id) {
    return res.status(400).json({ erro: 'titulo, descricao e solicitante_id são obrigatórios' });
  }

  const { rows } = await db.query(
    `INSERT INTO chamados (titulo, descricao, categoria, prioridade, solicitante_id)
     VALUES ($1, $2, $3, $4, $5)
     RETURNING *`,
    [titulo, descricao, categoria, prioridade, solicitante_id]
  );

  res.status(201).json(rows[0]);
});

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`API em http://localhost:${port}`));