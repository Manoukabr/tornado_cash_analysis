-- ============================================================
-- Tornado Cash — Extraction des logs Ethereum
-- Période P3 : Après la levée des sanctions
-- Fenêtre    : 21/03/2025 (inclus) → 01/10/2026 (exclu)
-- Source     : bigquery-public-data.crypto_ethereum.logs
-- ============================================================

SELECT
    block_timestamp,
    transaction_hash,
    address,
    topics[SAFE_OFFSET(0)] AS event_topic
FROM
    `bigquery-public-data.crypto_ethereum.logs`
WHERE
    address IN (
        '0x12d66f87a04a9e220743712ce6d9bb1b5616b8fc', -- Pool 0.1 ETH
        '0x47ce0c6ed5b0ce3d3a51fdb1c52dc66a7c3c2936', -- Pool 1   ETH
        '0x910cbd523d972eb0a6f4cae4618ad62622b39dbf', -- Pool 10  ETH
        '0xa160cdab225685da1d56aa342ad8841c3b53f291'  -- Pool 100 ETH
    )
    AND block_timestamp >= '2025-03-21 00:00:00'
    AND block_timestamp <  '2026-10-01 00:00:00'
ORDER BY
    block_timestamp ASC;
