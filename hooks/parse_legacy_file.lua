local lean = require("lean")

function PLUGIN:ParseLegacyFile(ctx)
    local file = require("file")
    return { version = lean.version_from_toolchain(file.read(ctx.filepath)) }
end
