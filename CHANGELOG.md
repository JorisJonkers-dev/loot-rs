# Changelog

## [0.12.0](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.11.2...v0.12.0) (2026-12-13)


### Features

* publish the library on crates.io from the release workflow ([#144](https://github.com/JorisJonkers-dev/loot-rs/issues/144)) ([2cad643](https://github.com/JorisJonkers-dev/loot-rs/commit/2cad643f11161ce88204d95f308edc3e558fae8d))

## [0.11.2](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.11.1...v0.11.2) (2026-12-09)


### Bug Fixes

* **check:** compare group order only between plugins of the same master kind ([#138](https://github.com/JorisJonkers-dev/loot-rs/issues/138)) ([46a0092](https://github.com/JorisJonkers-dev/loot-rs/commit/46a009229a592c8a3738db7d9e37bb0761eee154))
* **deps:** move serde_json to 1.0.157 for RUSTSEC-2026-0649, -0650 and -0659 ([#133](https://github.com/JorisJonkers-dev/loot-rs/issues/133)) ([002df7b](https://github.com/JorisJonkers-dev/loot-rs/commit/002df7b81c9dd6415848a12fdd584eca5c063a66))
* **deps:** update serde_json to 1.0.157 for RUSTSEC-2026-0649, -0650 and -0659 ([#134](https://github.com/JorisJonkers-dev/loot-rs/issues/134)) ([3f0ffc5](https://github.com/JorisJonkers-dev/loot-rs/commit/3f0ffc5999fdc3924d9310bfbace5ea1d1bd53cc))

## [0.11.1](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.11.0...v0.11.1) (2026-12-01)


### Bug Fixes

* **release:** complete an older tag's packages: script from the workflow's commit, existing tags kept ([#127](https://github.com/JorisJonkers-dev/loot-rs/issues/127)) ([0deacd2](https://github.com/JorisJonkers-dev/loot-rs/commit/0deacd225d34d5a0723109689b7d8bac48c58ec6))

## [0.11.0](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.10.0...v0.11.0) (2026-11-28)


### Features

* **api:** a structured list of missing masters per plugin ([#121](https://github.com/JorisJonkers-dev/loot-rs/issues/121)) ([11a74ce](https://github.com/JorisJonkers-dev/loot-rs/commit/11a74ce057f07d5d14aefca28853ec8e242cee47))

## [0.10.0](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.9.0...v0.10.0) (2026-11-25)


### Features

* feature catalogue with typed test tags; COMPATIBILITY.md generated from it ([#103](https://github.com/JorisJonkers-dev/loot-rs/issues/103)) ([c946509](https://github.com/JorisJonkers-dev/loot-rs/commit/c946509a23289553e86fccbc50a51f1d2de8a676))


### Bug Fixes

* **ci:** run the catalogue reports job on main pushes ([#110](https://github.com/JorisJonkers-dev/loot-rs/issues/110)) ([dce361d](https://github.com/JorisJonkers-dev/loot-rs/commit/dce361dde5a16592cc89ca3624079017216ce3e0))
* stop ignoring the generated catalogue reports ([#104](https://github.com/JorisJonkers-dev/loot-rs/issues/104)) ([8f23813](https://github.com/JorisJonkers-dev/loot-rs/commit/8f23813c989e0168679d45109550c67ef8c959f4))

## [0.9.0](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.8.1...v0.9.0) (2026-11-21)


### Features

* **cli:** --version, and how to pull and verify the package without a login ([#96](https://github.com/JorisJonkers-dev/loot-rs/issues/96)) ([#97](https://github.com/JorisJonkers-dev/loot-rs/issues/97)) ([3e6f579](https://github.com/JorisJonkers-dev/loot-rs/commit/3e6f579b25c63bd796f44710512299360f20bcc1))

## [0.8.1](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.8.0...v0.8.1) (2026-11-20)


### Bug Fixes

* **condition:** create the executable-version scratch folder on Windows too ([#92](https://github.com/JorisJonkers-dev/loot-rs/issues/92)) ([230b57d](https://github.com/JorisJonkers-dev/loot-rs/commit/230b57dc3be17298777c48e0a5867f40cab76fca))

## [0.8.0](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.7.0...v0.8.0) (2026-11-20)


### Features

* **condition:** evaluate version() and product_version() on executables by default ([#90](https://github.com/JorisJonkers-dev/loot-rs/issues/90)) ([45a2cba](https://github.com/JorisJonkers-dev/loot-rs/commit/45a2cba7ef1f7582f6f5f05cbd78e91fa989efc9))


### Bug Fixes

* **sort:** report no group-order note for the game's main master ([#89](https://github.com/JorisJonkers-dev/loot-rs/issues/89)) ([a708d87](https://github.com/JorisJonkers-dev/loot-rs/commit/a708d87101ac27488adfc98dcf04c3147b473c68)), closes [#87](https://github.com/JorisJonkers-dev/loot-rs/issues/87)

## [0.7.0](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.6.3...v0.7.0) (2026-11-19)


### Features

* **release:** attach a universal macOS archive to each release ([#84](https://github.com/JorisJonkers-dev/loot-rs/issues/84)) ([3bc0373](https://github.com/JorisJonkers-dev/loot-rs/commit/3bc0373e1404a87ca459acd387d9b6b610dd354e))

## [0.6.3](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.6.2...v0.6.3) (2026-11-19)


### Bug Fixes

* **deps:** update minor and patch dependencies ([#80](https://github.com/JorisJonkers-dev/loot-rs/issues/80)) ([c1d6239](https://github.com/JorisJonkers-dev/loot-rs/commit/c1d6239f1558f066599509ed6a8010e6ec11b66e))

## [0.6.2](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.6.1...v0.6.2) (2026-11-18)


### Bug Fixes

* **deps:** use caret requirements so the Components link together ([#77](https://github.com/JorisJonkers-dev/loot-rs/issues/77)) ([cf11202](https://github.com/JorisJonkers-dev/loot-rs/commit/cf1120227e425e034300fff0e364583f8db8a525))

## [0.6.1](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.6.0...v0.6.1) (2026-11-18)


### Bug Fixes

* **deps:** pin dependencies ([#68](https://github.com/JorisJonkers-dev/loot-rs/issues/68)) ([965c5a4](https://github.com/JorisJonkers-dev/loot-rs/commit/965c5a4c489ee31f0b02ceb82e93e22bcb7e934d))

## [0.6.0](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.5.0...v0.6.0) (2026-11-17)


### Features

* **api:** check a load order in process ([#64](https://github.com/JorisJonkers-dev/loot-rs/issues/64)) ([ebb24fc](https://github.com/JorisJonkers-dev/loot-rs/commit/ebb24fc2aa891b57aa08e05c07122abda3e9e137))

## [0.5.0](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.4.0...v0.5.0) (2026-11-15)


### Features

* **api:** cancel and report progress of a sort, stable error codes, evaluate a condition, skip switches and a serde feature ([#52](https://github.com/JorisJonkers-dev/loot-rs/issues/52)) ([a1dda6d](https://github.com/JorisJonkers-dev/loot-rs/commit/a1dda6db448d23f125558ad3445656a721ffc0dc))
* **api:** choose the message language, state the Markdown contract and return plugin URLs ([#57](https://github.com/JorisJonkers-dev/loot-rs/issues/57)) ([efd0059](https://github.com/JorisJonkers-dev/loot-rs/commit/efd005903762b51354de609523bd20f559e38565))
* **api:** explain each move of the sorted order from the edges the sorter added ([#53](https://github.com/JorisJonkers-dev/loot-rs/issues/53)) ([2bdb61c](https://github.com/JorisJonkers-dev/loot-rs/commit/2bdb61c19dbc3efbb2f746c2d54cc1ce09ab41c7))
* **api:** identify the masterlist by its blob id and source, and replace its prelude as libloot does ([#54](https://github.com/JorisJonkers-dev/loot-rs/issues/54)) ([ec38612](https://github.com/JorisJonkers-dev/loot-rs/commit/ec38612ada1c4c2d0290be3c1dbd995b3f33981f))
* **api:** read a userlist and merge user metadata and user rules into the sort ([#55](https://github.com/JorisJonkers-dev/loot-rs/issues/55)) ([0d85b6d](https://github.com/JorisJonkers-dev/loot-rs/commit/0d85b6d4422334b253630f7ddd5a0d0c1545088b))
* **condition:** implement filename_version, description_contains and is_executable ([#59](https://github.com/JorisJonkers-dev/loot-rs/issues/59)) ([5aed745](https://github.com/JorisJonkers-dev/loot-rs/commit/5aed745a76147d4e77207cdc9096957d65f44b73))


### Bug Fixes

* **api:** report the progress of a stage in order when items finish on several threads ([#58](https://github.com/JorisJonkers-dev/loot-rs/issues/58)) ([6eab606](https://github.com/JorisJonkers-dev/loot-rs/commit/6eab60693a6b67b6d634c589b2578f8daf8d7cee))
* **metadata:** match plugin-name expressions as libloot does and check them on a table of libloot's answers ([#61](https://github.com/JorisJonkers-dev/loot-rs/issues/61)) ([ff0becf](https://github.com/JorisJonkers-dev/loot-rs/commit/ff0becf96f63fe18645286ef25452eaf611b149c))


### Performance Improvements

* **sort:** read plugins in parallel, compare overlaps ahead on threads and add an optional SortCache ([#51](https://github.com/JorisJonkers-dev/loot-rs/issues/51)) ([c7c42f2](https://github.com/JorisJonkers-dev/loot-rs/commit/c7c42f23c235065954849a4b9098d5a267e3c0bf))

## [0.4.0](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.3.0...v0.4.0) (2026-11-14)


### Features

* **sort:** minimal-change sort mode that keeps the given order and moves only what a hard constraint forces ([#48](https://github.com/JorisJonkers-dev/loot-rs/issues/48)) ([5ed0584](https://github.com/JorisJonkers-dev/loot-rs/commit/5ed0584536c233f8251d4dab7e19e7325035c136))

## [0.3.0](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.2.0...v0.3.0) (2026-11-14)


### Features

* **api:** take the game directory and additional data directories ([#41](https://github.com/JorisJonkers-dev/loot-rs/issues/41)) ([236849f](https://github.com/JorisJonkers-dev/loot-rs/commit/236849f4ba88c87309362b4ee1f2fe48bd959aa3))
* **cli:** name each JSON contract and add a contracts --json handshake ([#43](https://github.com/JorisJonkers-dev/loot-rs/issues/43)) ([3650cbd](https://github.com/JorisJonkers-dev/loot-rs/commit/3650cbd153bc70dfb2592b49742e65171fed08c8))
* **condition:** evaluate version() on plugins from the description field ([#45](https://github.com/JorisJonkers-dev/loot-rs/issues/45)) ([a2d710a](https://github.com/JorisJonkers-dev/loot-rs/commit/a2d710ad4b85737572fdc25016ffdb18506d0576))

## [0.2.0](https://github.com/JorisJonkers-dev/loot-rs/compare/v0.1.0...v0.2.0) (2026-11-14)


### Features

* **api:** emit schema_version in JSON and add helpers for a mod manager ([#24](https://github.com/JorisJonkers-dev/loot-rs/issues/24)) ([069b40a](https://github.com/JorisJonkers-dev/loot-rs/commit/069b40a3965918e025b79a81c28d49b58e970f21))
* **oracle:** trigger the private real-data oracle after a merge and post digest/real-data ([#22](https://github.com/JorisJonkers-dev/loot-rs/issues/22)) ([2e9ac74](https://github.com/JorisJonkers-dev/loot-rs/commit/2e9ac740b144445bfe23ebcc286235396a98adac))

## 0.1.0 (2026-11-14)


### Features

* add a library API that sorts a load order and returns messages and cleaning data ([#11](https://github.com/JorisJonkers-dev/loot-rs/issues/11)) ([f62108e](https://github.com/JorisJonkers-dev/loot-rs/commit/f62108e09a3db62d9f83163f6a63b4a841bbac72))
* add oracle_run, a local-only comparison with libloot on the real load order ([#20](https://github.com/JorisJonkers-dev/loot-rs/issues/20)) ([e008438](https://github.com/JorisJonkers-dev/loot-rs/commit/e008438bcaef65e07ccc79edd1d43538730ec662))
* read-only evaluator of LOOT masterlist rules for New Vegas ([#2](https://github.com/JorisJonkers-dev/loot-rs/issues/2)) ([e8ad685](https://github.com/JorisJonkers-dev/loot-rs/commit/e8ad685558a7ac386405d1290e2d49313a086bc6))
* **sort:** port libloot's plugin graph as the sorting algorithm ([#15](https://github.com/JorisJonkers-dev/loot-rs/issues/15)) ([9d20a4a](https://github.com/JorisJonkers-dev/loot-rs/commit/9d20a4afbb31199d1afc098aadfcf69e4f228b70))
* **sort:** return the messages LOOT generates when it checks an install ([#18](https://github.com/JorisJonkers-dev/loot-rs/issues/18)) ([e9a7921](https://github.com/JorisJonkers-dev/loot-rs/commit/e9a79214d9a576e84ca73ad7e6ac0dde37f5c12a))
* **sort:** sort by the archive files plugins have in common ([#17](https://github.com/JorisJonkers-dev/loot-rs/issues/17)) ([571d093](https://github.com/JorisJonkers-dev/loot-rs/commit/571d093cf358a0826b8591d9f721d5907aed8d53))
* **sort:** sort by the records plugins have in common ([#16](https://github.com/JorisJonkers-dev/loot-rs/issues/16)) ([e730fe8](https://github.com/JorisJonkers-dev/loot-rs/commit/e730fe895228608bad4478289b3c19fecbd9310c))
* version() and product_version() on executables behind an opt-in feature ([#8](https://github.com/JorisJonkers-dev/loot-rs/issues/8)) ([49608d9](https://github.com/JorisJonkers-dev/loot-rs/commit/49608d929995a6bf838f101842a371af6ea717f1))


### Bug Fixes

* read executables once and give the interpreter only a validated version block ([#13](https://github.com/JorisJonkers-dev/loot-rs/issues/13)) ([e3173cf](https://github.com/JorisJonkers-dev/loot-rs/commit/e3173cf8f714b5a6fd2f2117fa1f017291af3987))
* **release:** start versioning at 0.1.0, not 0.2.0 ([#14](https://github.com/JorisJonkers-dev/loot-rs/issues/14)) ([b475870](https://github.com/JorisJonkers-dev/loot-rs/commit/b4758702d2295f2a1b0590ce21a77975e8c28efa))
