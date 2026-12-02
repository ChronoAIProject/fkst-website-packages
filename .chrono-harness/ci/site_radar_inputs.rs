//! The native check binds these exact Lua programs to the registered FKST fixture run.
//! FKST provides the runtime assertions. This root records the compiled input binding.
use vstd::prelude::*;

verus! {
pub fn site_radar_sources() -> [&'static str; 6] {
    [
        include_str!("../../packages/site-radar/core.lua"),
        include_str!("../../packages/site-radar/departments/record/main.lua"),
        include_str!("../../packages/site-radar/departments/scan/main.lua"),
        include_str!("../../packages/site-radar/raisers/scan_tick.lua"),
        include_str!("../../packages/site-radar/tests/record_test.lua"),
        include_str!("../../packages/site-radar/tests/scan_test.lua"),
    ]
}
}
