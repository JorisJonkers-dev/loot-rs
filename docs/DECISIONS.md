# Decisions

## `version()` on plugins: port, not a dependency

`version()` on a plugin needs two things: the version libloot takes from the description field (`extract_version`)
and the comparison of versions. The comparison lives in `loot-condition-interpreter` (MIT) as a type that is private
to that crate, and the crate pulls in `esplugin` (GPL-3.0, compatible with this crate's GPL-3.0). Both are small, so
both are ported to `src/version.rs`, with the licence notices in `NOTICE.md`. The default build therefore gains no
dependency, `deny.toml` is unchanged, and the plugin path is bounded by the header reader that already exists.
`loot-condition-interpreter` stays an optional dependency, for executables and DLLs only (feature
`executable-versions`).

Update: `executable-versions` is now a default feature. The New Vegas masterlist guards messages with
`version("../nvse_1_4.dll", >=, "0.6.0.0")` and the like; a build without the feature left those items out as
unsupported (issue #88). The interpreter's licence (MIT) and `esplugin`'s (GPL-3.0) were already allowed by
`deny.toml`. A caller that wants the smaller tree uses `default-features = false`.

## Published on crates.io

loot-rs is published on crates.io as the crate `loot-rs`: the library and the `loot-rs` program are one package, so
`cargo add loot-rs` and `cargo install loot-rs` both work. The Toolbox and the other Components depend on it by version
instead of by git tag. The fuzz targets and the oracle tools under `scripts/oracle/` are separate workspaces and stay
`publish = false`.

* **Scope of the package.** `Cargo.toml` has an `include` allow-list: `src/`, `build.rs`, `catalogue/` (the build reads
  it), `LICENSE`, `NOTICE.md`, `README.md` and `CHANGELOG.md`. The tests, their golden data, `docs/`, `scripts/` and the
  CI files stay in the repository. `task publish:dry-run` runs `cargo publish --dry-run` and CI runs it on every pull
  request, so a path or git dependency, a missing field or a file outside the list cannot slip in.
* **Licence.** The crate is GPL-3.0-only. The ported libloot and LOOT code is GPL-3.0-or-later and `src/plugin.rs` is MIT;
  both are kept with their file headers and `NOTICE.md`, which is in the package. No masterlist data and no LOOT test
  data is shipped (`docs/UPSTREAMS.md`). `deny.toml` checks the crate's own licence like any other now that it is not
  private.
* **Releases.** release-please bumps `version` in `Cargo.toml` and `Cargo.lock` with the tag. After the tag, the
  `crates-io` job of `release.yml` publishes the crate, independently of the ghcr.io packages, and skips a version that
  is already on crates.io. The first version is published with the secret `CARGO_REGISTRY_TOKEN`; once the crate
  exists, Trusted Publishing (OIDC, no stored token) is used. The setup is written above that job.
* **Not reversible.** A published version can be yanked but never deleted, and the name is taken for good.
