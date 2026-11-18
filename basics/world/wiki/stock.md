# Stock

The warehouse's stock list: <http://node1:30080/> (and `/api/stock` for the numbers). It runs on our Kubernetes cluster in the cloud: kube1 is the cloud's managed control plane (in the [cloud console](http://cloud/)), node1 our worker.

From the bastion: `kubectl -n stock get all`. The app's code is in a ConfigMap, one per version.

If we haven't got a cluster at the moment, there's no stock list either.
