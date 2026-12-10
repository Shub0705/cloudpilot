import { useState } from "react";

function Command({ code }) {
  const [message, setMessage] = useState("Copy");

  async function copyCommand() {
    try {
      await navigator.clipboard.writeText(code);
      setMessage("Copied");
    } catch {
      setMessage("Select and copy manually");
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

export default function AwsHandoverGuide() {
  return (
    <section id="aws-handover" className="cp-doc-section">

      <h2>10. AWS Authentication and Employee Handover</h2>

      <p>
        This guide explains how an authorized employee
        can maintain CloudPilot, configure AWS SSO,
        collect AWS data and safely update the application.
      </p>

      <h3>10.1 Daily Morning Authentication</h3>

      <p>
        Open the WSL terminal on the machine hosting
        CloudPilot. Renew AWS SSO authentication whenever
        the existing sessions expire.
      </p>

      <Command code={`aws configure list-profiles

aws sso login --profile shubham-karale@infononprod-407125827522

aws sso login --profile shubham.karale@infoclientenv-615167489437

aws sso login --profile aws_read_only_access_ae_non_prod-381491913668

aws sso login --profile aws_read_only_access_ae_prod-654654524404`} />

      <p>
        Complete the browser authentication using your
        authorized company identity. Do not share another
        employee's credentials or cached SSO tokens.
      </p>

      <h3>10.2 Verify AWS Account Access</h3>

      <Command code={`for PROFILE in \\
  shubham-karale@infononprod-407125827522 \\
  shubham.karale@infoclientenv-615167489437 \\
  aws_read_only_access_ae_non_prod-381491913668 \\
  aws_read_only_access_ae_prod-654654524404
do
  echo "Checking $PROFILE"
  aws sts get-caller-identity --profile "$PROFILE"
done`} />

      <p>
        Verify that the returned AWS account matches
        the intended account before collecting data.
      </p>

      <h3>10.3 Configuration File Locations</h3>

      <div className="cp-doc-table-wrap">
        <table className="cp-doc-table">
          <thead>
            <tr>
              <th>File or Directory</th>
              <th>Purpose</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td>~/.aws/config</td>
              <td>Local AWS SSO profile configuration</td>
            </tr>
            <tr>
              <td>~/.aws/sso/cache/</td>
              <td>Temporary SSO authentication tokens</td>
            </tr>
            <tr>
              <td>backend/app/accounts.py</td>
              <td>AWS account and profile mappings</td>
            </tr>
            <tr>
              <td>backend/app/routes/employee_costs.py</td>
              <td>Employee cost logic; check additional profile references</td>
            </tr>
            <tr>
              <td>docker-compose.yml</td>
              <td>Container configuration and AWS bind mounts</td>
            </tr>
            <tr>
              <td>backend/supervisord.conf</td>
              <td>Backend worker process configuration</td>
            </tr>
            <tr>
              <td>.env</td>
              <td>Local application environment configuration</td>
            </tr>
          </tbody>
        </table>
      </div>

      <h3>10.4 New Employee SSO Setup</h3>

      <p>
        Obtain approved AWS IAM Identity Center access
        to the required accounts before configuring SSO.
        Use the assigned read-only permission sets where
        appropriate.
      </p>

      <Command code={`aws configure sso

aws configure list-profiles

aws sso login --profile YOUR_NEW_PROFILE

aws sts get-caller-identity --profile YOUR_NEW_PROFILE`} />

      <p>
        Repeat configuration and verification for all
        required AWS accounts.
      </p>

      <h3>10.5 Change AWS Profiles in CloudPilot</h3>

      <Command code={`cd ~/cloudpilot

git status

git switch -c fix/aws-profile-configuration

nano backend/app/accounts.py`} />

      <p>
        Replace old profile names with the newly
        configured profile names. Keep the intended
        AWS account mappings unchanged unless an
        account migration is authorized.
      </p>

      <Command code={`grep -RInE 'shubham-karale@|shubham.karale@|aws_read_only_access_ae_' backend/app docker-compose.yml`} />

      <p>
        Review additional profile references and update
        active mappings consistently. Also update the
        profile names shown in this handover guide.
      </p>

      <p>
        If the new employee uses the same local profile
        names with their own authorized SSO configuration,
        backend source changes may not be required.
      </p>

      <h3>10.6 AWS Authentication Inside Docker</h3>

      <p>
        Docker Compose mounts the local AWS configuration
        and SSO cache into the backend container.
        Boto3 uses these profiles to authenticate AWS
        API requests.
      </p>

      <Command code={`cd ~/cloudpilot

docker compose exec -T backend python - <<'PY'
import boto3

for profile in boto3.Session().available_profiles:
    try:
        session = boto3.Session(profile_name=profile)
        identity = session.client("sts").get_caller_identity()
        print(profile, identity["Account"], "SUCCESS")
    except Exception as exc:
        print(profile, type(exc).__name__, "FAILED")
PY`} />

      <h3>10.7 CloudTrail and Billing Collection</h3>

      <p>
        CloudTrail collectors retrieve supported resource
        creation and deletion events. Billing collectors
        retrieve available resource-level costs from
        AWS Cost Explorer.
      </p>

      <p>
        The configured CloudTrail collection scope is
        four AWS accounts and the us-east-1 and
        ap-south-1 regions.
      </p>

      <p>
        Authentication renewal alone does not trigger
        immediate synchronization. Check the collector
        processes and their logs after SSO login.
      </p>

      <Command code={`cd ~/cloudpilot

docker compose exec backend supervisorctl \\
  -c /app/supervisord.conf status

docker compose logs --tail=100 backend`} />

      <p>
        Avoid launching duplicate collection workers.
        If a required worker is stopped, investigate
        the reason before starting it.
      </p>

      <h3>10.8 Build and Update the Backend</h3>

      <p>
        Rebuild the backend only when backend source
        or image configuration changes. A normal SSO
        login does not require an image rebuild.
      </p>

      <Command code={`cd ~/cloudpilot

docker compose config --quiet

docker compose build backend

docker compose up -d --no-deps backend

docker compose ps

curl --retry 10 --retry-connrefused \\
  --retry-delay 2 -fsS \\
  http://127.0.0.1:8000/api/health`} />

      <div className="cp-doc-note">
        Updating the single backend container may cause
        brief API downtime. Perform this operation during
        an approved maintenance window. PostgreSQL and
        Redis containers should remain running.
      </div>

      <h3>10.9 Build and Update the Frontend</h3>

      <Command code={`cd ~/cloudpilot

docker compose build frontend

docker compose up -d --no-deps frontend

docker compose ps

curl -fsS http://127.0.0.1:8080/ > /dev/null`} />

      <p>
        Standard frontend container replacement may cause
        brief interruption. For static-only changes,
        validated assets can instead be published to the
        existing Nginx container without restarting it.
        The rebuilt image must remain consistent with
        the deployed source.
      </p>

      <h3>10.10 Application Access</h3>

      <Command code={`Frontend: http://localhost:8080

Backend health: http://localhost:8000/api/health

Project directory: ~/cloudpilot`} />

      <h3>10.11 Troubleshooting</h3>

      <div className="cp-doc-table-wrap">
        <table className="cp-doc-table">
          <thead>
            <tr>
              <th>Problem</th>
              <th>Resolution</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td>SSO session expired</td>
              <td>Renew the appropriate AWS SSO login</td>
            </tr>
            <tr>
              <td>Profile not found</td>
              <td>Check local AWS configuration and backend profile mappings</td>
            </tr>
            <tr>
              <td>AccessDenied</td>
              <td>Verify assigned AWS permissions with the administrator</td>
            </tr>
            <tr>
              <td>Dashboard data not updating</td>
              <td>Check collector status, logs and synchronization timestamps</td>
            </tr>
            <tr>
              <td>Backend unhealthy</td>
              <td>Check backend logs and the health endpoint</td>
            </tr>
            <tr>
              <td>Missing resource cost</td>
              <td>Verify resource-level billing availability and attribution</td>
            </tr>
          </tbody>
        </table>
      </div>

      <h3>10.12 Safety and Version Management</h3>

      <ul>
        <li>Use a Git feature branch for application changes.</li>
        <li>Test changes locally before merging into main.</li>
        <li>Never upload AWS SSO tokens or environment secrets.</li>
        <li>Do not delete PostgreSQL or Redis volumes.</li>
        <li>Do not run docker compose down -v.</li>
        <li>Do not modify production without authorization.</li>
        <li>Maintain four permanent application containers.</li>
        <li>Keep verified backups before application updates.</li>
      </ul>

    </section>
  );
}
