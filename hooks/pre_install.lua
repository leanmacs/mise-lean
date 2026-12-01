local lean = require("lean")

function PLUGIN:PreInstall(ctx)
    local version = ctx.version
    local repo, tag = lean.release_ref(version)
    local release = lean.get_json("https://api.github.com/repos/" .. repo .. "/releases/tags/" .. tag)
    local suffix = "-" .. lean.platform() .. ".zip"
    for _, asset in ipairs(release.assets or {}) do
        if asset.name:sub(-#suffix) == suffix then
            local result = { version = version, url = asset.browser_download_url }
            if type(asset.digest) == "string" then
                result.sha256 = asset.digest:match("^sha256:(%x+)$")
            end
            return result
        end
    end
    error("lean " .. version .. ": no release asset ending in " .. suffix)
end
