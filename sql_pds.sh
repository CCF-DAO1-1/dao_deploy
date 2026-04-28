#!/bin/bash

export PGPASSWORD='***' && psql -U pds_testnet -h pgm-j6cr92vg97y67rvh.pg.rds.aliyuncs.com -p 5432 -d pds_testnet -f pds/init_up.sql
export PGPASSWORD='***' && psql -U pds_testnet -h pgm-j6cr92vg97y67rvh.pg.rds.aliyuncs.com -p 5432 -d pds_testnet -f pds/account_deactivation_up.sql
export PGPASSWORD='***' && psql -U pds_testnet -h pgm-j6cr92vg97y67rvh.pg.rds.aliyuncs.com -p 5432 -d pds_testnet -f pds/ckb.sql
export PGPASSWORD='***' && psql -U pds_testnet -h pgm-j6cr92vg97y67rvh.pg.rds.aliyuncs.com -p 5432 -d pds_testnet -f pds/statistics.sql
