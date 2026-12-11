# Packetbeat 1.0.1 dashboards

Historical reference only. Do not deploy this stack.

The bundled dashboards and index template target Kibana 4.3 and
Elasticsearch 2.1. The capture container runs in privileged mode on the
host network and can observe host traffic.

For a new deployment, follow the [Packetbeat Docker guide](https://www.elastic.co/docs/reference/beats/packetbeat/running-on-docker)
and grant only the capabilities required for capture.
