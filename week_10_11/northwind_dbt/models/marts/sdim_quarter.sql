SELECT q AS quarter_id, q AS quarter_no, 'Q' || q AS quarter_label
FROM generate_series(1,4) AS q
