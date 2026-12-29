CREATE USER 'results_app'@'127.0.0.1'
IDENTIFIED BY 'Nihaj_HDIT_B-03';

GRANT SELECT, INSERT, UPDATE, DELETE
ON icst_results.*
TO 'results_app'@'127.0.0.1';