# NetFlow with Elasticsearch 1.7

Historical reference only. Do not deploy this stack.

The pipeline uses a [retired image format](https://docs.docker.com/engine/deprecated/#pushing-and-pulling-with-image-manifest-v2-schema-1)
for Elasticsearch, a Logstash 1.5 configuration and a Kibana 4.1 dashboard.
Keep the old export as a reference. Do not mount an existing Elasticsearch
data directory into this stack.

For a new collector, follow the [Elastic NetFlow integration](https://www.elastic.co/docs/reference/integrations/netflow).
