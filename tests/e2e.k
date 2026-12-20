import std;
import datafile_zarr from "..";

fn main() {
    let r = datafile_zarr::read_chunk(100, 100, 32, 32, 4, 3, 2);
    assert(r.ok && r.chunk_id == 11 && r.chunk_bytes == 4096);

    let bad = datafile_zarr::read_chunk(100, 100, 32, 32, 4, 4, 0);
    assert(!bad.ok && bad.rc == 2);
    assert(datafile_zarr::zarr_diagnostic(bad.rc) == "chunk_coord_out_of_bounds");

    let b1 = datafile_zarr::read_chunk(0, 100, 32, 32, 4, 0, 0);
    assert(!b1.ok && b1.rc == 1);
    assert(datafile_zarr::zarr_diagnostic(0) == "ok");
    assert(datafile_zarr::zarr_diagnostic(1) == "invalid_zarr_shape_or_dtype");
    print("E2E OK");
}
