//! Recovery data (docs/bhive.md §14) on any bytes: a recovery block's head parsed at both of
//! its places, then the input as a file whose recovery data is found, checked and mended in
//! memory. Under a fuzzer a head's checksum always checks out and an entry of 0 in the
//! checksums matches any block, so the fuzzer reaches the mending. It must never panic, nor
//! claim to have mended a part without the bytes that would mend it; and what it mends must
//! check out afterwards.

#![no_main]

use beezip_core::{SimpleCtx, format::bhive::parity};
use libfuzzer_sys::fuzz_target;

fuzz_target!(|data: &[u8]| {
    if let Some(h) = data.get(..parity::block::HEAD_LEN) {
        for pos in [0, 64, u64::MAX / 2] {
            if let Some(head) = parity::block::Head::at(h, pos) {
                assert!(head.start <= head.offset && head.offset < head.end);
                assert!(head.block_end() <= head.end);
                assert!(pos == head.offset || pos == head.tail());
                let b = head.block_size();
                assert!(b % 64 == 0 && (head.data_blocks() as u64) * b >= head.covered());
            }
        }
    }
    let mut cx = SimpleCtx::new();
    let len = data.len() as u64;
    let Ok(Some(info)) = parity::find_in(&data, len, &mut cx) else {
        return;
    };
    for w in info.parts.windows(2) {
        assert!(w[0].end <= w[1].start);
    }
    let Ok(Some(report)) = parity::check_in(&data, len, &mut cx) else {
        return;
    };
    if let Ok(Some((out, mended))) = parity::mend_bytes(data, &mut cx) {
        assert!(!mended.mended.is_empty());
        assert!(mended.mended.iter().all(|d| d.mendable));
        assert!(report.damaged());
        // What was mended checks out now.
        let again = parity::check_in(&out, out.len() as u64, &mut cx)
            .expect("a mended file reads")
            .expect("and has its recovery data");
        for d in &again.damage {
            assert!(!mended.mended.iter().any(|m| m.part == d.part));
        }
    }
});
