-- The archive's bin/ also ships clang, ld64.lld and llvm-ar; putting it on
-- PATH would shadow the system toolchain, so only Lean's own commands are
-- exposed, through symlinks (Lean finds its sysroot through them).
local EXPOSED = { "lean", "lake", "leanc", "leanmake", "leanchecker" }

function PLUGIN:PostInstall(ctx)
    local file = require("file")
    local root = ctx.rootPath
    local exposed = file.join_path(root, "exposed")
    if os.execute('mkdir -p "' .. exposed .. '"') ~= 0 then
        error("lean: cannot create " .. exposed)
    end
    for _, name in ipairs(EXPOSED) do
        local target = file.join_path(root, "bin", name)
        if file.exists(target) then
            os.execute('ln -sf "' .. target .. '" "' .. file.join_path(exposed, name) .. '"')
        end
    end
    if not file.exists(file.join_path(exposed, "lean")) then
        error("lean: install at " .. root .. " has no bin/lean")
    end
end
