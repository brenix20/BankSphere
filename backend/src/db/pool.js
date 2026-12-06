const mysql = require('mysql2/promise');
const { db } = require('../config/env');

// Pool de ligações reutilizáveis. Usar sempre queries parametrizadas (?).
const pool = mysql.createPool({
  ...db,
  waitForConnections: true,
  connectionLimit: 10,
  decimalNumbers: true, // DECIMAL devolve number em vez de string
});

module.exports = pool;
