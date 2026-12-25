# Changelog

## [2.6.11](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.6.10...v2.6.11) (2026-12-25)


### Bug Fixes

* **ci:** keep the go bump test out of the real repo ([#193](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/193)) ([1a98e1f](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/1a98e1f5a4e724581507acd13c690823bc23ba13)), refs [#192](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/192)
* **deps:** build with go 1.27.5 ([#191](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/191)) ([a606043](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/a6060433762b7a9fb96ab2c8b1d355aff3dfee6d))

## [2.6.10](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.6.9...v2.6.10) (2026-12-13)


### Bug Fixes

* Bump golang.org/x/term from 0.48.0 to 0.49.0 in the gomod group ([#174](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/174)) ([0b69683](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/0b69683572a80fa7a7cdd1ab3719285392ecfba6))

## [2.6.9](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.6.8...v2.6.9) (2026-12-01)


### Bug Fixes

* Bump go.yaml.in/yaml/v3 from 3.0.5 to 3.0.6 in the gomod group ([#162](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/162)) ([fbb4e2d](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/fbb4e2dd4e64a4d20c3541d63150e622bdd230bc))

## [2.6.8](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.6.7...v2.6.8) (2026-11-22)


### Bug Fixes

* **ci:** pin Vale style packages and drop proselint.CurlyQuotes ([#147](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/147)) ([aee5133](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/aee5133390c08c4f13fc953462bc50e06834c47d)), closes [#146](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/146)

## [2.6.7](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.6.6...v2.6.7) (2026-11-16)


### Bug Fixes

* Bump golang.org/x/term from 0.47.0 to 0.48.0 in the gomod group across 1 directory ([#134](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/134)) ([0549425](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/054942561d9e97c6535f1c8b8881653ecf6639b8))

## [2.6.6](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.6.5...v2.6.6) (2026-11-12)


### Bug Fixes

* Bump golang.org/x/term from 0.46.0 to 0.47.0 in the gomod group ([#121](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/121)) ([7c746d9](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/7c746d9e207c3d68c1187c710fe36c0111aee8ee))

## [2.6.5](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.6.4...v2.6.5) (2026-10-09)


### Bug Fixes

* build on go 1.27.2 to clear the standard library advisories ([404c17e](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/404c17ef1a65d0c3070f0f00db767583f4dea7f5))
* build on go 1.27.2 to clear the standard library advisories ([bf7869c](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/bf7869c686848f75b5483d70e4a40fc07889d447))
* Bump golang.org/x/term from 0.45.0 to 0.46.0 ([#94](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/94)) ([944c730](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/944c73062f41696c9f249ccbea40237d78ca5431))

## [2.6.4](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.6.3...v2.6.4) (2026-09-10)


### Bug Fixes

* **ci:** report_type, not report-type ([#91](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/91)) ([1d8fe54](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/1d8fe5439d288b69370df5b7010589fe8dcfd3c3))

## [2.6.3](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.6.2...v2.6.3) (2026-09-09)


### Bug Fixes

* **ci:** don't fail Dependabot PRs on a tokenless Codecov upload ([#87](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/87)) ([eea5a00](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/eea5a002b505b82e32a41262621046d133cec09f))

## [2.6.2](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.6.1...v2.6.2) (2026-09-04)


### Bug Fixes

* fail loudly on a bad AUR tarball fetch instead of hashing the error page ([#79](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/79)) ([9fcf507](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/9fcf50759b7f87429cb72bc3fe4ed690c58c8e42)), closes [#78](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/78)

## [2.6.1](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.6.0...v2.6.1) (2026-08-31)


### Bug Fixes

* add write-good for actual passive-voice detection ([#72](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/72)) ([7e1a846](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/7e1a846bd333df7363a514d7381b572178cdeac1))

## [2.6.0](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.5.0...v2.6.0) (2026-08-31)


### Features

* add markdown/prose linting pipeline ([#70](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/70)) ([80384af](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/80384afc5d2b75e9bfef65f75fe1ed9bdf0a4380))

## [2.5.0](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.4.2...v2.5.0) (2026-08-31)


### Features

* **release:** add a Nix flake ([#68](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/68)) ([ca6dae8](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/ca6dae8fee5c722a01a30516353e8da88f012d9b))

## [2.4.2](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.4.1...v2.4.2) (2026-08-31)


### Bug Fixes

* **ci:** diagnose the AUR push failure that survived pinning the host key ([#64](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/64)) ([4e87f4b](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/4e87f4ba20f91269c0dedf5d5eb1f4135acfe870))
* **release:** disable makepkg's debug package for the AUR build ([#65](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/65)) ([55defb7](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/55defb7eb7d29436b370de6ac7a81fac50290387))

## [2.4.1](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.4.0...v2.4.1) (2026-08-31)


### Bug Fixes

* **ci:** pin the AUR host key instead of scanning it live ([#62](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/62)) ([267734e](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/267734ed9252dd69b567e6345f19d519bb6456f1))

## [2.4.0](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.3.2...v2.4.0) (2026-08-31)


### Features

* **release:** publish to the AUR on every release ([#58](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/58)) ([cc906fa](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/cc906fad7826339579e256f0c643c99268536bd6))

## [2.3.2](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.3.1...v2.3.2) (2026-08-31)


### Bug Fixes

* **ci:** stop racing release-please-action's own PR creation ([#57](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/57)) ([111aba8](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/111aba82a3f6704afd16e329371c250e727bcf62))

## [2.3.1](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.3.0...v2.3.1) (2026-08-31)


### Bug Fixes

* **ci:** give the auto-merge step an explicit repo context ([#55](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/55)) ([b4f2ba3](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/b4f2ba33029fb311d9537591fe01c6dd84d3144c))

## [2.3.0](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.2.1...v2.3.0) (2026-08-31)


### Features

* **release:** generate and package man pages ([#52](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/52)) ([d08b0a1](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/d08b0a14540309ac28c639f468a8605421c68a5a))

## [2.2.1](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.2.0...v2.2.1) (2026-08-31)


### Bug Fixes

* **ci:** use newline-separated globs for attest-build-provenance ([#50](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/50)) ([8c17eae](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/8c17eae1361f794d841e3f8af4b0c2adc5d9cd17))

## [2.2.0](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.1.0...v2.2.0) (2026-08-31)


### Features

* **release:** add .deb/.rpm packaging and an AUR PKGBUILD ([#48](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/48)) ([a35f282](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/a35f282c10f960b01baf8289db63ad959c7a1a8e))

## [2.1.0](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v2.0.0...v2.1.0) (2026-08-30)


### Features

* **docker:** add a published Docker image ([#43](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/43)) ([f35b38a](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/f35b38ac06844615546c91c62552cde1e5b2af83))

## [2.0.0](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v1.3.0...v2.0.0) (2026-08-30)


### ⚠ BREAKING CHANGES

* reconcile the vault directly instead of committing via git ([#41](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/41))

### Features

* reconcile the vault directly instead of committing via git ([#41](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/41)) ([1bce1dd](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/1bce1dd5edbdd2d87e9c03e77ef094b31494d075)), closes [#40](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/40)

## [1.3.0](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v1.2.1...v1.3.0) (2026-08-30)


### Features

* offer to write a config template on a first, unconfigured run ([#38](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/38)) ([5d74168](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/5d741688979fe12e8b6576a93bfcba7d3b6260db))

## [1.2.1](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v1.2.0...v1.2.1) (2026-08-30)


### Bug Fixes

* **linkwarden:** decode the real /api/v1/search response shape ([#36](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/36)) ([80ac734](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/80ac7341bc1e3d37a00c281fbff7f9d4d2296ad5)), closes [#35](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/35)

## [1.2.0](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v1.1.0...v1.2.0) (2026-08-30)


### Features

* **config:** load configuration from an XDG config file ([#33](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/33)) ([8ecf137](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/8ecf1377cf72568cdb7b40e754126e4660d6c7d2)), closes [#31](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/31)

## [1.1.0](https://github.com/alrayyes/linkwarden-obsidian-sync/compare/v1.0.0...v1.1.0) (2026-08-30)


### Features

* **ci:** add coverage collection and upload to Codecov ([#12](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/12)) ([0fa51ca](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/0fa51cad7367d82462add7d83b781ab40d0c7a12)), closes [#11](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/11)
* sync new Linkwarden links into an Obsidian vault as notes ([60ffb87](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/60ffb876b594c867df7152c460c5c86aa586e622))
* sync new Linkwarden links into an Obsidian vault as notes ([b51667d](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/b51667d06a69bb99371998a900c87acb04117498))


### Bug Fixes

* **release:** drop the component prefix from release tags ([#29](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/29)) ([a181269](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/a1812690fe45001b60ebee76c7bba00f4d1f25fb))

## 1.0.0 (2026-08-30)


### Features

* **ci:** add coverage collection and upload to Codecov ([#12](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/12)) ([0fa51ca](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/0fa51cad7367d82462add7d83b781ab40d0c7a12)), closes [#11](https://github.com/alrayyes/linkwarden-obsidian-sync/issues/11)
* sync new Linkwarden links into an Obsidian vault as notes ([60ffb87](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/60ffb876b594c867df7152c460c5c86aa586e622))
* sync new Linkwarden links into an Obsidian vault as notes ([b51667d](https://github.com/alrayyes/linkwarden-obsidian-sync/commit/b51667d06a69bb99371998a900c87acb04117498))
