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

const withinLimitStyle = {
  color: "#6b7280",
  fontSize: "12px"
};

export default function EmployeeCostOverview() {
  const [data, setData] = useState(null);
  const [error, setError] = useState("");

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
                    <td style={cellStyle}>{employee.employee_name}</td>
                    <td style={cellStyle}>
                      ${Number(employee.cost).toFixed(6)}
                    </td>
                    <td style={cellStyle}>
                      {overLimit ? (
                        <span style={limitBadgeStyle}>Limit Exceeded</span>
                      ) : (
                        <span style={withinLimitStyle}>Within collected cost limit</span>
                      )}
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>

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
