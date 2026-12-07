# Television channel tests — janet port of the old python harness
# (task-20). Validates cable channel TOML structure, that every channel
# command is valid bash syntax, and that the mounts channel parses `df`
# output correctly (with a stubbed df and fixture data).

(use spork/test)

(import tomlin)
(import sh)

(def repo-root
  (string (first (string/split "/bin/test/" (os/realpath (dyn :current-file))))))

(def tv-dir (string repo-root "/config/.config/television"))

(defn- load-toml
  [path]
  (tomlin/toml->janet (slurp path)))

(defn- walk-commands
  "Collect every :command value (string or array of strings) from a decoded TOML."
  [ds out]
  (cond
    (dictionary? ds)
    (do
      (eachp [k v] ds
        (if (= k :command)
          (if (array? v)
            (each c v (array/push out c))
            (array/push out v))
          (walk-commands v out)))
      out)
    (indexed? ds)
    (do (each v ds (walk-commands v out)) out)
    out))

(defn- cable-files
  []
  (sort (seq [f :in (os/dir (string tv-dir "/cable"))
              :when (string/has-suffix? ".toml" f)]
         (string tv-dir "/cable/" f))))

(start-suite "television")

# --- config + channel structure -----------------------------------------
(def config (load-toml (string tv-dir "/config.toml")))
(def default-shell (get config :shell))
(assert (= "bash" default-shell) "config.toml declares bash as the shell")

(each path (cable-files)
  (def channel (load-toml path))
  (def name (string (slice path (+ 1 (length (string tv-dir "/cable/"))))))
  (assert (= "bash" (get-in channel [:metadata :shell] default-shell))
          (string name ": metadata shell is bash (or defaulted)"))
  (def cmds (walk-commands channel @[]))
  (each cmd cmds
    (assert (sh/$? "bash" "-n" "-c" ,cmd)
            (string name ": valid bash syntax: " (string (slice cmd 0 (min 60 (length cmd))))))))

# --- mounts channel parses df output (stubbed df, fixture data) ---------
(def mounts (load-toml (string tv-dir "/cable/mounts.toml")))
(def mounts-command (get-in mounts [:source :command]))
(assert (not (has-key? (get mounts :source) :display))
        "mounts source has no display key")

(def headers
  ["Filesystem 512-blocks Used Available Capacity Mounted on"
   "Filesystem 1024-blocks Used Available Capacity Mounted on"])

(def expected
  @["/" "/Volumes/External Drive" "/Volumes/Two  Spaces"
    "/System/Volumes/Data/home" "/Volumes/100% Full"])

(def fixture
  (string
    "/dev/disk1 1000 100 900 10% /\n"
    "/dev/disk2 2000 1000 1000 50% /Volumes/External Drive\n"
    "/dev/disk3 2000 1000 1000 50% /Volumes/Two  Spaces\n"
    "map auto_home 0 0 0 100% /System/Volumes/Data/home\n"
    "/dev/disk4 1000 1010 -10 101% /Volumes/100% Full\n"))

(eachp [i header] headers
  (def tmp (string "/tmp/dotfiles-tv-test-" (os/time) "-" i))
  (os/mkdir tmp)
  (def df-path (string tmp "/df"))
  (with [f (file/open df-path :w)]
    (file/write f (string
                    "#!/bin/sh\n"
                    "[ \"$#\" -eq 1 ] && [ \"$1\" = \"-P\" ] || exit 1\n"
                    "/bin/cat <<'DF_FIXTURE'\n"
                    header "\n"
                    fixture
                    "DF_FIXTURE\n")))
  (os/chmod df-path 493) # 0755
  (def out (sh/$<_ "env" ,(string "PATH=" tmp ":" (os/getenv "PATH"))
                   "bash" "-c" ,mounts-command))
  (def got (filter |(not (empty? $)) (string/split "\n" out)))
  (assert (deep= expected got) (string "mounts channel output (" header ")"))
  (sh/run "rm" "-rf" ,tmp))

(end-suite)
