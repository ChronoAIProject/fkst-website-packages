local t = fkst.test

local function run(queue, payload)
  return t.run_department("departments/record/main.lua", { queue = queue, payload = payload or {} })
end

return {
  -- The edge `scan` produces must have a consumer. Without this department the engine fails the
  -- raise at publish time and dead-letters the producer every tick, which is what it did in
  -- production for a day before this existed.
  test_an_observation_is_recorded = function()
    local result = run("site_radar_observed", {
      schema = "site-radar.v1",
      source_ref = { kind = "external", ref = "ChronoAIProject/fkst-website#site" },
      checked_at = "2026-08-24T00:00:00Z",
    })
    t.eq(result.exit_code, 0)
    t.eq(#result.raises, 0)
  end,

  test_an_unroutable_queue_fails_closed = function()
    local result = run("some_other_queue")
    t.is_true(result.exit_code ~= 0)
  end,
}
