local lean = require("lean")

-- Dated nightlies are installable by exact name but are not listed.
function PLUGIN:Available(ctx)
    local result = {}
    for page = 1, 5 do
        local releases = lean.get_json(
            "https://api.github.com/repos/leanprover/lean4/releases?per_page=100&page=" .. page
        )
        for _, release in ipairs(releases) do
            if type(release.tag_name) == "string" and release.tag_name:match("^v%d") and release.draft ~= true then
                local entry = { version = (release.tag_name:gsub("^v", "")) }
                if type(release.published_at) == "string" then
                    entry.created_at = release.published_at
                end
                if release.prerelease == true then
                    entry.note = "pre-release"
                end
                table.insert(result, entry)
            end
        end
        if #releases < 100 then
            break
        end
    end
    return result
end
