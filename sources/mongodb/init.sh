#!/usr/bin/env bash
# Seeds demo.orders after the replica set is up.
docker exec mongo-source mongosh --quiet --eval 'db.getSiblingDB("demo").orders.insertMany([{_id:1,item:"Keyboard",total:19.99},{_id:2,item:"Mouse",total:49.5}])'
