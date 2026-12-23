-- FinControl: estrutura do banco (PostgreSQL)

CREATE TABLE IF NOT EXISTS usuario (
    id                   SERIAL PRIMARY KEY,
    nome                 VARCHAR(255) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    senha                VARCHAR(255) NOT NULL,
    tipo_usuario         VARCHAR(255) NOT NULL,
    criado_em            TIMESTAMP    NOT NULL,
    reset_token          VARCHAR(255),
    reset_token_expiracao TIMESTAMP
);

CREATE TABLE IF NOT EXISTS categoria (
    id        SERIAL PRIMARY KEY,
    nome      VARCHAR(100) NOT NULL,
    tipo      VARCHAR(20)  NOT NULL,
    criado_em TIMESTAMP    NOT NULL
);

CREATE TABLE IF NOT EXISTS receita (
    id           BIGSERIAL PRIMARY KEY,
    descricao    VARCHAR(255),
    observacao   VARCHAR(255),
    valor        NUMERIC(38, 2),
    data_receita DATE,
    categoria_id INTEGER REFERENCES categoria (id),
    usuario_id   INTEGER NOT NULL REFERENCES usuario (id),
    criado_em    TIMESTAMP
);

CREATE TABLE IF NOT EXISTS despesa (
    id           SERIAL PRIMARY KEY,
    descricao    VARCHAR(255),
    observacao   VARCHAR(255),
    valor        DOUBLE PRECISION,
    data_despesa DATE,
    categoria_id INTEGER REFERENCES categoria (id),
    usuario_id   INTEGER NOT NULL REFERENCES usuario (id),
    criado_em    TIMESTAMP
);
