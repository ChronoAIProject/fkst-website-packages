local t = fkst.test

t.test("scan raises one observation carrying a source_ref pointer", function()
  local raised = t.run_department("site-radar", "scan", { queue = "site_radar_tick", payload = {}, ts = 0 })
  t.is_true(#raised == 1)
  t.is_true(raised[1].queue == "site_radar_observed")
  t.is_true(raised[1].payload.source_ref.kind == "external")
  t.is_true(raised[1].payload.schema == "site-radar.v1")
end)

t.test("a queue the department does not route fails closed rather than skipping", function()
  local ok = pcall(function()
    t.run_department("site-radar", "scan", { queue = "some_other_queue", payload = {}, ts = 0 })
  end)
  t.is_true(ok == false)
end)
