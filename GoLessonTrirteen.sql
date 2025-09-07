CREATE TABLE IF NOT EXISTS users (
                                     id         SERIAL,
                                     name       TEXT NOT NULL,
                                     email      TEXT UNIQUE NOT NULL,
                                     age        INT CHECK (age >= 0),
    is_active  BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
    );

CREATE TABLE IF NOT EXISTS orders (
                                      id      SERIAL,
                                      product TEXT NOT NULL,
                                      amount  INT NOT NULL,
                                      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                      user_id INT,
                                      PRIMARY KEY (id),
    FOREIGN KEY (user_id) REFERENCES users (id)
    );