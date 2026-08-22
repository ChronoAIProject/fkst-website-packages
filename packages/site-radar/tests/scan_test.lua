local t = fkst.test

local function run(queue)
  return t.run_department("departments/scan/main.lua", { queue = queue, payload = {} })
end

return {
  test_scan_raises_one_observation_carrying_a_source_ref_pointer = function()
    local result = run("site_radar_tick")
    t.eq(result.exit_code, 0)
    t.eq(#result.raises, 1)
    t.eq(result.raises[1].queue, "site_radar_observed")
    local observation = result.raises[1].payload
    t.eq(observation.schema, "site-radar.v1")
    t.eq(observation.source_ref.kind, "external")
    t.eq(observation.source_ref.ref, "ChronoAIProject/fkst-website#site")
  end,

  -- A queue the department declares but cannot route must fail closed, so the event
  -- reaches the dead-letter path instead of disappearing as a benign return. Asserting
  -- a non-zero exit is what makes this discriminating: an earlier version of this case
  -- passed only because a bad path made the runner itself error.
  test_an_unroutable_queue_fails_closed_rather_than_skipping = function()
    local result = run("some_other_queue")
    t.is_true(result.exit_code ~= 0)
  end,
}
