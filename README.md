# CloudPilot — AWS FinOps & Resource Monitoring Platform

![Version](https://img.shields.io/badge/version-1.2.0-blue)
![Frontend](https://img.shields.io/badge/Frontend-React-61DAFB)
![Backend](https://img.shields.io/badge/Backend-FastAPI-009688)
![Database](https://img.shields.io/badge/Database-PostgreSQL-4169E1)
![Cache](https://img.shields.io/badge/Cache-Redis-DC382D)
![Docker](https://img.shields.io/badge/Deployment-Docker-2496ED)

## Overview

CloudPilot is a self-hosted AWS FinOps and infrastructure
monitoring platform designed to provide centralized visibility
into AWS costs, resource inventory, employee activity and
resource lifecycle history across multiple AWS accounts.

CloudPilot integrates AWS CloudTrail, AWS Cost Explorer and
AWS infrastructure APIs to collect, process and display
resource-level information through a centralized dashboard.

The application runs using Docker Compose with four runtime
containers: frontend, backend, PostgreSQL and Redis.

## Features

- Centralized multi-account AWS monitoring.
- Account-wise AWS cost analysis.
- Employee-wise AWS cost attribution.
- Resource-level employee billing breakdown.
- AWS resource creation and deletion tracking.
- CloudTrail creation event evidence.
- Resource creation date, day and time in IST.
- Available resource costs from creation onward.
- AWS infrastructure inventory.
- Employee activity and API operation monitoring.
- Monthly resource history filtering.
- Configurable employee cost threshold.
- Automatic background data collection.
- Redis-based caching.
- Persistent PostgreSQL storage.
- Self-hosted Docker deployment.

## Technology Stack

| Component | Technology |
|---|---|
| Frontend | React, Vite, JavaScript, CSS |
| Web Server | Nginx |
| Backend | Python 3.12, FastAPI |
| AWS Integration | Boto3 |
| Database | PostgreSQL 16 |
| Cache | Redis 7.4 |
| Process Management | Supervisor |
| Containerization | Docker |
| Orchestration | Docker Compose |
| Version Control | Git and GitHub |

## System Architecture

```mermaid
flowchart TD
    U[User Browser] --> F[React and Nginx Frontend]
    F --> B[FastAPI Backend]
    B --> P[(PostgreSQL)]
    B --> R[(Redis)]

    S[Supervisor] --> B
    S --> W[Background Collectors]
    S --> C[Cache Worker]

    W --> A[AWS Accounts]
    A --> CT[AWS CloudTrail]
    A --> CE[AWS Cost Explorer]
    A --> I[AWS Infrastructure APIs]

    CT --> W
    CE --> W
    I --> W

    W --> P
    C --> R
```

## Project Structure

```text
cloudpilot/
├── frontend/
│   ├── Dockerfile
│   ├── nginx.conf
│   ├── package.json
│   ├── package-lock.json
│   ├── public/
│   └── src/
│
├── backend/
│   ├── Dockerfile
│   ├── requirements.txt
│   ├── supervisord.conf
│   └── app/
│       ├── main.py
│       ├── accounts.py
│       ├── cache.py
│       ├── cache_worker.py
│       ├── resource_collector.py
│       ├── human_resource_collector.py
│       ├── resource_cost_collector.py
│       ├── routes/
│       └── cost_management/
│
├── database/
│   ├── schema/
│   └── migrations/
│
├── docker-compose.yml
├── .gitignore
└── README.md
```

The `.env` file must be created locally and must never
be committed to Git.

## Docker Containers

| Service | Docker Image | Purpose |
|---|---|---|
| frontend | cloudpilot/frontend:local | React and Nginx |
| backend | cloudpilot/backend:local | FastAPI and collectors |
| postgres | postgres:16 | Persistent database |
| redis | redis:7.4-alpine | Application cache |

All background collectors run inside the backend container
using Supervisor. Additional permanent worker containers
are not required.

## Prerequisites

Install the following tools before deployment:

- Git
- Docker Engine or Docker Desktop
- Docker Compose v2
- AWS CLI v2
- An authorized AWS account
- AWS IAM Identity Center access or approved AWS credentials

Recommended starting environment:

- Ubuntu Linux or Windows with WSL2
- 2 vCPUs
- 4 GB RAM
- 20 GB available disk space

Actual resource requirements depend on the number of AWS
accounts, resources and retained billing records.

Verify the installed tools:

```bash
git --version
docker --version
docker compose version
aws --version
```

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/Shub0705/cloudpilot.git

cd cloudpilot
```

To use a specific stable release:

```bash
git fetch --tags
git checkout v1.2.0
```

Use the latest available release tag if v1.2.0 has not
yet been published.

### 2. Configure environment variables

Create a local environment file:

```bash
nano .env
```

Add the following configuration:

```env
POSTGRES_USER=cloudpilot
POSTGRES_PASSWORD=REPLACE_WITH_STRONG_PASSWORD
POSTGRES_DB=cloudpilot_costs
DATABASE_URL=postgresql+psycopg://cloudpilot:REPLACE_WITH_STRONG_PASSWORD@postgres:5432/cloudpilot_costs
```

Use the same database password in both settings.
URL-encode special characters in the DATABASE_URL password.

Protect the environment file:

```bash
chmod 600 .env
git check-ignore .env
```

Do not use the example password in a real deployment.

## AWS Account Configuration

CloudPilot uses AWS SDK authentication through Boto3.

AWS credentials remain on the host machine and are not
embedded in frontend code or Docker images.

### 1. Configure AWS IAM Identity Center (Recommended)

Create an AWS SSO profile:

```bash
aws configure sso
```

Provide the information supplied by your AWS administrator:

- SSO session name
- SSO start URL
- SSO region
- AWS account
- IAM Identity Center role
- Default AWS region
- CLI profile name

List configured profiles:

```bash
aws configure list-profiles
```

Authenticate using your configured profile:

```bash
aws sso login --profile YOUR_PROFILE_NAME
```

Verify the AWS account:

```bash
aws sts get-caller-identity \
  --profile YOUR_PROFILE_NAME
```

Repeat this process for each AWS account that you want
to monitor.

### 2. Configure monitored accounts

The central AWS account configuration is located at:

```text
backend/app/accounts.py
```

Open the file:

```bash
nano backend/app/accounts.py
```

Replace the existing account IDs, account display names
and AWS profile names with your own authorized values.

The account mapping follows this structure:

```python
ACCOUNTS = {
    "111111111111": (
        "Development",
        "development-profile"
    ),
    "222222222222": (
        "Testing",
        "testing-profile"
    ),
    "333333333333": (
        "Staging",
        "staging-profile"
    ),
    "444444444444": (
        "Production",
        "production-profile"
    )
}
```

These are fictional example account IDs.

The current implementation is designed around four AWS
accounts. Some API queries and frontend account mappings
also reference the configured accounts.

Before changing the number of monitored accounts, review
the dependent backend queries and frontend account mappings.

Do not assume that changing accounts.py alone updates every
account reference in the current release.

### 3. AWS credential mounting

Docker Compose mounts the following host locations into
the backend container:

| Host Location | Container Location |
|---|---|
| ~/.aws/config | /home/appuser/.aws/config |
| ~/.aws/sso/cache | /home/appuser/.aws/sso/cache |

The AWS configuration is mounted read-only. The SSO cache
is writable to support SDK token refresh where available.

The backend runs as a non-root user with UID 1000.
Ensure this user can access the required mounted files.

Never copy AWS credentials or SSO token files into the
application source directory.

### 4. Alternative AWS authentication

Approved AWS access-key profiles may also be configured:

```bash
aws configure --profile YOUR_PROFILE_NAME
```

However, the existing Docker Compose configuration mounts
the AWS configuration and SSO cache, not the shared AWS
credentials file.

For shared credentials authentication, explicitly add the
following read-only mount to the backend service volumes:

```yaml
- ${HOME}/.aws/credentials:/home/appuser/.aws/credentials:ro
```

Prefer temporary credentials and IAM Identity Center over
long-lived access keys.

Never store access keys in source code, frontend environment
variables, GitHub repositories or Docker images.

## Required AWS Permissions

Use an authorized least-privilege IAM role or permission set.

CloudPilot requires read access to the relevant AWS services.

| AWS Service | Example Required Permissions |
|---|---|
| STS | sts:GetCallerIdentity |
| CloudTrail | cloudtrail:LookupEvents |
| Cost Explorer | ce:GetCostAndUsage |
| Resource Billing | ce:GetCostAndUsageWithResources |
| EC2 | ec2:DescribeInstances |
| EBS | ec2:DescribeVolumes |
| VPC | ec2:DescribeVpcs |
| NAT Gateway | ec2:DescribeNatGateways |
| EKS | eks:ListClusters, eks:DescribeCluster |
| RDS | rds:DescribeDBInstances |
| S3 | s3:ListAllMyBuckets, s3:GetBucketLocation |
| Lambda | lambda:ListFunctions |
| ECR | ecr:DescribeRepositories |
| Secrets Manager | secretsmanager:ListSecrets |

This is a starting permission reference, not an exhaustive
IAM policy. Review the AWS API operations used by your
release before granting access.

AdministratorAccess is not required.

CloudPilot does not require access to secret values merely
to monitor Secrets Manager resource metadata.

## AWS Billing Configuration

Enable AWS Cost Explorer for the monitored billing accounts.

Enable resource-level daily cost data for the supported
services where available.

Depending on the AWS Organizations configuration, billing
access may need to be enabled by the management account.

AWS Cost Explorer API requests may incur charges.

CloudPilot uses AWS billing records rather than calculating
resource costs solely from public pricing rates.

## Region Configuration

The current resource collectors monitor:

- us-east-1
- ap-south-1

The infrastructure inventory currently defaults to us-east-1.

To change the resource collection regions, review:

```text
backend/app/human_resource_collector.py
backend/app/resource_collector.py
docker-compose.yml
```

To change the default inventory region, review the AWS
region configuration in the backend and frontend.

## Database Initialization

CloudPilot uses PostgreSQL to store:

- AWS account metadata
- Resource inventory records
- CloudTrail events
- Resource lifecycle records
- Daily resource billing records
- Collection checkpoints
- Billing synchronization history

Database schemas and migrations are located in:

```text
database/schema/
database/migrations/
```

Start the database and Redis services first:

```bash
docker compose up -d postgres redis
```

Check database readiness:

```bash
docker compose exec -T postgres \
  pg_isready -U cloudpilot -d cloudpilot_costs
```

For a new, empty database, import the supplied cost schema:

```bash
docker compose exec -T postgres \
  psql -X -v ON_ERROR_STOP=1 \
  -U cloudpilot -d cloudpilot_costs \
  < database/schema/cloudpilot_costs.sql
```

Review the schema and migration files:

```bash
find database -type f -name '*.sql' | sort
```

Apply the migrations required by the selected release in
their documented dependency order.

Do not blindly execute every historical migration because
some objects may already exist in the base schema.

Verify the required resource tables:

```bash
docker compose exec -T postgres \
  psql -U cloudpilot -d cloudpilot_costs \
  -c '\dt cm_*resource*'
```

Verify the lifecycle trigger:

```bash
docker compose exec -T postgres \
  psql -U cloudpilot -d cloudpilot_costs \
  -c "SELECT tgname, tgenabled
      FROM pg_trigger
      WHERE tgname = 'trg_cm_resource_lifecycle';"
```

The lifecycle table, trigger function and required views
must be installed before enabling resource collectors.

If the selected release uses the separate activity database,
initialize it using the corresponding activity schema.

Never import another organization's production data into
a new CloudPilot installation.

## Build and Deploy

### 1. Build Docker images

```bash
docker compose build backend frontend
```

### 2. Start the application

```bash
docker compose up -d
```

Alternatively, build and start in one command:

```bash
docker compose up -d --build
```

Database initialization must be completed first.

### 3. Verify containers

```bash
docker compose ps
```

Four application containers should be running.

### 4. Verify Docker images

```bash
docker compose config --images
docker images
```

The application requires four runtime images.
Docker build caches and unrelated local images may also
appear on the host.

### 5. Access CloudPilot

Open the following URL in your browser:

```text
http://localhost:8080
```

Backend health endpoint:

```text
http://localhost:8000/api/health
```

FastAPI documentation, if enabled:

```text
http://localhost:8000/docs
```

The default Compose configuration binds the frontend
and backend ports to localhost.

## Accessing a Remote VM Deployment

For a CloudPilot installation on a remote Linux VM,
use SSH port forwarding:

```bash
ssh -N -L 8080:127.0.0.1:8080 \
  YOUR_USER@YOUR_SERVER_IP
```

Then open:

```text
http://localhost:8080
```

For shared organizational access, configure an authenticated
HTTPS reverse proxy and appropriate network access controls.

Do not expose the dashboard or backend directly to the
public internet without authentication and authorization.

## Application Modules

### Overview

Provides a centralized summary of AWS costs and
infrastructure across monitored accounts.

### Employee-wise AWS Cost

Displays collected AWS resource costs attributed to
resource creators.

Click an employee name to view:

- Resource ID and resource type
- AWS account and region
- Creation date, day and time
- Deletion date, where available
- Resource-level collected billing
- Billing coverage period
- CloudTrail creation event ID

The default employee cost threshold is USD 50.

Employees exceeding the configured threshold are
highlighted in the dashboard.

### Resource Tracking

Displays AWS resource creation and deletion history.

Users can filter records by creation month or view
all available months.

The current month is selected by default using IST.

### Cost Analysis

Provides AWS service-level cost visibility across
monitored accounts.

### AWS Infrastructure Inventory

Displays infrastructure information including:

- EKS clusters
- VPCs
- RDS database instances
- EBS volumes

### Activity Logs

Displays available AWS CloudTrail activity, including
employee identities, API operations and event timestamps.

## Supported Resource Tracking

CloudPilot includes lifecycle tracking and billing
integration for selected AWS resource types:

| AWS Service | Resource |
|---|---|
| EC2 | Instances |
| EBS | Volumes |
| VPC | Virtual private clouds |
| NAT Gateway | NAT gateways |
| EKS | Kubernetes clusters |
| RDS | Database instances |
| S3 | Buckets |
| Lambda | Functions |
| ECR | Repositories |
| Secrets Manager | Secrets |

Billing availability varies by service, account
configuration and AWS resource-level billing support.

## Automatic Data Collection

The backend uses Supervisor to manage background processes.

| Process | Responsibility |
|---|---|
| backend-api | FastAPI application |
| resource-collector | S3 resource lifecycle collection |
| human-resource-collector | Supported CloudTrail lifecycle events |
| resource-cost-collector | AWS resource billing collection |
| cache-worker | Redis cache refresh |

Resource and billing collectors are configured for
approximately 12-hour synchronization cycles.

The actual interval may include collection execution time.

Workers start automatically with the backend container.

Check worker status:

```bash
docker compose exec -T backend \
  supervisorctl -c /app/supervisord.conf status
```

The application must remain running and AWS authentication
must remain valid for automatic collection to continue.

## Data Flow

1. AWS CloudTrail provides resource lifecycle events.
2. The backend identifies supported resource creators.
3. Resource metadata and events are stored in PostgreSQL.
4. AWS Cost Explorer provides available daily billing.
5. Billing records are matched with resource lifecycles.
6. Matched costs are aggregated by employee.
7. FastAPI exposes the processed information.
8. Redis caches selected frequently requested API data.
9. React displays the results in the dashboard.

## Billing Accuracy and Limitations

CloudPilot attributes available resource costs to the
identified resource creator.

Resource creation does not necessarily establish personal
consumption or financial responsibility for all later usage.

Important limitations:

- CloudTrail Event History generally covers 90 days.
- Initial resource discovery is limited by available events.
- Daily resource-level Cost Explorer data generally has
  a limited historical window of 14 days.
- AWS billing information may be delayed or provisional.
- Not every AWS service exposes resource-level billing.
- Shared infrastructure charges may not be attributable.
- Ambiguous lifecycle matches are excluded from employee
  cost attribution.
- Missing billing data is not equivalent to zero cost.
- Historical billing collected by CloudPilot can be retained
  in PostgreSQL beyond the AWS API retrieval window.

CloudPilot is a monitoring and cost attribution tool,
not a replacement for the official AWS invoice.

## Health Checks and Monitoring

Check backend health:

```bash
curl -fsS http://127.0.0.1:8000/api/health
```

Check frontend:

```bash
curl -I http://127.0.0.1:8080
```

Check Redis:

```bash
docker compose exec -T redis redis-cli ping
```

Check PostgreSQL:

```bash
docker compose exec -T postgres \
  pg_isready -U cloudpilot -d cloudpilot_costs
```

Check container resource usage:

```bash
docker stats --no-stream
```

View backend logs:

```bash
docker compose logs --tail 100 backend
```

Follow live backend logs:

```bash
docker compose logs -f backend
```

## Verify AWS Data Freshness

Check the latest collected CloudTrail events:

```bash
docker compose exec -T postgres \
  psql -U cloudpilot -d cloudpilot_costs -c "
    SELECT account_id,
           COUNT(*) AS total_events,
           MAX(event_time) AS latest_event,
           MAX(ingested_at) AS latest_insert
    FROM cm_resource_events
    GROUP BY account_id
    ORDER BY account_id;
  "
```

Check the latest billing records:

```bash
docker compose exec -T postgres \
  psql -U cloudpilot -d cloudpilot_costs -c "
    SELECT account_id,
           service_code,
           COUNT(*) AS billing_records,
           MAX(usage_date) AS latest_billing_date,
           MAX(collected_at) AS last_collection
    FROM cm_resource_daily_costs
    GROUP BY account_id, service_code
    ORDER BY account_id, service_code;
  "
```

An older latest event does not necessarily indicate a
collection failure if no new supported events occurred.
Review collection checkpoints and worker logs as well.

## Data Persistence and Backup

PostgreSQL records are stored in a persistent Docker volume.

Raw CloudTrail data is stored in a separate persistent volume.

Create a database backup outside the repository:

```bash
mkdir -p ~/cloudpilot-backups
chmod 700 ~/cloudpilot-backups

umask 077

docker compose exec -T postgres \
  pg_dump -U cloudpilot -Fc cloudpilot_costs \
  > ~/cloudpilot-backups/cloudpilot-costs-$(date +%F-%H%M%S).dump
```

Back up any additional databases and required raw event
archives separately.

Automatic backup scheduling must be configured independently.

Never commit database backups or raw CloudTrail records
to a public repository.

Do not use the following command unless permanent data
deletion is explicitly intended:

```bash
docker compose down -v
```

## Updating CloudPilot

Back up the database before upgrading.

Fetch available versions:

```bash
git fetch origin --tags
git tag
```

Checkout the required stable release:

```bash
git checkout YOUR_RELEASE_TAG
```

Review and apply any required database migrations.

Rebuild and deploy the application:

```bash
docker compose build backend frontend

docker compose up -d --no-deps backend frontend
```

Verify the application:

```bash
docker compose ps

curl -fsS http://127.0.0.1:8000/api/health
```

## Troubleshooting

### AWS authentication expired

Renew the configured AWS SSO session:

```bash
aws sso login --profile YOUR_PROFILE_NAME
```

Verify the account:

```bash
aws sts get-caller-identity \
  --profile YOUR_PROFILE_NAME
```

### Dashboard data is not updating

Check background workers:

```bash
docker compose exec -T backend \
  supervisorctl -c /app/supervisord.conf status
```

Check backend logs:

```bash
docker compose logs --since 12h backend
```

Verify AWS authentication, database freshness,
collection checkpoints and billing availability.

### Frontend changes are not visible

Rebuild and recreate only the frontend:

```bash
docker compose build frontend

docker compose up -d --no-deps \
  --force-recreate frontend
```

Refresh the browser using Ctrl + Shift + R.

### Database connection failure

Verify PostgreSQL health and confirm that the credentials
in the local .env file are correct.

### Billing unavailable

Verify Cost Explorer permissions, resource-level billing
configuration, resource identifiers and available billing
dates.

Do not assume that unavailable billing means zero charges.

## Security

- Use least-privilege AWS permissions.
- Prefer IAM Identity Center and temporary credentials.
- Never commit .env files or AWS credentials.
- Never publish raw CloudTrail events or employee records.
- Never publish internal infrastructure configurations.
- Run backend processes as a non-root user.
- Restrict PostgreSQL and Redis to internal networking.
- Use authenticated HTTPS access for shared deployments.
- Protect database backups and persistent volumes.
- Review repository history before public publication.

## Versioning

CloudPilot follows Semantic Versioning:

```text
MAJOR.MINOR.PATCH
```

| Version | Description |
|---|---|
| v1.0.0 | Initial application release |
| v1.1.0 | Account-wise cost analysis and improvements |
| v1.2.0 | Employee resource billing and synchronization improvements |

Git tags are used to manage application releases.

## Contribution Workflow

Create a feature branch from develop:

```bash
git checkout develop
git pull origin develop

git checkout -b feature/YOUR_FEATURE_NAME
```

Commit and push your changes:

```bash
git add YOUR_CHANGED_FILES

git commit -m "feat: describe your changes"

git push -u origin feature/YOUR_FEATURE_NAME
```

Submit a pull request for review before merging.

## License

A license must be selected by the authorized copyright
owner before the project is distributed as open-source
software.

Public repository visibility alone does not grant
permission to reuse or redistribute the source code.

## Project Repository

https://github.com/Shub0705/cloudpilot

CloudPilot — Centralized AWS FinOps, resource visibility
and cost attribution.
