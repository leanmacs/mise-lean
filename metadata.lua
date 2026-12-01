-- mise tool plugin for Lean 4: installs official release archives (lean, lake)
-- and reads the `lean-toolchain` file every Lake project carries.
PLUGIN = { -- luacheck: ignore
    name = "lean",
    version = "0.1.0",
    description = "Lean 4 theorem prover and Lake, from leanprover/lean4 releases",
    license = "MIT",
    homepage = "https://github.com/leanprover/lean4",
    legacyFilenames = { "lean-toolchain" },
}
