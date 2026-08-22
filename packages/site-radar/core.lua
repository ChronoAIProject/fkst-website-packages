-- Package-local shared library. Departments reach it with require("core").
local M = {}

-- A scan tick carries only a stable pointer and small control fields; content is
-- fetched from the source by whoever needs it, never serialised into the payload.
function M.observation(source_ref, checked_at)
  return {
    schema = "site-radar.v1",
    source_ref = source_ref,
    checked_at = checked_at,
    dedup_key = "site-radar/observed/" .. tostring(source_ref.ref) .. "/" .. tostring(checked_at),
  }
end

return M
