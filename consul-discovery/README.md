# Consul service discovery

Historical reference only. Do not deploy this stack.

This example shows how Registrator once watched the Docker socket and updated
a Consul catalog for an NGINX proxy. The proxy image uses a [retired image
format](https://docs.docker.com/engine/deprecated/#pushing-and-pulling-with-image-manifest-v2-schema-1).
The socket mount gives the Registrator container control over the Docker host.

For a new deployment, start with [Consul Template](https://developer.hashicorp.com/consul/docs/automate/consul-template)
and register services directly with Consul.
