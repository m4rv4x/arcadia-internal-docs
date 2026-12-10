# Runbook — database failover

1. Announce in #arcadia-oncall.
2. Drain the primary (`pg_ctl stop -m fast`).
3. Promote the replica.
4. Update the connection string in Vault.
5. Verify with `arcadia-api` `/readyz`.
6. Write the postmortem within 48h.

Backups: nightly logical dumps to S3, 30-day retention.
