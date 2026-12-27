-- sdkwork:migration
-- id: 0001_missory_reference_indexes
-- engine: postgres
-- module: missory
-- purpose: Revert the reference/tenant supporting indexes.
-- reversible: true
-- rollback: down-migration
-- transactional: false
-- lock: share-update-exclusive (DROP INDEX CONCURRENTLY does not block reads/writes)
-- lock_timeout: 5s
-- statement_timeout: 60min

SET lock_timeout = '5s';
SET statement_timeout = '60min';

DROP INDEX CONCURRENTLY IF EXISTS idx_missory_relationship_person_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_missory_memory_person_id;
