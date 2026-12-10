import { useState } from "react";

function Command({ code }) {
  const [message, setMessage] = useState("Copy");

  async function copyCommand() {
    try {
      await navigator.clipboard.writeText(code);
      setMessage("Copied");
    } catch {
      setMessage("Copy manually");
    }
  }

  return (
    <div className="cp-doc-command">
      <button type="button" onClick={copyCommand}>
        {message}
      </button>
      <pre>{code}</pre>
    </div>
  );
}

function Table({ headers, rows }) {
  return (
    <div className="cp-doc-table-wrap">
      <table className="cp-doc-table">
        <thead>
          <tr>
            {headers.map(header => (
              <th key={header}>{header}</th>
            ))}
          </tr>
        </thead>
        <tbody>
          {rows.map((row, index) => (
            <tr key={index}>
              {row.map((cell, i) => (
                <td key={i}>{cell}</td>
              ))}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

export default function AwsHandoverGuide() {
  return (
    <section id="aws-handover" className="cp-doc-section">

      <h2>10. AWS Authentication and Employee Handover</h2>

      <p>
        CloudPilot supports AWS authentication through
        named AWS profiles. Authorized employees can
        configure their own AWS access without changing
        the application functionality or existing database.
      </p>

      <h3>10.1 Daily Morning Authentication</h3>

      <p>
        Open the WSL terminal on the machine hosting
        CloudPilot. Check the available profiles and
        renew expired AWS SSO sessions.
      </p>

      <Command code={`aws configure list-profiles

aws sso login --profile YOUR_PROFILE_NAME_1

aws sso login --profile YOUR_PROFILE_NAME_2

aws sso login --profile YOUR_PROFILE_NAME_3

aws sso login --profile YOUR_PROFILE_NAME_4`} />

      <p>
        Replace YOUR_PROFILE_NAME with your configured
        AWS profile name. Complete authentication using
        your own authorized company identity.
      </p>

      <h3>10.2 Verify AWS Account Access</h3>

      <Command code={`for PROFILE in \\
  YOUR_PROFILE_NAME_1 \\
  YOUR_PROFILE_NAME_2 \\
  YOUR_PROFILE_NAME_3 \\
  YOUR_PROFILE_NAME_4
do
  echo "Checking $PROFILE"
  aws sts get-caller-identity --profile "$PROFILE"
done`} />

      <p>
        Verify that each profile returns the expected
        AWS account ID.
      </p>

      <h3>10.3 Configuration File Locations</h3>

      <Table
        headers={["Location", "Purpose"]}
        rows={[
          ["~/.aws/config", "AWS profile and SSO configuration"],
          ["~/.aws/credentials", "Access key credentials, if used"],
          ["~/.aws/sso/cache/", "Temporary SSO authentication tokens"],
          ["backend/app/accounts.py", "AWS account and profile mapping"],
          ["docker-compose.yml", "AWS configuration mounts"]
        ]}
      />

      <h3>10.4 Method 1 — AWS SSO Authentication</h3>

      <p>
        Configure AWS SSO using your authorized
        company account and assigned permission set.
      </p>

      <Command code={`aws configure sso`} />

      <p>
        Enter the company SSO start URL, SSO region,
        AWS account, permission set and profile name.
        Repeat for all four AWS accounts.
      </p>

      <Command code={`aws configure list-profiles

aws sso login --profile YOUR_PROFILE_NAME

aws sts get-caller-identity --profile YOUR_PROFILE_NAME`} />

      <h3>10.5 Method 2 — AWS Access Key Authentication</h3>

      <p>
        Use this method only when access key
        authentication is authorized by the company.
        AWS SSO and temporary credentials are preferred
        over long-lived access keys.
      </p>

      <Command code={`aws configure --profile YOUR_PROFILE_NAME_1

aws configure --profile YOUR_PROFILE_NAME_2

aws configure --profile YOUR_PROFILE_NAME_3

aws configure --profile YOUR_PROFILE_NAME_4`} />

      <p>
        Enter the AWS Access Key ID, Secret Access Key,
        default region and output format when prompted.
      </p>

      <Command code={`AWS Access Key ID: YOUR_ACCESS_KEY
AWS Secret Access Key: YOUR_SECRET_KEY
Default region name: us-east-1
Default output format: json`} />

      <p>
        These are example placeholders. Never place
        actual access keys or secret keys inside
        frontend code, backend source code, documentation
        or GitHub.
      </p>

      <p>
        AWS CLI stores named access key credentials
        in the local credentials file. Temporary
        credentials also require a session token
        and renewal before expiration.
      </p>

      <Command code={`chmod 600 ~/.aws/credentials

aws sts get-caller-identity --profile YOUR_PROFILE_NAME`} />

      <h3>10.6 Change AWS Profiles in CloudPilot</h3>

      <Table
        headers={["Location", "Required change"]}
        rows={[
          ["~/.aws/config", "Configure your AWS profiles"],
          ["backend/app/accounts.py", "Replace profile names in account mappings"],
          ["docker-compose.yml", "Verify authentication file mounts"]
        ]}
      />

      <Command code={`cd ~/cloudpilot

nano backend/app/accounts.py`} />

      <p>
        Replace existing profile names with your
        configured profile names. Keep the AWS account
        IDs unchanged when accessing the same accounts.
        Check for additional profile references elsewhere
        in the backend before deployment.
      </p>

      <p>
        Recommended standard profile names:
      </p>

      <Table
        headers={["AWS Account", "Suggested Profile"]}
        rows={[
          ["INFO NON PROD", "info-nonprod"],
          ["INFO CLIENT ENVIRONMENT", "info-clientenv"],
          ["AE NON PROD", "ae-nonprod"],
          ["AE PROD", "ae-prod"]
        ]}
      />

      <p>
        These are suggested names, not necessarily
        the currently configured profile names.
        After standardizing the application mappings,
        future employees can reuse these names with
        their own authorized credentials.
      </p>

      <h3>10.7 Docker Authentication Configuration</h3>

      <p>
        AWS configuration is maintained outside the
        application source. Docker Compose provides
        the backend with access to the required files.
      </p>

      <Command code={`cd ~/cloudpilot

nano docker-compose.yml`} />

      <p>
        For SSO authentication, retain the existing
        AWS configuration and SSO cache mounts.
        For access key authentication, ensure that
        the local credentials file is also mounted.
      </p>

      <p>
        Example entries inside the existing backend
        volumes section:
      </p>

      <Command code={`- \${HOME}/.aws/config:/home/appuser/.aws/config:ro
- \${HOME}/.aws/sso/cache:/home/appuser/.aws/sso/cache
- \${HOME}/.aws/credentials:/home/appuser/.aws/credentials:ro`} />

      <p>
        Add the credentials mount only when the local
        credentials file exists and access key
        authentication is required. Do not remove
        existing database or CloudTrail storage mounts.
      </p>

      <p>
        The backend environment should use the
        corresponding AWS configuration paths.
      </p>

      <Command code={`HOME: /home/appuser
AWS_CONFIG_FILE: /home/appuser/.aws/config
AWS_SHARED_CREDENTIALS_FILE: /home/appuser/.aws/credentials`} />

      <p>
        Verify the actual backend container user and
        existing environment configuration before
        changing mount paths.
      </p>

      <h3>10.8 Verify AWS Access Inside Backend</h3>

      <Command code={`cd ~/cloudpilot

docker compose exec -T backend python - <<'PY'
import boto3

profiles = [
    "YOUR_PROFILE_NAME_1",
    "YOUR_PROFILE_NAME_2",
    "YOUR_PROFILE_NAME_3",
    "YOUR_PROFILE_NAME_4",
]

for profile in profiles:
    try:
        session = boto3.Session(profile_name=profile)
        identity = session.client("sts").get_caller_identity()
        print(profile, identity["Account"], "SUCCESS")
    except Exception as exc:
        print(profile, type(exc).__name__, "FAILED")
PY`} />

      <p>
        Replace the example names before executing.
        All four profiles should return the expected
        account IDs. STS success confirms authentication,
        but CloudTrail and Cost Explorer permissions
        must also be available.
      </p>

      <h3>10.9 Build Image and Run Application</h3>

      <Table
        headers={["Change", "Required action"]}
        rows={[
          ["Renew existing SSO session", "No image rebuild"],
          ["Change credentials under the same profile name", "Usually no image rebuild"],
          ["Change backend profile mappings", "Rebuild backend"],
          ["Change Docker authentication mounts", "Recreate backend"],
          ["Change frontend source", "Rebuild frontend"],
          ["Change authentication method", "No database schema changes"]
        ]}
      />

      <p>
        When backend source changes, execute:
      </p>

      <Command code={`cd ~/cloudpilot

docker compose config --quiet

docker compose build backend

docker compose up -d --no-deps backend

docker compose ps

curl --retry 10 --retry-connrefused \\
  --retry-delay 2 -fsS \\
  http://127.0.0.1:8000/api/health`} />

      <p>
        When only Docker mounts change, rebuild is
        not normally required:
      </p>

      <Command code={`cd ~/cloudpilot

docker compose config --quiet

docker compose up -d --no-deps backend`} />

      <p>
        Recreating the single backend container may
        briefly interrupt API requests. Existing
        PostgreSQL, Redis and frontend containers
        remain running.
      </p>

      <h3>10.10 Data Collection After Authentication</h3>

      <p>
        After successful authentication, the backend
        collectors use the configured AWS profiles
        to collect CloudTrail events and available
        Cost Explorer billing records.
      </p>

      <p>
        CloudTrail collection is configured for
        us-east-1 and ap-south-1 across four AWS
        accounts. Billing collection follows the
        configured billing scope.
      </p>

      <Command code={`cd ~/cloudpilot

docker compose exec backend supervisorctl \\
  -c /app/supervisord.conf status

docker compose logs --tail=100 backend`} />

      <p>
        Verify collector status and synchronization
        logs. Renewing AWS authentication does not
        automatically guarantee an immediate collection.
        Avoid launching duplicate collectors.
      </p>

      <h3>10.11 Application Access and Troubleshooting</h3>

      <Table
        headers={["Component", "Location"]}
        rows={[
          ["Project directory", "~/cloudpilot"],
          ["Frontend", "http://localhost:8080"],
          ["Backend health", "http://localhost:8000/api/health"]
        ]}
      />

      <Table
        headers={["Problem", "Resolution"]}
        rows={[
          ["SSO expired", "Run aws sso login for the configured profile"],
          ["Profile not found", "Check AWS configuration and backend mapping"],
          ["AccessDenied", "Verify assigned AWS permissions"],
          ["Credentials unavailable", "Check credentials file and Docker mounts"],
          ["Incorrect AWS account", "Verify account identity using STS"],
          ["Data not updating", "Check collector status and synchronization logs"],
          ["Missing billing cost", "Check resource-level billing availability"],
          ["Backend unhealthy", "Check backend logs and health endpoint"]
        ]}
      />

      <div className="cp-doc-note">
        Authentication can be changed independently
        of the frontend design, backend business logic
        and existing PostgreSQL data. The application
        continues using the same CloudTrail and billing
        collection workflow.
      </div>

    </section>
  );
}
