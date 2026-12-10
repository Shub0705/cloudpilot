import AwsHandoverGuide from "./AwsHandoverGuide";
import "./ApplicationDocumentation.css";

const sections = [
  ["overview", "Application Overview"],
  ["architecture", "System Architecture"],
  ["frontend", "Frontend Components"],
  ["backend", "Backend Components"],
  ["cloudtrail", "CloudTrail Data Collection"],
  ["billing", "AWS Billing Collection"],
  ["storage", "Database and Cache"],
  ["request", "Request and Response Flow"],
  ["limitations", "Data Coverage and Limitations"],
  ["aws-handover", "AWS Authentication and Handover"]
];

function Flow({ steps }) {
  return (
    <div className="cp-doc-flow">
      {steps.map((step, index) => (
        <div className="cp-doc-flow-item" key={step}>
          <div className="cp-doc-flow-node">{step}</div>
          {index < steps.length - 1 && (
            <div className="cp-doc-arrow">↓</div>
          )}
        </div>
      ))}
    </div>
  );
}

function Section({ id, title, children }) {
  return (
    <section id={id} className="cp-doc-section">
      <h2>{title}</h2>
      {children}
    </section>
  );
}

function DataTable({ headers, rows }) {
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
              {row.map((value, cell) => (
                <td key={cell}>{value}</td>
              ))}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

export default function ApplicationDocumentation() {
  return (
    <div className="cp-doc-page">

      <div className="cp-doc-header">
        <div>
          <span className="cp-doc-eyebrow">
            CLOUDPILOT / TECHNICAL DOCUMENTATION
          </span>
          <h1>Application Documentation</h1>
          <p>
            Architecture, components, data collection
            and end-to-end application workflow.
          </p>
        </div>
        <span className="cp-doc-version">
          Baseline v1.0.0
        </span>
      </div>

      <div className="cp-doc-layout">

        <aside className="cp-doc-navigation">
          <h3>Contents</h3>

          {sections.map(([id, title]) => (
            <a key={id} href={`#${id}`}>
              {title}
            </a>
          ))}
        </aside>

        <article className="cp-doc-content">

          <Section id="overview" title="1. Application Overview">

            <p>
              CloudPilot is an AWS FinOps and resource
              monitoring platform designed to provide
              visibility into AWS spending, employee
              resource ownership and infrastructure activity.
            </p>

            <p>
              The application combines CloudTrail events
              with available AWS resource-level billing
              records to calculate attributable employee costs.
            </p>

            <DataTable
              headers={["Configuration", "Details"]}
              rows={[
                ["Frontend", "React, Vite, Nginx"],
                ["Backend", "Python, FastAPI, Boto3"],
                ["Database", "PostgreSQL 16"],
                ["Cache", "Redis 7.4"],
                ["Deployment", "Docker Compose"],
                ["AWS Accounts", "Four configured accounts"],
                ["CloudTrail Regions", "us-east-1, ap-south-1"],
                ["Cost Threshold", "Above USD 50 per employee"]
              ]}
            />

          </Section>

          <Section id="architecture" title="2. System Architecture">

            <Flow steps={[
              "User / Web Browser",
              "Nginx — Frontend Container",
              "React Dashboard",
              "FastAPI — Backend Container",
              "PostgreSQL / Redis / AWS APIs",
              "JSON API Response",
              "Updated Dashboard"
            ]} />

            <h3>Container architecture</h3>

            <DataTable
              headers={["Container", "Responsibility"]}
              rows={[
                ["Frontend", "Serves compiled React assets and proxies API requests"],
                ["Backend", "API processing, AWS integration and collection workers"],
                ["PostgreSQL", "Persistent resource, lifecycle and billing records"],
                ["Redis", "Temporary API response caching"]
              ]}
            />

            <p>
              Collection workers are managed inside the
              backend container using Supervisor.
              They do not require separate permanent containers.
            </p>

          </Section>

          <Section id="frontend" title="3. Frontend Components">

            <p>
              React provides the application interface.
              Vite compiles JavaScript and CSS into
              deployable static assets. Nginx serves those
              assets to the browser.
            </p>

            <DataTable
              headers={["File", "Responsibility"]}
              rows={[
                ["App.jsx", "Navigation, dashboard state and API requests"],
                ["EmployeeCostOverview.jsx", "Employee costs and threshold warnings"],
                ["ResourceTrackingRows.jsx", "Resource tracking table"],
                ["services/resourceTrackingApi.js", "Resource tracking API client"],
                ["App.css", "Application layout and styling"],
                ["enterprise.css", "Enterprise design system"],
                ["ApplicationDocumentation.jsx", "Technical documentation"],
                ["ApplicationDocumentation.css", "Documentation styling"]
              ]}
            />

            <h3>Frontend pages</h3>

            <ul>
              <li>Overview — employee costs and AWS account spending.</li>
              <li>Employees — observed employee activity.</li>
              <li>Activity Logs — AWS CloudTrail events.</li>
              <li>Resource Tracking — resource ownership and recorded status.</li>
              <li>Cost Analysis — AWS spending analysis.</li>
              <li>AWS Accounts — configured account information.</li>
              <li>Settings — application documentation.</li>
            </ul>

          </Section>

          <Section id="backend" title="4. Backend Components">

            <p>
              FastAPI exposes REST APIs to the frontend.
              Boto3 communicates with AWS using configured
              authentication profiles.
            </p>

            <DataTable
              headers={["Backend file", "Responsibility"]}
              rows={[
                ["app/main.py", "FastAPI application and API endpoints"],
                ["app/accounts.py", "AWS account configuration"],
                ["app/resource_collector.py", "S3 resource event collection"],
                ["app/human_resource_collector.py", "Supported human resource event collection"],
                ["app/resource_cost_collector.py", "Resource-level AWS billing collection"],
                ["app/routes/employee_costs.py", "Employee cost calculation API"],
                ["app/routes/resource_tracking.py", "Resource tracking API"],
                ["app/cache.py", "Redis cache integration"],
                ["app/cache_worker.py", "Background cache refresh"],
                ["supervisord.conf", "Backend process management"]
              ]}
            />

          </Section>

          <Section id="cloudtrail" title="5. CloudTrail Data Collection">

            <p>
              AWS CloudTrail provides records of AWS API
              activity. CloudPilot uses these events to
              identify supported resource creation and
              deletion operations.
            </p>

            <Flow steps={[
              "Authenticate with configured AWS accounts",
              "Query CloudTrail LookupEvents",
              "Process configured regions and event types",
              "Identify human resource creators",
              "Extract resource ID, account, region and event time",
              "Store resource events in PostgreSQL",
              "Maintain resource lifecycle records",
              "Expose resource information through REST APIs"
            ]} />

            <h3>Collected information</h3>

            <ul>
              <li>CloudTrail event ID and event name</li>
              <li>Employee or creator identity</li>
              <li>AWS account and region</li>
              <li>Resource ID and service type</li>
              <li>Resource creation timestamp</li>
              <li>Recorded creation or deletion status</li>
            </ul>

            <h3>Configured resource types</h3>

            <div className="cp-doc-tags">
              {[
                "EC2", "S3", "EBS", "VPC",
                "NAT Gateway", "EKS", "ECR",
                "RDS", "Lambda", "Secrets Manager"
              ].map(service => (
                <span key={service}>{service}</span>
              ))}
            </div>

            <p>
              Collection checkpoints support incremental
              synchronization. CloudTrail event history
              provides a limited historical window.
              Previously collected records are retained
              in the local database.
            </p>

          </Section>

          <Section id="billing" title="6. AWS Billing Collection">

            <p>
              CloudPilot retrieves available resource-level
              billing records from AWS Cost Explorer.
              Employee costs are not calculated using
              estimated hourly resource prices.
            </p>

            <Flow steps={[
              "Authenticate with AWS",
              "Query Cost Explorer resource-level billing",
              "Retrieve daily UnblendedCost records",
              "Match supported resource identifiers",
              "Store collected charges in PostgreSQL",
              "Associate charges with resource lifecycles",
              "Aggregate attributable charges by employee",
              "Display employee costs and threshold status"
            ]} />

            <h3>Employee cost calculation</h3>

            <div className="cp-doc-formula">
              Employee Cost = Sum of uniquely attributable
              collected resource billing charges
            </div>

            <p>
              Billing records are associated with resource
              creation history. Ambiguous lifecycle matches
              are excluded from employee cost aggregation
              to avoid duplicate attribution.
            </p>

            <DataTable
              headers={["Collected employee cost", "Status"]}
              rows={[
                ["USD 32.00", "Within collected cost limit"],
                ["USD 50.00", "Within collected cost limit"],
                ["USD 75.00", "Limit exceeded"]
              ]}
            />

            <p>
              The examples above illustrate the threshold
              rule. An employee is highlighted when the
              collected attributable cost exceeds USD 50.
              The cumulative employee cost is not reset
              simply because a new month begins.
            </p>

          </Section>

          <Section id="storage" title="7. Database and Cache">

            <h3>PostgreSQL</h3>

            <p>
              PostgreSQL stores persistent application data.
              Database records remain available independently
              of frontend refresh operations.
            </p>

            <DataTable
              headers={["Database table", "Purpose"]}
              rows={[
                ["cm_aws_accounts", "AWS account records"],
                ["cm_aws_resources", "Resource inventory and ownership"],
                ["cm_resource_events", "Collected CloudTrail resource events"],
                ["cm_resource_lifecycles", "Resource creation and deletion history"],
                ["cm_resource_daily_costs", "Collected daily billing records"],
                ["cm_resource_cost_sync", "Billing synchronization status"],
                ["cm_resource_collector_state", "Resource collection checkpoints"]
              ]}
            />

            <h3>Redis</h3>

            <p>
              Redis stores temporary cached responses for
              supported API requests. Caching reduces
              repeated AWS API calls and improves response
              times. PostgreSQL remains the persistent
              source of stored resource and billing records.
            </p>

          </Section>

          <Section id="request" title="8. Request and Response Flow">

            <h3>Dashboard request</h3>

            <Flow steps={[
              "User opens CloudPilot",
              "Browser requests frontend assets from Nginx",
              "React sends an HTTP API request",
              "Nginx forwards the API request to FastAPI",
              "FastAPI processes the request",
              "Check Redis for cache-enabled requests",
              "Read PostgreSQL or query AWS as required",
              "Return JSON response",
              "React updates dashboard components"
            ]} />

            <h3>Important API endpoints</h3>

            <DataTable
              headers={["Endpoint", "Purpose"]}
              rows={[
                ["/api/health", "Backend health check"],
                ["/api/accounts", "AWS account information"],
                ["/api/employees/costs?month=all", "Cumulative employee costs"],
                ["/api/resource-tracking/resources", "Resource tracking records"],
                ["/api/costs/services/{account_id}", "AWS service spending"],
                ["/api/activity/recent/{account_id}", "Recent AWS activity"],
                ["/api/inventory/{account_id}", "AWS resource inventory"]
              ]}
            />

            <h3>Collection versus dashboard refresh</h3>

            <p>
              Resource and billing collectors retrieve
              and persist AWS data independently of the
              employee cost dashboard.
            </p>

            <p>
              Refreshing the dashboard requests the
              available API data. It does not necessarily
              execute a complete historical CloudTrail
              and billing synchronization.
            </p>

          </Section>

          <Section id="limitations" title="9. Data Coverage and Limitations">

            <ul>
              <li>
                CloudTrail event history is limited to
                the available AWS retention window.
              </li>
              <li>
                Cost Explorer resource-level billing
                availability varies by service and date.
              </li>
              <li>
                Missing billing data does not establish
                that a resource has zero cost.
              </li>
              <li>
                Employee costs represent available
                attributable charges, not guaranteed
                complete lifetime AWS spending.
              </li>
              <li>
                Automated deletion and some resource
                identifier mappings require further
                validation.
              </li>
              <li>
                Recorded resource status may differ from
                current AWS inventory when events are missing.
              </li>
              <li>
                Fixed collection scheduling and automated
                daily backups are pending implementation.
              </li>
            </ul>

            <div className="cp-doc-note">
              CloudTrail identifies resource activity and
              ownership. Cost Explorer supplies billing data.
              CloudPilot connects these records to provide
              attributable employee cost visibility.
            </div>

          </Section>

        <AwsHandoverGuide />
</article>
      </div>

    </div>
  );
}
