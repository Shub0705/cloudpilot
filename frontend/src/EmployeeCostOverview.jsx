import { useEffect, useState } from "react";

const API = import.meta.env.VITE_API_BASE_URL || "";
const DEFAULT_LIMIT_USD = 50;

const limitCellStyle = {
  backgroundColor: "#fee2e2",
  color: "#991b1b",
  fontWeight: 600
};

const limitBadgeStyle = {
  display: "inline-block",
  padding: "2px 10px",
  borderRadius: "999px",
  backgroundColor: "#dc2626",
  color: "#ffffff",
  fontSize: "12px",
  fontWeight: 700,
  whiteSpace: "nowrap"
};



export default function EmployeeCostOverview() {
  const [data, setData] = useState(null);
  const [error, setError] = useState("");

  const [selectedEmployee, setSelectedEmployee] = useState(null);
  const [details, setDetails] = useState(null);
  const [detailsError, setDetailsError] = useState("");
  const [detailsLoading, setDetailsLoading] = useState(false);

  useEffect(() => {
    if (!selectedEmployee) return;

    const controller = new AbortController();
    let active = true;

    setDetails(null);
    setDetailsError("");
    setDetailsLoading(true);

    async function loadDetails() {
      try {
        const identity = encodeURIComponent(
          selectedEmployee.employee_identity
        );

        const response = await fetch(
          `${API}/api/employees/costs/details?employee_identity=${identity}`,
          { signal: controller.signal, cache: "no-store" }
        );

        if (!response.ok) {
          throw new Error("Employee details unavailable");
        }

        const result = await response.json();

        if (active) setDetails(result);

      } catch (err) {
        if (active && err.name !== "AbortError") {
          setDetailsError("Unable to load employee resource details.");
        }
      } finally {
        if (active) setDetailsLoading(false);
      }
    }

    loadDetails();

    return () => {
      active = false;
      controller.abort();
    };
  }, [selectedEmployee, data]);

  const accountNames = {
    "407125827522": "INFO NON PROD",
    "615167489437": "INFO CLIENT ENVIRONMENT",
    "381491913668": "AE NON PROD",
    "654654524404": "AE PROD"
  };

  const formatDate = value => value
    ? new Intl.DateTimeFormat("en-GB", {
        timeZone: "Asia/Kolkata",
        day: "2-digit",
        month: "short",
        year: "numeric"
      }).format(new Date(value))
    : "—";

  const formatDay = value => value
    ? new Intl.DateTimeFormat("en-GB", {
        timeZone: "Asia/Kolkata",
        weekday: "long"
      }).format(new Date(value))
    : "—";

  const formatTime = value => value
    ? new Intl.DateTimeFormat("en-IN", {
        timeZone: "Asia/Kolkata",
        hour: "2-digit",
        minute: "2-digit",
        second: "2-digit",
        hour12: true
      }).format(new Date(value))
    : "—";


  useEffect(() => {
    let active = true;
    let timer;

    const controller = new AbortController();

    async function load() {
      try {
        const response = await fetch(
          `${API}/api/employees/costs?month=all`,
          { signal: controller.signal }
        );

        if (!response.ok) {
          throw new Error("Employee costs unavailable");
        }

        const result = await response.json();

        if (active) {
          setData(result);
          setError("");
        }
      } catch (err) {
        if (active && err.name !== "AbortError") {
          setError("Employee cost refresh failed.");
        }
      } finally {
        if (active) {
          timer = setTimeout(load, 60000);
        }
      }
    }

    load();

    return () => {
      active = false;
      clearTimeout(timer);
      controller.abort();
    };
  }, []);

  const employees = data?.employees || [];
  const limitUsd = Number(data?.cost_limit_usd ?? DEFAULT_LIMIT_USD);

  const isOverLimit = employee =>
    employee.limit_reached ?? Number(employee.cost) > limitUsd;

  const overLimitCount = employees.filter(isOverLimit).length;

  return (
    <section className="panel employee-cost-overview">

      <h3>Employee-wise AWS Cost</h3>

      {error && (
        <p className="error-text">{error}</p>
      )}

      {!data && !error && (
        <p>Loading employee costs...</p>
      )}

      {data && employees.length === 0 && (
        <p>Employee billing is not available yet.</p>
      )}

      {overLimitCount > 0 && (
        <p style={{ color: "#991b1b", fontWeight: 600 }}>
          {overLimitCount} {overLimitCount === 1 ? "employee has" : "employees have"} exceeded
          the ${limitUsd.toFixed(2)} cost limit.
        </p>
      )}

      {employees.length > 0 && (
        <div className="employee-cost-table-wrap">

          <table className="employee-cost-table">
            <thead>
              <tr>
                <th>Employee Name</th>
                <th>Cost (USD)</th>
                <th>Status</th>
              </tr>
            </thead>

            <tbody>
              {employees.map(employee => {
                const overLimit = isOverLimit(employee);
                const cellStyle = overLimit ? limitCellStyle : undefined;

                return (
                  <tr
                    key={employee.employee_identity}
                    className={overLimit ? "limit-reached" : undefined}
                  >

<td style={cellStyle}>
  <button
    type="button"
    className="employee-cost-name"
    onClick={() => setSelectedEmployee(employee)}
  >
    {employee.employee_name}
    <span aria-hidden="true"> ›</span>
  </button>
</td>
                    <td style={cellStyle}>
                      ${Number(employee.cost).toFixed(6)}
                    </td>
                    <td style={cellStyle}>
                      {overLimit ? (
                        <span style={limitBadgeStyle}>Limit Exceeded</span>
                      ) : (
                        null
                      )}
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>

        </div>
      )}


      {selectedEmployee && (
        <div className="employee-resource-details">

          <div className="employee-resource-heading">
            <div>
              <h3>{selectedEmployee.employee_name}</h3>
              <p>{selectedEmployee.employee_identity}</p>
            </div>

            <button
              type="button"
              className="employee-details-close"
              onClick={() => setSelectedEmployee(null)}
            >
              Close details
            </button>
          </div>

          {detailsLoading && (
            <p>Loading AWS resource details...</p>
          )}

          {detailsError && (
            <p className="error-text">{detailsError}</p>
          )}

          {details && (
            <>
              <div className="employee-detail-summary">
                <div>
                  <span>Total attributed cost (USD)</span>
                  <strong>
                    ${Number(details.total_cost).toFixed(6)}
                  </strong>
                </div>

                <div>
                  <span>Tracked resources</span>
                  <strong>{details.resource_count}</strong>
                </div>

                <div>
                  <span>Employee cost limit</span>
                  <strong>${limitUsd.toFixed(2)}</strong>
                </div>
              </div>

              <p className="footnote">
                Resource creation timestamps are shown in IST.
                Costs represent available AWS billing attributed
                to the resource creator, not necessarily personal usage.
              </p>

              <div className="employee-resource-scroll">
                <table className="employee-resource-table">
                  <thead>
                    <tr>
                      <th>Resource ID</th>
                      <th>Resource Type</th>
                      <th>AWS Account</th>
                      <th>Region</th>
                      <th>Created Date</th>
                      <th>Day</th>
                      <th>Time (IST)</th>
                      <th>Deleted Date</th>
                      <th>Cost to Date (USD)</th>
                      <th>Billing Period (UTC)</th>
                      <th>Status</th>
                      <th>CloudTrail Event ID</th>
                    </tr>
                  </thead>

                  <tbody>
                    {details.resources.map(resource => (
                      <tr key={resource.lifecycle_id}>
                        <td className="employee-resource-id">
                          {resource.resource_id}
                        </td>

                        <td>{resource.service_code}</td>

                        <td>
                          {accountNames[resource.account_id]
                            || resource.account_id}
                        </td>

                        <td>{resource.region}</td>
                        <td>{formatDate(resource.created_at)}</td>
                        <td>{formatDay(resource.created_at)}</td>
                        <td>{formatTime(resource.created_at)}</td>
                        <td>{formatDate(resource.deleted_at)}</td>

                        <td>
                          {resource.cost === null ? (
                            <small>Billing unavailable</small>
                          ) : (
                            <>
                              <strong>
                                ${Number(resource.cost).toFixed(6)}
                              </strong>
                              {resource.provisional && (
                                <small className="employee-billing-note">
                                  Provisional
                                </small>
                              )}
                            </>
                          )}
                        </td>

                        <td>
                          {resource.billing_from || "—"}
                          {resource.billing_through && (
                            <small className="employee-billing-note">
                              Through {resource.billing_through}
                            </small>
                          )}
                        </td>

                        <td>{resource.resource_status}</td>

                        <td className="employee-resource-id">
                          {resource.creation_event_id}
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>

              {details.resources.length === 0 && (
                <p>No tracked resources found.</p>
              )}

              <p className="footnote">
                Partial billing coverage. Missing historical charges
                are not included in the total.
              </p>
            </>
          )}

        </div>
      )}

      {data?.coverage === "partial" && (
        <p className="footnote">
          Partial attributed costs · Limit: ${limitUsd.toFixed(2)} per employee
        </p>
      )}

    </section>
  );
}
