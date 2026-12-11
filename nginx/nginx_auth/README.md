# NGINX with HTTP Basic authentication

Run `docker compose up -d --wait` in this directory. The first run downloads
the [simple-web image](https://hub.docker.com/r/yeasy/simple-web) for your platform.
Open <http://127.0.0.1/> and sign in with `user` and `pass`. Refresh to
increment the visit counter. Run `docker compose down` to stop the demo.

Only the proxy publishes a port. NGINX checks the credentials and removes
the Authorization header before forwarding the request to the web container.
This example uses plain HTTP and demo credentials. Keep it on loopback.
