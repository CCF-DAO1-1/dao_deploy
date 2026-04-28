#!/bin/bash

export PGPASSWORD='***' && psql -U vote_testnet -h pgm-j6cr92vg97y67rvh.pg.rds.aliyuncs.com -p 5432 -d vote_testnet -f indexer-vote/init.sql
