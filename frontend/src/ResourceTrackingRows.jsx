import { useEffect, useState } from "react";
import { getResourceActivities } from "./services/resourceTrackingApi";

export default function ResourceTrackingRows({ month = "all" }) {
  const [resources, setResources] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  useEffect(() => {
    let active = true;

    setLoading(true);
    setError("");
    setResources([]);

    async function loadResources() {
      try {
        const allResources = [];
        const limit = 100;
        let offset = 0;

        while (active) {
          const result = await getResourceActivities(
            undefined, month, limit, offset
          );

          const batch = result.resources || [];
          allResources.push(...batch);

          if (batch.length < limit) break;
          offset += limit;
        }

        if (active) {
          setResources(allResources);
          setError("");
        }
      } catch (err) {
        if (active) {
          setError(err.message);
        }
      } finally {
        if (active) {
          setLoading(false);
        }
      }
    }

    loadResources();

    const interval = setInterval(loadResources, 60000);

    return () => {
      active = false;
      clearInterval(interval);
    };
  }, [month]);

  if (loading) {
    return (
      <tbody>
        <tr>
          <td colSpan={8} className="empty-resource">
            Loading AWS resources...
          </td>
        </tr>
      </tbody>
    );
  }

  if (error) {
    return (
      <tbody>
        <tr>
          <td colSpan={8} className="empty-resource">
            Unable to load resources: {error}
          </td>
        </tr>
      </tbody>
    );
  }

  if (resources.length === 0) {
    return (
      <tbody>
        <tr>
          <td colSpan={8} className="empty-resource">
            No AWS resources found for the selected month.
          </td>
        </tr>
      </tbody>
    );
  }

  return (
    <tbody>
      {resources.map((resource) => (
        <tr key={resource.id}>
          <td>{resource.resource_id}</td>
          <td>{resource.service_code}</td>
          <td>{resource.created_by || "Unknown"}</td>
          <td>{resource.account_name || resource.account_id}</td>
          <td>{resource.region || "—"}</td>
          <td>
            {resource.created_at
              ? new Date(resource.created_at).toLocaleString(
                  "en-IN", { timeZone: "Asia/Kolkata" }
                )
              : "Unknown"}
          </td>
          <td>
  <div style={{ fontWeight: 600 }}>
    {resource.collected_cost_usd == null
      ? "—"
      : Number(resource.collected_cost_usd) === 0
        ? "$0.00"
        : "$" + Number(resource.collected_cost_usd).toFixed(6)}
  </div>

  <div style={{
    fontSize: "11px",
    opacity: 0.75,
    marginTop: "4px"
  }}>
    {{
      NO_DIRECT_CHARGE: "No direct charge",
      BILLING_UNAVAILABLE: "Billing unavailable",
      POSSIBLE_PARTIAL_HISTORY: "Partial history",
      POSSIBLE_BILLING_GAPS: "Possible billing gaps",
      PROVISIONAL: "Provisional",
      AVAILABLE: "Available"
    }[resource.cost_status] || "Billing unavailable"}
  </div>

  {resource.billing_to && (
    <div style={{
      fontSize: "10px",
      opacity: 0.65,
      marginTop: "3px"
    }}>
      Through {resource.billing_to}
    </div>
  )}

  {resource.provisional_billing &&
   resource.cost_status !== "PROVISIONAL" && (
    <div style={{ fontSize: "10px", opacity: 0.65 }}>
      Provisional charges
    </div>
  )}
</td>
          <td>{resource.resource_status || "unknown"}</td>
        </tr>
      ))}
    </tbody>
  );
}
