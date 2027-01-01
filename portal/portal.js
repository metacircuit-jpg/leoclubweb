// Supabase authentication will be connected in the next implementation step.
// Never place a Supabase service-role key in browser code.
const SUPABASE_URL = "ADD_YOUR_SUPABASE_PROJECT_URL";
const SUPABASE_ANON_KEY = "ADD_YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY";

const form = document.querySelector("#login-form");
const message = document.querySelector("#login-message");
document.querySelector("#year").textContent = new Date().getFullYear();

form.addEventListener("submit", async (event) => {
  event.preventDefault();
  message.textContent = "Authentication is not connected yet. We'll configure Supabase before enabling member sign-in.";
  if (SUPABASE_URL.startsWith("ADD_") || SUPABASE_ANON_KEY.startsWith("ADD_")) return;
  message.textContent = "Supabase configuration is present, but the authentication client still needs to be connected.";
});
