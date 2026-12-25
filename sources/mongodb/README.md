# Source: MongoDB
- Container `mongo-source` (:27017), single-node replica set `rs0` (initiated by healthcheck).
- Seed data: `bash sources/mongodb/init.sh` (collection `demo.orders`).
- Connector: `connectors/source-mongodb.json` → topic `mongo.demo.orders`.
