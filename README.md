# deployvera-probe

CF-Server-Monitor cf-probe (v1.1.6, sha256 pinned) plus a tiny HTTP health
endpoint, for the DeployVera free container. Reports to the owner's status
panel every 60 seconds. Configuration comes from environment variables
(SERVER_ID, SECRET, WORKER_URL); no secrets in this repository.
