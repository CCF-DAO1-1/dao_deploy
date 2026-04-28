#!/bin/bash

envsubst < indexer-dao/cert.yaml | kubectl -n $COMMON_NAMESPACE apply -f -

envsubst < indexer-dao/sts.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
envsubst < indexer-dao/ingress.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
envsubst < indexer-dao/svc.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
envsubst < indexer-dao/svc_node_port.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
