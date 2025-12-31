# DNS Debug Container

A Docker container designed for testing and debugging DNS queries using both UDP and TCP protocols.

## DNS Resolvers

The container tests against these DNS resolver IP addresses in the entrypoint using both UDP and TCP protocols:
- **Cloudflare**: 1.1.1.1
- **Google**: 8.8.8.8
- **Quad9**: 9.9.9.9
- **Unfiltered JoinDNS4**: 86.54.11.100

## Usage

This repository includes a `docker-compose.yaml.example` file as a reference for setting up the DNS debugging environment.

### Getting Started

Run these commands in your shell:

1. Copy the example configuration:
   ```
   cp docker-compose.yaml.example docker-compose.yaml
   ```

2. Start the container:
   ```
   docker-compose up -d
   ```

3. Access the container for DNS testing:
   ```
   docker-compose exec -it ubuntu bash
   ```

4. Monitor container logs:
   ```
   docker logs -f dns-debug-ubuntu-1
   ```