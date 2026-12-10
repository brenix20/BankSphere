
CREATE DATABASE gestao_bancaria;

USE gestao_bancaria;

-- 1. UTILIZADORES
CREATE TABLE utilizadores (
    id_utilizador INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    tipo ENUM('cliente', 'admin') DEFAULT 'cliente',
    estado ENUM('ativo', 'inativo', 'bloqueado') DEFAULT 'ativo',
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. CLIENTES
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    id_utilizador INT NOT NULL UNIQUE,
    nome VARCHAR(150) NOT NULL,
    nif CHAR(9) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    telefone VARCHAR(20),
    morada VARCHAR(255),
    codigo_postal VARCHAR(10),
    cidade VARCHAR(100),
    FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id_utilizador)
);

-- 3. CONTAS BANCARIAS
CREATE TABLE contas (
    id_conta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    numero_conta VARCHAR(30) NOT NULL UNIQUE,
    iban VARCHAR(34) NOT NULL UNIQUE,
    tipo ENUM('corrente', 'poupanca') DEFAULT 'corrente',
    saldo DECIMAL(15,2) DEFAULT 0.00,
    moeda VARCHAR(3) DEFAULT 'EUR',
    estado ENUM('ativa', 'bloqueada', 'encerrada') DEFAULT 'ativa',
    data_abertura TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- 4. CARTOES BANCARIOS
CREATE TABLE cartoes (
    id_cartao INT AUTO_INCREMENT PRIMARY KEY,
    id_conta INT NOT NULL,
    numero_cartao VARCHAR(30) NOT NULL UNIQUE,
    tipo ENUM('debito', 'credito') DEFAULT 'debito',
    validade DATE NOT NULL,
    estado ENUM('ativo', 'bloqueado', 'expirado') DEFAULT 'ativo',
    FOREIGN KEY (id_conta) REFERENCES contas(id_conta)
);

-- 5. BENEFICIARIOS
CREATE TABLE beneficiarios (
    id_beneficiario INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    nome VARCHAR(150) NOT NULL,
    iban VARCHAR(34) NOT NULL,
    banco VARCHAR(100),
    data_adicao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- 6. TRANSACOES
CREATE TABLE transacoes (
    id_transacao INT AUTO_INCREMENT PRIMARY KEY,
    id_conta INT NOT NULL,
    tipo ENUM(
        'deposito',
        'levantamento',
        'transferencia_enviada',
        'transferencia_recebida',
        'pagamento'
    ) NOT NULL,
    valor DECIMAL(15,2) NOT NULL,
    descricao VARCHAR(255),
    estado ENUM('pendente', 'concluida', 'cancelada', 'falhada')
        DEFAULT 'concluida',
    data_transacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_conta) REFERENCES contas(id_conta)
);

-- 7. PAGAMENTOS
CREATE TABLE pagamentos (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_transacao INT NOT NULL,
    entidade VARCHAR(100) NOT NULL,
    referencia VARCHAR(30) NOT NULL,
    valor DECIMAL(15,2) NOT NULL,
    data_pagamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_transacao) REFERENCES transacoes(id_transacao)
);

-- 8. EMPRESTIMOS
CREATE TABLE emprestimos (
    id_emprestimo INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    valor DECIMAL(15,2) NOT NULL,
    taxa_juros DECIMAL(5,2) NOT NULL,
    prazo_meses INT NOT NULL,
    prestacao_mensal DECIMAL(15,2),
    estado ENUM('simulado', 'pendente', 'aprovado', 'rejeitado')
        DEFAULT 'simulado',
    data_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- 9. NOTIFICACOES
CREATE TABLE notificacoes (
    id_notificacao INT AUTO_INCREMENT PRIMARY KEY,
    id_utilizador INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    mensagem TEXT NOT NULL,
    lida BOOLEAN DEFAULT FALSE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id_utilizador)
);
