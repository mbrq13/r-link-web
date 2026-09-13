# Cube #001 documentation

The operational and safety documentation remains with the Cube node source.
For a public deployment, publish this frontend alongside a separately managed
Cube node API; do not expose local serial ports, calibration files, or node
credentials from the web repository.

The session UI connects only through the configured HTTPS/WSS API endpoint.
