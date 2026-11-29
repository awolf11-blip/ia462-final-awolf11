# Network Segmentation Recommended Strategy

Place the container on a dedicated user bridge network. Attach only this container and workloads that need to communicate with it. Put unrelated containers on separate networks. Containers on the same bridge network can communicate with one another.
