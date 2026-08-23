-- The consumer half of this package's one edge. `scan` produces an observation; with no
-- department consuming it the engine warns at startup and then fails the raise at publish time
-- with `has no delivery subscriptions`, dead-lettering the producer on every tick. A produced
-- queue with no consumer is a dangling edge, not a spare capability.
local spec = {
  consumes = { "site_radar_observed" },
  produces = {},
  stall_window = "5m",
}

local M = {}
M.spec = spec

local function is_observation(queue)
  return queue == "site_radar_observed" or queue == "site-radar.site_radar_observed"
end

function M.pipeline(event)
  if not is_observation(tostring(event and event.queue or "")) then
    error("site-radar: unroutable-queue: " .. tostring(event and event.queue))
  end
  local observation = event.payload or {}
  local source_ref = observation.source_ref or {}
  log.info("site-radar recorded an observation", {
    schema = tostring(observation.schema),
    source_ref_kind = tostring(source_ref.kind),
    source_ref = tostring(source_ref.ref),
    checked_at = tostring(observation.checked_at),
  })
end

return M
