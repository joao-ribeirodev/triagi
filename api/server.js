import express from 'express';
import pg from 'pg';

const app = express();
const db = new pg.Pool({ connectionString: process.env.DATABASE_URL });
app.use(express.json());

app.get('/health', async (req, res) => {
  const { rows } = await db.query('SELECT NOW() AS agora');
  res.json({ ok: true, banco: rows[0].agora });
});

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`API em http://localhost:${port}`));