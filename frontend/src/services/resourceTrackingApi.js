// const API_BASE = import.meta.env.VITE_API_BASE_URL || "";
// 
// export async function getResourceActivities(accountId) {
//   const params = new URLSearchParams();
// 
//   if (accountId && accountId !== "all") {
//     params.set("account_id", accountId);
//   }
// 
//   const query = params.toString();
// 
//   const response = await fetch(
//     `${API_BASE}/api/resource-tracking/resources${query ? `?${query}` : ""}`
//   );
// 
//   if (!response.ok) {
//     throw new Error(`Resource Tracking API error: ${response.status}`);
//   }
// 
//   return response.json();
// }

const API_BASE = import.meta.env.VITE_API_BASE_URL || "";

export async function getResourceActivities(
  accountId,
  month,
  limit = 100,
  offset = 0
) {
  const params = new URLSearchParams();

  if (accountId && accountId !== "all") {
    params.set("account_id", accountId);
  }

  if (month && month !== "all") {
    params.set("month", month);
  }

  params.set("limit", limit);
  params.set("offset", offset);

  const response = await fetch(
    `${API_BASE}/api/resource-tracking/resources?${params.toString()}`
  );

  if (!response.ok) {
    throw new Error(
      `Resource Tracking API error: ${response.status}`
    );
  }

  return response.json();
}
