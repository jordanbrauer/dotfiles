# Minimal INI lookup for ~/.pg_service.conf, shared by pg-connect/pg-dsn.
# Only supports what libpq service files use: [section] headers and
# key=value lines.

(defn ini-get
  "Return the value of key in [section], or nil."
  [text section key]
  (var current nil)
  (var result nil)
  (each line (string/split "\n" text)
    (def trimmed (string/trim line))
    (cond
      (and (string/has-prefix? "[" trimmed) (string/has-suffix? "]" trimmed))
      (set current (slice trimmed 1 -2))

      (and (= current section) (string/find "=" trimmed))
      (let [[k v] (string/split "=" trimmed 2)]
        (when (= (string/trim k) key)
          (set result (string/trim v))))))
  result)

(defn service-fields
  "Read host/port/dbname/user for a service from ~/.pg_service.conf."
  [svc]
  (def conf (slurp (string (os/getenv "HOME") "/.pg_service.conf")))
  {:host (ini-get conf svc "host")
   :port (ini-get conf svc "port")
   :dbname (ini-get conf svc "dbname")
   :user (ini-get conf svc "user")})
