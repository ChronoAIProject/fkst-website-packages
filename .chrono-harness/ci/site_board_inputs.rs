//! The native check binds these exact Lua programs to the registered FKST fixture run.
//! FKST provides the runtime assertions. This root records the compiled input binding.
use vstd::prelude::*;

verus! {
pub fn site_board_sources() -> [&'static str; 4] {
    [
        include_str!("../../packages/site-board/core.lua"),
        include_str!("../../packages/site-board/departments/board_scan/main.lua"),
        include_str!("../../packages/site-board/raisers/board_poll.lua"),
        include_str!("../../packages/site-board/tests/board_scan_test.lua"),
    ]
}
}
