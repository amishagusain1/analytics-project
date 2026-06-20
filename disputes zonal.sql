CREATE OR REPLACE VIEW v_fraud_dispute_analytics AS
SELECT 
    trans_num AS dispute_id,
    state,
    is_fraud,
    CAST(amt AS DECIMAL(10,2)) AS dispute_amount,
    
    -- Your Team Assignment logic:
    CASE 
        WHEN is_fraud = 1 THEN 'Specialized Fraud Taskforce'
        WHEN state IN ('NY', 'NJ', 'MA', 'PA') THEN 'Northeast Operations'
        WHEN state IN ('CA', 'WA', 'OR', 'NV') THEN 'West Coast Operations'
        WHEN state IN ('TX', 'FL', 'GA', 'NC') THEN 'Southern Operations'
        ELSE 'General Support Queue'
    END AS assigned_team,

    -- Your Resolution Estimation logic:
    CASE 
        WHEN is_fraud = 1 AND state IN ('CA', 'NY') THEN 14  
        WHEN is_fraud = 1 THEN 7                             
        ELSE 2                                               
    END AS resolution_time_days

FROM staging_credit_card_disputes;

SELECT * FROM v_fraud_dispute_analytics LIMIT 10;


