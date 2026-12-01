# mise-lean

A mise tool plugin for Lean 4. It installs the official `leanprover/lean4`
release archives (checksum-verified) and exposes `lean`, `lake`, `leanc`,
`leanmake` and `leanchecker`.

Install the plugin:

```sh
mise plugin install lean https://github.com/leanmacs/mise-lean
```

Then configure it:

```toml
[tools]
lean = "4.35.0"            # or "latest", "4.36.0-rc2", "nightly-2026-11-10"

[settings]
idiomatic_version_file_enable_tools = ["lean"]
```

With the setting above, a project's `lean-toolchain` file selects the version
(`leanprover/lean4:v4.35.0` -> `4.35.0`, `stable` -> `latest`). A `lean` entry
in the project's `mise.toml` overrides it. Bare `nightly`/`beta` channels are
rejected: pin a release or a dated nightly.
