(declare-project
  :name "dotfiles"
  :description "Janet tooling for jorb's dotfiles: install, sync, and secrets orchestration"
  :dependencies [
    # Pinned deliberately — bump after testing. Unpinned deps track
    # upstream master and can break bootstrap silently.
    {:url "https://github.com/andrewchambers/janet-sh.git"
     :commit "221bcc869bf998186d3c56a388c8313060bfd730"}
    {:url "https://github.com/janet-lang/spork.git"
     :commit "23a9aa605862ef34dfb29a3743f7294b9b86d2f5"}
  ])
