local core = require("core")

local spec = {
  consumes = { "site_radar_tick" },
  produces = { "site_radar_observed" },
  stall_window = 300000,
}

local M = {}
M.spec = spec

function M.pipeline(event)
  if event.queue ~= "site_radar_tick" then
    -- A declared queue that cannot be routed is a defect, not a skip: fail closed so it
    -- reaches the dead-letter path instead of disappearing as a benign return.
    error("site-radar: unroutable-queue: " .. tostring(event.queue))
  end
  local source_ref = { kind = "external", ref = "ChronoAIProject/fkst-website#site" }
  fkst.raise("site_radar_observed", core.observation(source_ref, fkst.now()))
end

return M
