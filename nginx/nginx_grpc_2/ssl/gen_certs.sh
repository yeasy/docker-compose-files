#!/bin/sh
set -eu
cd "$(dirname "$0")"

# These public demo keys must never be used outside this local example.
for n in 1 2; do
    openssl req -x509 -days 3650 -key "server$n.key" -out "server$n.crt" \
        -subj "/CN=nginx$n" -addext "subjectAltName=DNS:nginx$n" \
        -addext "basicConstraints=critical,CA:FALSE"
done
cp server1.crt ../grpc/hello/server1.crt
