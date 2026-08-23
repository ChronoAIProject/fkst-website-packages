local core = require("core")

local spec = {
  consumes = { "site_radar_tick" },
  produces = { "site_radar_observed" },
  stall_window = "5m",
}

local M = {}
M.spec = spec

-- The engine delivers a consumed queue by its namespaced name, `<package>.<queue>`, while the
-- spec declares it bare. Accept both: the bare form is what a test or a direct `run` supplies,
-- the namespaced form is what production actually delivers.
local function is_scan_tick(queue)
  return queue == "site_radar_tick" or queue == "site-radar.site_radar_tick"
end

function M.pipeline(event)
  if not is_scan_tick(tostring(event and event.queue or "")) then
    -- A declared queue that cannot be routed is a defect, not a skip: fail closed so it
    -- reaches the dead-letter path instead of disappearing as a benign return.
    error("site-radar: unroutable-queue: " .. tostring(event.queue))
  end
  local source_ref = { kind = "external", ref = "ChronoAIProject/fkst-website#site" }
  raise("site_radar_observed", core.observation(source_ref, event.ts))
end

return M
