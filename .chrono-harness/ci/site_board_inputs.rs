//! The Verus gate records compiler dependencies for these Lua files.
//! FKST reads the package tree directly for workspace registration and fixtures.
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
