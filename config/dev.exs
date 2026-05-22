import Config

# Configure your database
config :rolebook, Rolebook.Repo,
  username: System.get_env("DATABASE_USER", "postgres"),
  password: System.get_env("DATABASE_PASSWORD", "postgres"),
  hostname: System.get_env("DATABASE_HOST", "localhost"),
  database: System.get_env("DATABASE_NAME", "rolebook_dev"),
  stacktrace: true,
  show_sensitive_data_on_connection_error: true,
  pool_size: 10

# For development, we disable any cache and enable
# debugging and code reloading.
bind_ip =
  if System.get_env("PHX_BIND_ALL") == "true", do: {0, 0, 0, 0}, else: {127, 0, 0, 1}

config :rolebook, RolebookWeb.Endpoint,
  http: [ip: bind_ip, port: String.to_integer(System.get_env("PORT", "4000"))],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "dev-secret-key-base-please-change-me-dev-secret-key-base-please-change-me",
  watchers: [
    esbuild: {Esbuild, :install_and_run, [:rolebook, ~w(--sourcemap=inline --watch)]},
    tailwind: {Tailwind, :install_and_run, [:rolebook, ~w(--watch)]}
  ]

config :rolebook, RolebookWeb.Endpoint,
  live_reload: [
    patterns: [
      ~r"priv/static/(?!uploads/).*(js|css|png|jpeg|jpg|gif|svg)$",
      ~r"priv/gettext/.*(po)$",
      ~r"lib/rolebook_web/(controllers|live|components)/.*(ex|heex)$"
    ]
  ]

# Enable dev routes for dashboard and mailbox
config :rolebook, dev_routes: true

# Do not include metadata nor timestamps in development logs
config :logger, :console, format: "[$level] $message\n"

# Set a higher stacktrace during development.
config :phoenix, :stacktrace_depth, 20

# Initialize plugs at runtime for faster development compilation
config :phoenix, :plug_init_mode, :runtime

config :phoenix_live_view,
  debug_heex_annotations: true,
  enable_expensive_runtime_checks: true
