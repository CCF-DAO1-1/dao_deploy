#!/bin/bash

export PGPASSWORD='***' && psql -U dao_app_testnet -h pgm-j6cr92vg97y67rvh.pg.rds.aliyuncs.com -p 5432 -d dao_app_testnet -f dao/admin.sql
