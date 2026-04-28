#!/bin/bash

# env
export HOSTNAME=ccfdao.dev
export NAMESPACE=dao-testnet
export COMMON_NAMESPACE=common-testnet

# common
export LOG_LEVEL=info

export PDS_HOSTNAME=web5.$HOSTNAME
export DAO_HOSTNAME=app.$HOSTNAME
export INDEXER_VOTE_HOSTNAME=indexer-vote.$HOSTNAME
export INDEXER_BIND_HOSTNAME=indexer-bind.$HOSTNAME
export INDEXER_DAO_HOSTNAME=indexer-dao.$HOSTNAME

export PDS_HOSTNAME_=${PDS_HOSTNAME//./-}
export DAO_HOSTNAME_=${DAO_HOSTNAME//./-}
export INDEXER_VOTE_HOSTNAME_=${INDEXER_VOTE_HOSTNAME//./-}
export INDEXER_BIND_HOSTNAME_=${INDEXER_BIND_HOSTNAME//./-}
export INDEXER_DAO_HOSTNAME_=${INDEXER_DAO_HOSTNAME//./-}

export CKB_URL=https://testnet.ckb.dev/
export INDEXER_DID_URL=https://did-indexer.bbsfans.dev
export RELAYER_URL=wss://relayer.bbsfans.dev/xrpc/com.atproto.sync.subscribeRepos
export INDEXER_BIND_URL=http://indexer-bind.common-testnet.svc.cluster.local:32596
export INDEXER_VOTE_URL=http://indexer-vote.common-testnet.svc.cluster.local:32599
export INDEXER_DAO_URL=http://indexer-dao.common-testnet.svc.cluster.local:32600


# dao
export DAO_VERSION=v0.3.0
export DAO_PORT=32504

# pds
export PDS_VERSION=v0.2.9
export PDS_PORT=32503
export PDS_ADMIN_PASSWORD=***
export PDS_JWT_SECRET=***
export PDS_PLC_ROTATION_KEY_K256_PRIVATE_KEY_HEX=***
export AWS_ENDPOINT=https://oss-cn-hongkong.aliyuncs.com
export AWS_ACCESS_KEY_ID=***
export AWS_SECRET_ACCESS_KEY=***
export AWS_DEFAULT_REGION=cn-hongkong
export AWS_PROVIDE_NAME=aliyun-oss
export AWS_BUCKET=dao-testnet-1

export START_HEIGHT=20554000

# indexer-bind
export INDEXER_BIND_VERSION=v0.3.1
export INDEXER_BIND_PORT=32596

# indexer-vote
export VOTE_VERSION=v0.1.17
export VOTE_PORT=32599

# indexer-dao
export INDEXER_DAO_VERSION=v0.1.17
export INDEXER_DAO_PORT=32600