CREATE TABLE banks (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL
);

CREATE TABLE accounts (
    id BIGSERIAL PRIMARY KEY,
    fio VARCHAR(255) NOT NULL
);

CREATE TABLE residents (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE resident_accounts (
    account_id BIGINT NOT NULL,
    resident_id BIGINT NOT NULL,
    PRIMARY KEY (account_id, resident_id),
    FOREIGN KEY (account_id) REFERENCES accounts(id) ON DELETE CASCADE,
    FOREIGN KEY (resident_id) REFERENCES residents(id) ON DELETE CASCADE
);

CREATE TABLE cards (
    id BIGSERIAL PRIMARY KEY,
    pan BIGINT NOT NULL UNIQUE,
    exp_date VARCHAR(10) NOT NULL,
    cvv INT NOT NULL,
    account_id BIGINT NOT NULL,
    bank_id BIGINT NOT NULL,
    FOREIGN KEY (account_id) REFERENCES accounts(id) ON DELETE CASCADE,
    FOREIGN KEY (bank_id) REFERENCES banks(id)
);

CREATE TABLE transaction_details (
    id BIGSERIAL PRIMARY KEY
);

CREATE TABLE transactions (
    id BIGSERIAL PRIMARY KEY,
    amount DOUBLE PRECISION NOT NULL,
    tx_date TIMESTAMP NOT NULL DEFAULT NOW(),
    from_card_id BIGINT,
    to_card_id BIGINT,
    transaction_id BIGINT,
    FOREIGN KEY (from_card_id) REFERENCES cards(id),
    FOREIGN KEY (to_card_id) REFERENCES cards(id),
    FOREIGN KEY (transaction_id) REFERENCES transaction_details(id)
);