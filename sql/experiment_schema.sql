
-- ============================================================
-- JioMart Smart Discovery Experiment
-- Proposed Educational Database Schema
-- ============================================================

-- Experiment Assignments
-- One user can have one assignment per experiment.

CREATE TABLE experiment_assignments (
    user_id VARCHAR(50) NOT NULL,
    experiment_id VARCHAR(50) NOT NULL,
    experiment_group VARCHAR(20) NOT NULL,
    assignment_timestamp TIMESTAMP NOT NULL,

    PRIMARY KEY (user_id, experiment_id),

    CHECK (experiment_group IN ('Control', 'Treatment'))
);


-- Search Events
-- Records customer searches and local delivery context.

CREATE TABLE search_events (
    search_id VARCHAR(50) PRIMARY KEY,
    user_id VARCHAR(50) NOT NULL,
    experiment_id VARCHAR(50) NOT NULL,
    search_query VARCHAR(255),
    pincode VARCHAR(10),
    result_count INTEGER,
    event_timestamp TIMESTAMP NOT NULL,

    CHECK (result_count IS NULL OR result_count >= 0),

    FOREIGN KEY (user_id, experiment_id)
        REFERENCES experiment_assignments(user_id, experiment_id)
);


-- Product Interactions
-- Records clicks, add-to-cart and availability events.

CREATE TABLE product_interactions (
    event_id VARCHAR(50) PRIMARY KEY,
    user_id VARCHAR(50) NOT NULL,
    experiment_id VARCHAR(50) NOT NULL,
    product_id VARCHAR(50) NOT NULL,
    event_name VARCHAR(50) NOT NULL,
    event_timestamp TIMESTAMP NOT NULL,

    CHECK (
        event_name IN (
            'product_clicked',
            'add_to_cart',
            'product_unavailable'
        )
    ),

    FOREIGN KEY (user_id, experiment_id)
        REFERENCES experiment_assignments(user_id, experiment_id)
);


-- Orders
-- Records completed customer purchases.

CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    user_id VARCHAR(50) NOT NULL,
    experiment_id VARCHAR(50) NOT NULL,
    order_value DECIMAL(12,2),
    purchase_timestamp TIMESTAMP NOT NULL,

    CHECK (order_value IS NULL OR order_value >= 0),

    FOREIGN KEY (user_id, experiment_id)
        REFERENCES experiment_assignments(user_id, experiment_id)
);

-- ============================================================
-- End of Proposed Schema
-- ============================================================
