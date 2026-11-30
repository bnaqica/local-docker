-- Demo source database for the Debezium Postgres connector.
-- REPLICATION lets the user stream the WAL; owning the table lets Debezium create its publication.
CREATE USER connect_demo_local WITH PASSWORD 'local' REPLICATION;
CREATE DATABASE connect_demo_db OWNER connect_demo_local;

\connect connect_demo_db connect_demo_local

CREATE TABLE customers (
    id         BIGSERIAL PRIMARY KEY,
    first_name TEXT        NOT NULL,
    last_name  TEXT        NOT NULL,
    email      TEXT        NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

INSERT INTO customers (first_name, last_name, email) VALUES
    ('Ada',   'Lovelace', 'ada@example.com'),
    ('Alan',  'Turing',   'alan@example.com'),
    ('Grace', 'Hopper',   'grace@example.com');
