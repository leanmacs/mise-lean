local M = {}

local http = require("http")
local json = require("json")

--- Normalise a toolchain spec to a mise version.
--- "leanprover/lean4:v4.35.0" -> "4.35.0"; "stable" -> "latest";
--- "leanprover/lean4-nightly:nightly-2026-11-10" -> "nightly-2026-11-10".
function M.version_from_toolchain(spec)
    local v = spec:gsub("%s+", "")
    v = v:gsub("^.*:", "")
    if v == "stable" then
        return "latest"
    end
    if v == "" or v == "nightly" or v == "beta" then
        error("unsupported lean-toolchain channel: '" .. spec .. "' (pin a release or a dated nightly)")
    end
    return (v:gsub("^v", ""))
end

function M.release_ref(version)
    if version:match("^nightly%-") then
        return "leanprover/lean4-nightly", version
    end
    return "leanprover/lean4", "v" .. version
end

function M.platform()
    local os_name = RUNTIME.osType:lower()
    local arm = RUNTIME.archType == "arm64"
    if os_name == "darwin" then
        return arm and "darwin_aarch64" or "darwin"
    elseif os_name == "linux" then
        return arm and "linux_aarch64" or "linux"
    end
    error("lean plugin: unsupported platform " .. RUNTIME.osType .. "/" .. RUNTIME.archType)
end

function M.get_json(url)
    local resp = http.get({ url = url })
    if resp.status_code ~= 200 then
        error("GET " .. url .. " returned " .. resp.status_code)
    end
    return json.decode(resp.body)
end

return M
