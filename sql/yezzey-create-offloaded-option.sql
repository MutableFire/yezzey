CREATE EXTENSION yezzey;
CREATE TABLE create_offloaded_option (i int)
WITH (appendonly=true, offloaded=true) DISTRIBUTED BY (i);
INSERT INTO create_offloaded_option SELECT generate_series(1, 100);
SELECT count(*) FROM create_offloaded_option;
SELECT sum(local_bytes) = 0 AND sum(external_bytes) > 0 AS written_remotely
FROM yezzey_offload_relation_status('create_offloaded_option');
DROP TABLE create_offloaded_option;
DROP EXTENSION yezzey;
