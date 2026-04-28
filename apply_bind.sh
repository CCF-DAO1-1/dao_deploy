#!/bin/bash

envsubst < indexer-bind/cert.yaml | kubectl -n $COMMON_NAMESPACE apply -f -

envsubst < indexer-bind/sts.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
envsubst < indexer-bind/ingress.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
envsubst < indexer-bind/svc.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
envsubst < indexer-bind/svc_node_port.yaml | kubectl -n $COMMON_NAMESPACE apply -f -
