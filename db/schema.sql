CREATE TABLE IF NOT EXISTS usuarios (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome        TEXT NOT NULL,
    email       TEXT NOT NULL UNIQUE, 
    senha_hash  TEXT NOT NULL,
    perfil      TEXT NOT NULL DEFAULT 'usuario'
                CHECK (perfil IN ('usuario', 'tecnico'))
);

CREATE TABLE IF NOT EXISTS chamados (
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    titulo          TEXT NOT NULL,
    descricao       TEXT NOT NULL,
    categoria       TEXT,
    prioridade      TEXT NOT NULL DEFAULT 'media'
                    CHECK (prioridade IN('baixa', 'media', 'alta')),
    status          TEXT NOT NULL DEFAULT 'aberto'
                    CHECK (status IN ('aberto', 'em_andamento', 'fechado')),
    solicitante_id  INTEGER NOT NULL REFERENCES usuarios(id),
    tecnico_id      INTEGER REFERENCES usuarios(id),
    criado_em       TIMESTAMPTZ NOT NULL DEFAULT now(),
    atualizado_em   TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS comentarios (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    chamado_id  INTEGER NOT NULL REFERENCES chamados(id) ON DELETE CASCADE,
    autor_id    INTEGER NOT NULL REFERENCES usuarios(id), 
    texto       TEXT NOT NULL,
    criado_em   TIMESTAMPTZ NOT NULL DEFAULT now()
);