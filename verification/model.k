import std;
import datafile_zarr from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let cxs: const i64[4] = [-1, 0, 1, 2];
    let cys: const i64[4] = [0, 1, 2, 3];
    // shape 20x20, chunk 10x10 -> nx=2, ny=2
    for xi in 0..4 {
        for yi in 0..4 {
            let exp = cxs[xi] >= 0 && cxs[xi] < 2 && cys[yi] >= 0 && cys[yi] < 2;
            let r = datafile_zarr::read_chunk(20, 20, 10, 10, 8, cxs[xi], cys[yi]);
            let post = if exp { r.rc == 0 && r.chunk_id == cys[yi] * 2 + cxs[xi] && r.chunk_bytes == 800 } else { r.rc == 2 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
