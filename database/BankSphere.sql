create database BankSphere;

use BankSphere;

CREATE TABLE Utilizadores (
    Id_Utilizador INT AUTO_INCREMENT PRIMARY KEY,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL,
    Tipo ENUM('cliente', 'admin') DEFAULT 'cliente',
    Estado ENUM('ativo', 'inativo', 'bloqueado') DEFAULT 'ativo',
    Data_Criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE Clientes (
    Id_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Id_Utilizador INT NOT NULL UNIQUE,
    Nome VARCHAR(150) NOT NULL,
    NIF CHAR(9) NOT NULL UNIQUE,
    Data_Nascimento DATE NOT NULL,
    Telefone VARCHAR(20),
    Morada VARCHAR(255),
    Codigo_Postal VARCHAR(10),
    Cidade VARCHAR(100),
    FOREIGN KEY (Id_Utilizador) REFERENCES Utilizadores(Id_Utilizador)
);


CREATE TABLE Contas (
    Id_Conta INT AUTO_INCREMENT PRIMARY KEY,
    Id_Cliente INT NOT NULL,
    Numero_Conta VARCHAR(30) NOT NULL UNIQUE,
    IBAN VARCHAR(34) NOT NULL UNIQUE,
    Tipo ENUM('corrente', 'poupanca') DEFAULT 'corrente',
    Saldo DECIMAL(15,2) DEFAULT 0.00,
    Moeda VARCHAR(3) DEFAULT 'EUR',
    Estado ENUM('ativa', 'bloqueada', 'encerrada') DEFAULT 'ativa',
    Data_Abertura TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Id_Cliente) REFERENCES Clientes(Id_Cliente)
);


CREATE TABLE Cartoes (
    Id_Cartao INT AUTO_INCREMENT PRIMARY KEY,
    Id_Conta INT NOT NULL,
    Numero_Cartao VARCHAR(30) NOT NULL UNIQUE,
    Tipo ENUM('debito', 'credito') DEFAULT 'debito',
    Validade DATE NOT NULL,
    Estado ENUM('ativo', 'bloqueado', 'expirado') DEFAULT 'ativo',
    FOREIGN KEY (Id_Conta) REFERENCES Contas(Id_Conta)
);


CREATE TABLE Beneficiarios (
    Id_Beneficiario INT AUTO_INCREMENT PRIMARY KEY,
    Id_Cliente INT NOT NULL,
    Nome VARCHAR(150) NOT NULL,
    IBAN VARCHAR(34) NOT NULL,
    Banco VARCHAR(100),
    Data_Adicao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Id_Cliente) REFERENCES Clientes(Id_Cliente)
);


CREATE TABLE Transacoes (
    Id_Transacao INT AUTO_INCREMENT PRIMARY KEY,
    Id_Conta INT NOT NULL,
    Tipo ENUM(
        'deposito',
        'levantamento',
        'transferencia_enviada',
        'transferencia_recebida',
        'pagamento'
    ) NOT NULL,
    Valor DECIMAL(15,2) NOT NULL,
    Descricao VARCHAR(255),
    Estado ENUM('pendente', 'concluida', 'cancelada', 'falhada')
        DEFAULT 'concluida',
    Data_Transacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Id_Conta) REFERENCES Contas(Id_Conta)
);


CREATE TABLE Pagamentos (
    Id_Pagamento INT AUTO_INCREMENT PRIMARY KEY,
    Id_Transacao INT NOT NULL,
    Entidade VARCHAR(100) NOT NULL,
    Referencia VARCHAR(30) NOT NULL,
    Valor DECIMAL(15,2) NOT NULL,
    Data_Pagamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Id_Transacao) REFERENCES Transacoes(Id_Transacao)
);


CREATE TABLE Emprestimos (
    Id_Emprestimo INT AUTO_INCREMENT PRIMARY KEY,
    Id_Cliente INT NOT NULL,
    Valor DECIMAL(15,2) NOT NULL,
    Taxa_Juros DECIMAL(5,2) NOT NULL,
    Prazo_Meses INT NOT NULL,
    Prestacao_Mensal DECIMAL(15,2),
    Estado ENUM('simulado', 'pendente', 'aprovado', 'rejeitado')
        DEFAULT 'simulado',
    Data_Pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Id_Cliente) REFERENCES Clientes(Id_Cliente)
);


CREATE TABLE Notificacoes (
    Id_Notificacao INT AUTO_INCREMENT PRIMARY KEY,
    Id_Utilizador INT NOT NULL,
    Titulo VARCHAR(150) NOT NULL,
    Mensagem TEXT NOT NULL,
    Lida BOOLEAN DEFAULT FALSE,
    Data_Criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Id_Utilizador) REFERENCES Utilizadores(Id_Utilizador)
);



