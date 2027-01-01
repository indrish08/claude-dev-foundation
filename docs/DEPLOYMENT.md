# Deployment

## Environments

| Environment | URL | Deploys from | Data |
|---|---|---|---|
| Local | [localhost address] | working copy | [seeded] |
| Staging | [URL or none] | [branch] | [test data] |
| Production | [URL] | [branch or tag] | [real] |

## Environment variables

Names only, never values. Keep `.env.example` in step with this table.
Standard: this table is due in B1, the rest of this doc before the first deploy.

| Name | Purpose | Secret | Environments |
|---|---|---|---|
| [VARIABLE_NAME] | [purpose] | [yes or no] | [all or specific] |

## Deploy steps

1. Checks pass on the commit being deployed (TESTING.md). For the first production deploy or a release, `launch-check` also gives READY or READY WITH WARNINGS.
2. Back up data: [command, or n/a]
3. Run migrations: [command, or n/a]
4. Deploy: [command or trigger]
5. Smoke test: [URL or flow to check]

## Rollback

- Roll back when: [e.g. smoke test fails, error rate above a limit]
- Who decides: [person]
- Code: [command to redeploy the previous version]
- Data: [how to reverse the migration or restore the backup]
- Afterwards: record the cause in DECISIONS.md.

## Monitoring

- Errors and uptime: [tool and who is alerted]
