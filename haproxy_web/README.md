# HAProxy with three visit counters

Run `docker compose up -d --wait` in this directory. The first run downloads
the [simple-web image](https://hub.docker.com/r/yeasy/simple-web) for your platform.
Refresh <http://127.0.0.1:8080/> to see each backend's address and its own
visit count. The request source is HAProxy. Probes use `/healthz` and leave
the counters unchanged.

Open <http://127.0.0.1:7070/> with the demo login `user` / `pass` to see
backend health. These local ports replace the old host bindings on 80 and 70.
Run `docker compose down` to stop this demo and discard its in-container counters.
