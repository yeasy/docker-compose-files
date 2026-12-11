ARG FABRIC_IMG_TAG=latest
FROM golang:1.26.12 AS toolchain
FROM yeasy/hyperledger-fabric:${FABRIC_IMG_TAG}

# Keep the Fabric CLI and builder layout for each network version.
COPY --from=toolchain /usr/local/go /opt/go
ENV GOROOT=/opt/go PATH=/opt/go/bin:${PATH}
RUN mkdir -p /chaincode/input /chaincode/output
