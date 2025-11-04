kubectl -n staging run curl --image=curlimages/curl -it --rm --restart=Never -- `
  sh -c 'for i in $(seq 1 60); do echo -n "$i: "; curl -s nginx-deployment; sleep 1; done'