# Pipelines
Each combo = `make up SRC=<s> SINK=<k> && make connectors SRC=<s> SINK=<k>` (run from repo root).
Verify with `verify.sh` in each folder (inserts a row in the source, polls the sink).

| Pipeline | Status |
|---|---|
| postgres-to-mongodb | scaffolded |
| oracle-to-postgres | scaffolded (heavy: Oracle image) |
