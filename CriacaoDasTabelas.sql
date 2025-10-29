USE Restaurante;

CREATE TABLE Tbl_Categoria (
	categoriaId INT PRIMARY KEY AUTO_INCREMENT,
    NomeCategoria VARCHAR(50) NOT NULL UNIQUE,
    TipoItem ENUM('Prato','Bebida','Outro') NOT NULL DEFAULT 'Outro'
);

CREATE TABLE Tbl_Produto (
	ProdutoId INT PRIMARY KEY AUTO_INCREMENT,
	NomeProduto VARCHAR(100) NOT NULL,
    DescricaoProduto TEXT,
    PrecoUnitario DECIMAL(10,2) NOT NULL,
    QuantidadePorcao DECIMAL (10,2) DEFAULT 1.0,
    UnidadeMedida VARCHAR(20) DEFAULT 'UNIDADE',
    Disponivel BOOLEAN DEFAULT TRUE,
    CategoriaId INT NOT NULL,
    
    FOREIGN KEY (CategoriaId) REFERENCES Tbl_Categoria(CategoriaId)
);


CREATE TABLE Tbl_Mesa (
	MesaId INT PRIMARY KEY AUTO_INCREMENT,
    NumeroMesa VARCHAR(10) NOT NULL UNIQUE,
    CapacidadePessoas INT,
    LocalizacaoMesa VARCHAR(50),
    StatusMesa ENUM ('Livre','Ocupada','Reservada','Manutenção') default 'Livre'
);

CREATE TABLE Tbl_Comanda (
	ComandaId INT PRIMARY KEY AUTO_INCREMENT,
    MesaId INT not null,
    DataHoraAbertura DATETIME NOT NULL,
    DataHoraFechamento DATETIME,
    StatusComanda ENUM('Aberta','Em Pagamento','Fechada','Cancelada') NOT NULL default 'Aberta',
	ValorTotal DECIMAL(10,2) DEFAULT 0.0,
    LimiteConsumo DECIMAL(10,2) DEFAULT 0.00,
    Observacoes Text,

	FOREIGN KEY (MesaId) references Tbl_Mesa(MesaId)
);


CREATE TABLE Tbl_Comanda_Item (
	ComandaItemId INT PRIMARY KEY AUTO_INCREMENT,
    ComandaId INT NOT NULL,
    ProdutoId INT NOT NULL,
    Quantidade DECIMAL(10,2) NOT NULL,
    PrecoUnitario DECIMAL(10,2) NOT NULL,
    ObservacaoItem VARCHAR (255),
    DataHoraPedido DATETIME NOT NULL,
    
    UNIQUE (ComandaId, ProdutoId, DataHoraPedido),
    
    FOREIGN KEY (ComandaId) REFERENCES Tbl_Comanda(ComandaId),
    FOREIGN KEY (ProdutoId) REFERENCES Tbl_Produto(ProdutoId)
);

CREATE TABLE Tbl_Forma_Pagamento (
    FormaPagamentoID INT PRIMARY KEY AUTO_INCREMENT,
    NomeForma VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Tbl_Pagamento (
    PagamentoID INT PRIMARY KEY AUTO_INCREMENT,
    ComandaID INT NOT NULL,
    FormaPagamentoID INT NOT NULL,
    ValorPagamento DECIMAL(10, 2) NOT NULL,
    DataHoraPagamento DATETIME NOT NULL,
    StatusPagamento ENUM('Aprovado', 'Pendente', 'Cancelado') NOT NULL DEFAULT 'Aprovado',
    
    FOREIGN KEY (ComandaID) REFERENCES Tbl_Comanda(ComandaID),
    FOREIGN KEY (FormaPagamentoID) REFERENCES Tbl_Forma_Pagamento(FormaPagamentoID)
);