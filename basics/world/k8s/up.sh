#!/usr/bin/env bash
# The cluster's apps, for the standard world (warren up runs this with KUBECONFIG set): the warehouse's
# stock list, on node1:30080.
set -eu
kubectl apply -f stock.yaml
kubectl -n stock create configmap stock-app-v1 --from-file=app.py=stock-v1.py --dry-run=client -o yaml | kubectl apply -f -
kubectl -n stock rollout status deploy/stock --timeout=300s
