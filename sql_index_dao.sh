#!/bin/bash

export PGPASSWORD='***' && psql -U indexer_dao_testnet -h pgm-j6cr92vg97y67rvh.pg.rds.aliyuncs.com -p 5432 -d indexer_dao_testnet -f indexer-dao/init.sql
