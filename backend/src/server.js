const { port } = require('./config/env');
const pool = require('./db/pool');
const app = require('./app');

async function start() {
  try {
    await pool.query('SELECT 1');
    console.log('Ligação à base de dados OK');
  } catch (err) {
    // Neste commit inicial a API arranca mesmo sem BD, para testar o /health
    console.warn('Aviso: sem ligação à base de dados:', err.message);
  }
  app.listen(port, () => console.log(`API BankSphere em http://localhost:${port}/api`));
}

start();
