CREATE ROLE debezium WITH LOGIN REPLICATION PASSWORD 'debezium';

CREATE TABLE public.account (
    account_id BIGINT PRIMARY KEY,
    owner_id BIGINT NOT NULL,
    status TEXT NOT NULL,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

INSERT INTO public.account (account_id, owner_id, status)
VALUES
    (10042, 17, 'active'),
    (10043, 23, 'blocked');

GRANT CONNECT ON DATABASE bank TO debezium;
GRANT USAGE ON SCHEMA public TO debezium;
GRANT SELECT ON TABLE public.account TO debezium;
CREATE PUBLICATION account_publication FOR TABLE public.account;
