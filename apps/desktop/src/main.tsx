import React from "react";
import ReactDOM from "react-dom/client";
import App from "./App";
import { JobWindow } from "./features/job/JobWindow";
import { setLanguage } from "./lib/i18n";
import { ready, startup } from "./lib/startup";
import "./index.css";

// A job window (`job-*`) gets its steps with its startup data and shows only them (docs/M4.md
// §6.3); every other window is the main one.
const job = startup().job;
// Every window waits, off the screen, for its first paint (lib/startup.ts).
ready();

// The window's language comes first (docs/M19.md §3.2), so its text never shows in English
// before it; one that fails to load leaves English.
void setLanguage(startup().language)
  .catch(() => {})
  .then(() =>
    ReactDOM.createRoot(document.getElementById("root") as HTMLElement).render(
      <React.StrictMode>{job ? <JobWindow job={job} /> : <App />}</React.StrictMode>,
    ),
  );
