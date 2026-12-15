import {
  CloudCog,
  ChartNoAxesCombined,
  Server,
  Database,
  Layers,
  Monitor,
  ShieldCheck,
  Activity,
  ArrowDown
} from "lucide-react";
import { useState } from "react";
import { Cloud, Lock, User, Eye, EyeOff } from "lucide-react";
import "./Login.css";


function CloudArchitecture() {
  return (
    <section className="cp-architecture">

      <div className="cp-architecture-heading">
        <span className="cp-architecture-eyebrow">
          <Activity size={16} />
          CLOUD INTELLIGENCE
        </span>

        <h1>From cloud to clarity.</h1>

        <p>
          Automated AWS monitoring, cost intelligence
          and resource visibility in one platform.
        </p>
      </div>

      <div className="cp-flow">

        <div className="cp-flow-row">

          <div className="cp-flow-node cp-aws-node">
            <CloudCog size={34} />
            <strong>AWS CloudTrail</strong>
            <span>Resource &amp; activity events</span>
          </div>

          <div className="cp-flow-node cp-aws-node">
            <ChartNoAxesCombined size={34} />
            <strong>AWS Cost Explorer</strong>
            <span>Resource-level billing</span>
          </div>

        </div>

        <div className="cp-flow-connector">
          <ArrowDown size={18} />
        </div>

        <div className="cp-flow-row">
          <div className="cp-flow-node cp-backend-node">
            <Server size={34} />
            <strong>FastAPI Backend</strong>
            <span>Data collectors &amp; processing</span>
          </div>
        </div>

        <div className="cp-flow-connector">
          <ArrowDown size={18} />
        </div>

        <div className="cp-flow-row">

          <div className="cp-flow-node cp-postgres-node">
            <Database size={34} />
            <strong>PostgreSQL</strong>
            <span>Billing &amp; resource storage</span>
          </div>

          <div className="cp-flow-node cp-redis-node">
            <Layers size={34} />
            <strong>Redis</strong>
            <span>High-speed caching</span>
          </div>

        </div>

        <div className="cp-flow-connector">
          <ArrowDown size={18} />
        </div>

        <div className="cp-flow-row">
          <div className="cp-flow-node cp-frontend-node">
            <Monitor size={34} />
            <strong>React Dashboard</strong>
            <span>Cost &amp; resource insights</span>
          </div>
        </div>

      </div>

      <div className="cp-architecture-footer">
        <ShieldCheck size={17} />
        Secure access
        <span className="cp-footer-dot" />
        Automated collection
      </div>

    </section>
  );
}

export default function Login({ onLogin }) {
  const [username, setUsername] = useState("");
  const [password, setPassword] = useState("");
  const [visible, setVisible] = useState(false);
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  async function handleLogin(event) {
    event.preventDefault();
    setError("");
    setLoading(true);

    try {
      const response = await fetch("/api/auth/login", {
        method: "POST",
        credentials: "same-origin",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({ username, password }),
      });

      const data = await response.json();

      if (!response.ok) {
        throw new Error(
          typeof data.detail === "string"
            ? data.detail
            : "Login failed"
        );
      }

      onLogin(data);
    } catch (err) {
      setError(err.message || "Unable to sign in");
    } finally {
      setLoading(false);
    }
  }

  return (
    <div className="cp-login-page">\n      <CloudArchitecture />
      <div className="cp-login-card">
        <div className="cp-login-logo">
          <Cloud size={32} />
        </div>

        <h1>CloudPilot</h1>
        <p className="cp-login-brand">FINOPS PLATFORM</p>

        <h2>Welcome back</h2>
        <p className="cp-login-subtitle">
          Sign in to your CloudPilot workspace
        </p>

        <form onSubmit={handleLogin}>
          <label htmlFor="cp-username">Username</label>
          <div className="cp-login-field">
            <User size={18} />
            <input
              id="cp-username"
              autoComplete="username"
              placeholder="Enter username"
              value={username}
              onChange={e => setUsername(e.target.value)}
              maxLength={100}
              required
            />
          </div>

          <label htmlFor="cp-password">Password</label>
          <div className="cp-login-field">
            <Lock size={18} />
            <input
              id="cp-password"
              type={visible ? "text" : "password"}
              autoComplete="current-password"
              placeholder="Enter password"
              value={password}
              onChange={e => setPassword(e.target.value)}
              maxLength={256}
              required
            />
            <button
              type="button"
              aria-label={visible ? "Hide password" : "Show password"}
              onClick={() => setVisible(value => !value)}
            >
              {visible ? <EyeOff size={18} /> : <Eye size={18} />}
            </button>
          </div>

          {error && (
            <p role="alert" className="cp-login-error">{error}</p>
          )}

          <button
            className="cp-login-submit"
            disabled={loading}
            type="submit"
          >
            {loading ? "Signing in..." : "Sign in"}
          </button>
        </form>

        <p className="cp-login-footer">
          Secure CloudPilot workspace access
        </p>
      </div>
    </div>
  );
}
