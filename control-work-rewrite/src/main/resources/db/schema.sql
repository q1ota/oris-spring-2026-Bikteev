CREATE TABLE IF NOT EXISTS categories (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(255) NOT NULL,
    slug        VARCHAR(255) NOT NULL UNIQUE,
    description VARCHAR(1000),
    image_url   VARCHAR(500)
);

CREATE TABLE IF NOT EXISTS products (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(255) NOT NULL,
    description VARCHAR(2000),
    price       DECIMAL(12, 2) NOT NULL,
    brand       VARCHAR(100),
    image_url   VARCHAR(500),
    available   BOOLEAN      NOT NULL DEFAULT TRUE,
    category_id BIGINT       NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories (id)
);

CREATE TABLE IF NOT EXISTS product_specs (
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    spec_key   VARCHAR(255) NOT NULL,
    spec_value VARCHAR(500) NOT NULL,
    product_id BIGINT       NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
);
