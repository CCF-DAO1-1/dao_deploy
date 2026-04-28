#!/bin/bash

envsubst < indexer-vote/cert.yaml | kubectl -n $COMMON_NAMESPACE apply -f -

envsubst < indexer-vote/sts.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
envsubst < indexer-vote/ingress.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
envsubst < indexer-vote/svc.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
envsubst < indexer-vote/svc_node_port.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
