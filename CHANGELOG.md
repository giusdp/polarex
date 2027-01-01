## [1.5.2](https://github.com/giusdp/polarex/compare/v1.5.1...v1.5.2) (2027-01-01)

## [1.5.1](https://github.com/giusdp/polarex/compare/v1.5.0...v1.5.1) (2027-01-01)

## [1.5.0](https://github.com/giusdp/polarex/compare/v1.4.0...v1.5.0) (2026-12-28)

### Features

* **spec:** sync OpenAPI spec ([#53](https://github.com/giusdp/polarex/issues/53)) ([a815fb4](https://github.com/giusdp/polarex/commit/a815fb4507bb3d178e0558d67fefffec12e5ab22))

## [1.4.0](https://github.com/giusdp/polarex/compare/v1.3.0...v1.4.0) (2026-12-21)

### Features

* **spec:** sync OpenAPI spec ([#52](https://github.com/giusdp/polarex/issues/52)) ([ebe8c39](https://github.com/giusdp/polarex/commit/ebe8c393f2b99b868dbe23b670c2fd2cd6723a71))

## [1.3.0](https://github.com/giusdp/polarex/compare/v1.2.1...v1.3.0) (2026-12-16)

### Features

* fetch_all returns a failed page as an error tuple ([24aabdc](https://github.com/giusdp/polarex/commit/24aabdc7513f33eba6db63d8b69f266f0f531b41))
* Webhook.sign signs a body for tests ([1cf75e3](https://github.com/giusdp/polarex/commit/1cf75e309d5706ad6550bf5e7f9ec36c70ddc335))

### Bug Fixes

* raise ArgumentError on a missing webhook secret ([2a3408e](https://github.com/giusdp/polarex/commit/2a3408eb83bd44fc9399d5583289e9ca4f24f07b))
* send a struct's null-only fields as null ([727fa71](https://github.com/giusdp/polarex/commit/727fa71ef208a99c26421038da4422bd37e8fdc3))

## [1.2.1](https://github.com/giusdp/polarex/compare/v1.2.0...v1.2.1) (2026-12-15)

## [1.2.0](https://github.com/giusdp/polarex/compare/v1.1.0...v1.2.0) (2026-12-15)

### Features

* **webhook:** decode webhook data into its struct ([ee23017](https://github.com/giusdp/polarex/commit/ee23017926de98e252a6e06f6dadf7d3c63e1b62))

### Bug Fixes

* **build:** read openapi.json as json in sdk.gen ([1d349d7](https://github.com/giusdp/polarex/commit/1d349d7e7bde9c5f9bce6b1e2c717df026fede2e))

## [1.1.0](https://github.com/giusdp/polarex/compare/v1.0.0...v1.1.0) (2026-12-15)

### Features

* **client:** stream list pages and add status and error to telemetry ([31f1ef4](https://github.com/giusdp/polarex/commit/31f1ef47e95ff852e9cc44a51d73c2252561a38c))
* **webhook:** verify and decode polar webhooks ([64f0011](https://github.com/giusdp/polarex/commit/64f0011549a2a3c5a706c158121363fee6dfa11a))

### Bug Fixes

* **api:** name operations from their ids, drop duplicate modules, fix specs and metadata ([1764465](https://github.com/giusdp/polarex/commit/176446592f2e22fd2d8db57964bf32c87159308f))
* **build:** require elixir 1.18 and pin oasdiff ([f5529dc](https://github.com/giusdp/polarex/commit/f5529dc407a5a7dbe049b9dca503adaae1cc8bbd))
* **client:** send null, encode list and map queries, type errors, decode without raising ([d629fe7](https://github.com/giusdp/polarex/commit/d629fe70ba2d32c597c996713c48a49267fbcf50))

## [1.0.0](https://github.com/giusdp/polarex/compare/v0.13.1...v1.0.0) (2026-12-15)

### ⚠ BREAKING CHANGES

* **api:** move to Polar API version 2027-01

### Features

* **api:** move to Polar API version 2027-01 ([b6641e8](https://github.com/giusdp/polarex/commit/b6641e87558a4bb00d09e090e9712fb6cbf6bf2b))

## [0.13.1](https://github.com/giusdp/polarex/compare/v0.13.0...v0.13.1) (2026-12-15)

## [0.13.0](https://github.com/giusdp/polarex/compare/v0.12.0...v0.13.0) (2026-12-07)

### Features

* **spec:** sync OpenAPI spec ([#49](https://github.com/giusdp/polarex/issues/49)) ([c8fb532](https://github.com/giusdp/polarex/commit/c8fb5329e8f95346cdf48de40f6852cbef895c26))

## [0.12.0](https://github.com/giusdp/polarex/compare/v0.11.3...v0.12.0) (2026-11-30)

### Features

* **spec:** sync OpenAPI spec ([#48](https://github.com/giusdp/polarex/issues/48)) ([028c52b](https://github.com/giusdp/polarex/commit/028c52b72dc8c0b365aa7e67659335f56a050291))

## [0.11.3](https://github.com/giusdp/polarex/compare/v0.11.2...v0.11.3) (2026-11-26)

## [0.11.2](https://github.com/giusdp/polarex/compare/v0.11.1...v0.11.2) (2026-11-26)

## [0.11.1](https://github.com/giusdp/polarex/compare/v0.11.0...v0.11.1) (2026-11-26)

## [0.11.0](https://github.com/giusdp/polarex/compare/v0.10.1...v0.11.0) (2026-11-20)

### Features

* **spec:** sync OpenAPI spec ([#43](https://github.com/giusdp/polarex/issues/43)) ([1f6bed8](https://github.com/giusdp/polarex/commit/1f6bed828a3d5550cb518ddcdff79b5e088639d7))

## [0.10.1](https://github.com/giusdp/polarex/compare/v0.10.0...v0.10.1) (2026-11-20)

## [0.10.0](https://github.com/giusdp/polarex/compare/v0.9.1...v0.10.0) (2026-11-16)

### Features

* **spec:** sync OpenAPI spec ([#41](https://github.com/giusdp/polarex/issues/41)) ([9909c6f](https://github.com/giusdp/polarex/commit/9909c6f9a57e8a54c71d78a42625fe449bb6956a))

## [0.9.1](https://github.com/giusdp/polarex/compare/v0.9.0...v0.9.1) (2026-11-09)

## [0.9.0](https://github.com/giusdp/polarex/compare/v0.8.5...v0.9.0) (2026-11-03)

### Features

* **api:** move to Polar API version 2026-10 ([#38](https://github.com/giusdp/polarex/issues/38)) ([b2a9bfa](https://github.com/giusdp/polarex/commit/b2a9bfa34cebbc905567f760459bfd143950cc56))
* pin Polar API version and auto-maintain SDK via CI [skip release] ([36c2d5b](https://github.com/giusdp/polarex/commit/36c2d5b37bb698c6a14c6a3ab8cae98d4e51f7eb))

## [0.8.5](https://github.com/giusdp/polarex/compare/v0.8.4...v0.8.5) (2026-10-16)

## [0.8.4](https://github.com/giusdp/polarex/compare/v0.8.3...v0.8.4) (2026-09-11)

## [0.8.3](https://github.com/giusdp/polarex/compare/v0.8.2...v0.8.3) (2026-09-04)

## [0.8.2](https://github.com/giusdp/polarex/compare/v0.8.1...v0.8.2) (2026-08-30)

## [0.8.1](https://github.com/giusdp/polarex/compare/v0.8.0...v0.8.1) (2026-08-22)

### Bug Fixes

* group translate clauses and drop a redundant nil clause ([d8f8af5](https://github.com/giusdp/polarex/commit/d8f8af5df7f1b81277222cf69c1ca21e15466c36))
* translate response bodies with missing fields instead of crashing ([d2b4bd1](https://github.com/giusdp/polarex/commit/d2b4bd1f102bfd4a5b0b23d363c90c1fd9c683bb))

## [0.8.0](https://github.com/giusdp/polarex/compare/v0.7.0...v0.8.0) (2026-08-22)

### Features

* configurable req options, telemetry, and safe-by-default retries ([b705a27](https://github.com/giusdp/polarex/commit/b705a27488e04ab6f03df8f281a4f54853e3005b))
* typed errors and recursive request encoding ([a35eafc](https://github.com/giusdp/polarex/commit/a35eafc5dc303fc3aeaabbdfd28e89d5eddb6f06))

## [0.7.0](https://github.com/giusdp/polarex/compare/v0.6.0...v0.7.0) (2026-08-15)

### Features

* **spec:** sync OpenAPI spec ([#30](https://github.com/giusdp/polarex/issues/30)) ([139f13e](https://github.com/giusdp/polarex/commit/139f13e2f4420a7debc63d53e6041a6182b3932c))

## [0.6.0](https://github.com/giusdp/polarex/compare/v0.5.1...v0.6.0) (2026-08-01)

### Features

* **spec:** sync OpenAPI spec ([#28](https://github.com/giusdp/polarex/issues/28)) ([227da34](https://github.com/giusdp/polarex/commit/227da34cdc88fc0c1c12932c4a680de0008b2c24))

## [0.5.1](https://github.com/giusdp/polarex/compare/v0.5.0...v0.5.1) (2026-07-17)

## [0.5.0](https://github.com/giusdp/polarex/compare/v0.4.2...v0.5.0) (2026-07-15)

### Features

* **spec:** sync OpenAPI spec ([#25](https://github.com/giusdp/polarex/issues/25)) ([573d9c3](https://github.com/giusdp/polarex/commit/573d9c3cf10d03d4990fd71aef5854fef14b3b60))

### Bug Fixes

* **ci:** cap spec-sync PR body under GitHub's 65536-char limit [skip ci] ([0cb0293](https://github.com/giusdp/polarex/commit/0cb0293c1dba989202d4bbf6d259d4e1d19c3869))

## [0.4.2](https://github.com/giusdp/polarex/compare/v0.4.1...v0.4.2) (2026-06-26)

## [0.4.1](https://github.com/giusdp/polarex/compare/v0.4.0...v0.4.1) (2026-06-12)

## [0.4.0](https://github.com/giusdp/polarex/compare/v0.3.3...v0.4.0) (2026-06-01)

### Features

* **spec:** sync OpenAPI spec ([#19](https://github.com/giusdp/polarex/issues/19)) ([347f0c8](https://github.com/giusdp/polarex/commit/347f0c8f623c043c86cfa93f8959a8ce67738ca5))

## [0.3.3](https://github.com/giusdp/polarex/compare/v0.3.2...v0.3.3) (2026-06-01)

## [0.3.2](https://github.com/giusdp/polarex/compare/v0.3.1...v0.3.2) (2026-05-11)

### Bug Fixes

* translation issues ([#9](https://github.com/giusdp/polarex/issues/9)) ([0bc39bf](https://github.com/giusdp/polarex/commit/0bc39bfd629e6cb97cce634cc5fc27177f9c03dc))

## [0.3.1](https://github.com/giusdp/polarex/compare/v0.3.0...v0.3.1) (2026-05-07)

### Bug Fixes

* **ci:** drop brittle result assertions ([ddecaf8](https://github.com/giusdp/polarex/commit/ddecaf8e50514a6206d4e6327ea743e2b6cf0010))

## [0.3.0](https://github.com/giusdp/polarex/compare/v0.2.9...v0.3.0) (2026-05-07)

### Features

* spec sync with oapi_generator 0.4.0 (2026-05-07) ([423b402](https://github.com/giusdp/polarex/commit/423b4024b6a937a15f26a7ec02c274c61b65a648))
