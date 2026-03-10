-- Revisar si performance_schema está activo
SHOW VARIABLES LIKE 'performance_schema';

SELECT EVENT_NAME, COUNT_STAR
FROM performance_schema.events_statements_summary_global_by_event_name
WHERE EVENT_NAME LIKE 'statement/sql/%'
ORDER BY COUNT_STAR DESC
LIMIT 15;
