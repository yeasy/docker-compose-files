# NGINX with HTTP Basic authentication

From this directory, run `docker compose up --build -d`. The first build
fetches a pinned revision of [simple-web](https://github.com/yeasy/simple-web).
Open <http://127.0.0.1/> and sign in with `user` and `pass`. Refresh to
increment the visit counter. Run `docker compose down` to stop the demo.

Only the proxy publishes a port. NGINX checks the credentials and removes
the Authorization header before forwarding the request to the web container.
This example uses plain HTTP and demo credentials. Keep it on loopback.
