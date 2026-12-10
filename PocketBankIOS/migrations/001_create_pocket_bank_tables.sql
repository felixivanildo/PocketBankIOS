BEGIN;

CREATE TABLE home_state (
    id SMALLINT PRIMARY KEY CHECK (id = 1),
    available_balance NUMERIC(14, 2) NOT NULL,
    savings_balance NUMERIC(14, 2) NOT NULL,
    savings_goal_name TEXT NOT NULL,
    savings_goal_amount NUMERIC(14, 2) NOT NULL,
    pending_missions BIGINT NOT NULL,
    completed_challenges BIGINT NOT NULL,
    total_challenges BIGINT NOT NULL,
    reward TEXT NOT NULL
);

CREATE TABLE investments (
    id UUID PRIMARY KEY,
    home_state_id SMALLINT NOT NULL DEFAULT 1
        REFERENCES home_state (id) ON DELETE CASCADE,
    investment_name TEXT NOT NULL,
    investment_acronym TEXT NOT NULL,
    invested_amount NUMERIC(14, 2) NOT NULL,
    invested_at TIMESTAMPTZ NOT NULL,
    liquidity_rule TEXT NOT NULL CHECK (
        liquidity_rule IN (
            'daily',
            'at_maturity',
            'after_business_days',
            'after_calendar_days',
            'unspecified'
        )
    ),
    liquidity_days INTEGER,
    CHECK (
        (
            liquidity_rule IN ('after_business_days', 'after_calendar_days')
            AND liquidity_days IS NOT NULL
            AND liquidity_days >= 0
        )
        OR (
            liquidity_rule IN ('daily', 'at_maturity', 'unspecified')
            AND liquidity_days IS NULL
        )
    )
);

CREATE TABLE missions (
    id UUID PRIMARY KEY,
    home_state_id SMALLINT NOT NULL DEFAULT 1
        REFERENCES home_state (id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    child_name TEXT NOT NULL,
    reward NUMERIC(14, 2) NOT NULL,
    created_by_child BOOLEAN NOT NULL,
    start_date TIMESTAMPTZ NOT NULL,
    end_date TIMESTAMPTZ NOT NULL,
    category TEXT NOT NULL CHECK (category IN ('Casa', 'Estudos', 'Saúde', 'Outros')),
    recurrence TEXT NOT NULL CHECK (recurrence IN ('Única', 'Diária', 'Semanal', 'Mensal')),
    icon TEXT NOT NULL,
    status TEXT NOT NULL CHECK (
        status IN (
            'Pendente',
            'Sugestão pendente',
            'Aguardando aprovação',
            'Aprovada',
            'Rejeitada'
        )
    ),
    submission_message TEXT,
    rejection_reason TEXT,
    approved_at TIMESTAMPTZ
);

CREATE TABLE rewards (
    id UUID PRIMARY KEY,
    home_state_id SMALLINT NOT NULL DEFAULT 1
        REFERENCES home_state (id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    price NUMERIC(14, 2) NOT NULL,
    icon TEXT NOT NULL,
    received BOOLEAN NOT NULL
);

CREATE TABLE bingo_challenges (
    id BIGINT PRIMARY KEY,
    home_state_id SMALLINT NOT NULL DEFAULT 1
        REFERENCES home_state (id) ON DELETE CASCADE,
    task TEXT NOT NULL,
    reward TEXT NOT NULL,
    reward_value NUMERIC(14, 2),
    completed BOOLEAN NOT NULL,
    reward_granted BOOLEAN NOT NULL
);

CREATE TABLE balance_movements (
    balance_operation_id UUID PRIMARY KEY,
    home_state_id SMALLINT NOT NULL DEFAULT 1
        REFERENCES home_state (id) ON DELETE CASCADE,
    balance_icon_name TEXT,
    operation_description TEXT,
    operation_type TEXT,
    operation_when TIMESTAMPTZ NOT NULL,
    operation_amount NUMERIC(14, 2) NOT NULL,
    is_entrance BOOLEAN NOT NULL,
    related_investment_id UUID REFERENCES investments (id) ON DELETE SET NULL
);

COMMIT;
