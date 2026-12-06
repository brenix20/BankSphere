// Erro "esperado" com código HTTP. O errorHandler transforma-o em resposta JSON.
class AppError extends Error {
  constructor(status, message) {
    super(message);
    this.status = status;
  }
}

module.exports = AppError;
