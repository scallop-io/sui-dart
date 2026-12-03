## 0.15.1

### Fixed

* gRPC `getCoinMetadata` returns null only for a coin type with no metadata.
  A failed read throws, as on GraphQL.

## 0.15.0

### Breaking

* A transaction that calls `0x2::address_alias` throws on build, sign and
  serialize. Set `restrictedMoveCalls` on the client or per call; `[]` allows
  all.
* `SuiCoreClient` adds `restrictedMoveCalls`, `listCheckpoints`,
  `verifySignature`, `streamCheckpoints`, `streamTransactions` and
  `streamEvents`. Custom implementations must add them.
* The personal message and transaction verify helpers are async and take a
  `client` or `offline: true`. Offline, zkLogin signatures throw and URL-safe
  base64 is rejected. `verifyZkLoginSignature` is deprecated and needs an
  `address`.
* `TransactionResponse.transaction` is a `LedgerTransactionData` with a `kind`
  for every transaction kind; a piece the SDK does not know reads as
  `Unknown`. `tryParseTransactionData` is removed.
* Execution error kinds are PascalCase (`MoveAbort`, `InsufficientGas`) with
  one `Unknown`. `MoveAbort.cleverError` is a `CleverError`; `cleverErrorRaw`
  and `MoveAbortLocation.function` are removed.
* Effects: empty `dependencies`, `changedObjects` and
  `unchangedConsensusObjects` are `[]`, not null.
  `UnchangedConsensusObject.version` and `CommandOutput.bcs` are nullable.
  States use `Cancelled`, `AccumulatorWriteV1`, `None` and `Unknown`. GraphQL
  returns `commandResults` only when asked.
* `DynamicFieldEntry` has the upstream shape: `kind`, `fieldId`, `type`,
  `name`, `valueType`, `value`, `childId`. `objectType` and `objectId` are
  deprecated. `grpc/types.dart` has a `DynamicField` class: hide it when you
  import the generated `state_service.pb.dart`.
* BCS names: `multisigPk` and `pkMap` (the old names still read),
  `*ObjectInitialSharedVersion`, `congestedObjects`. System transactions and
  effects decode to named structs. `SuiEffects.EffectsObjectChange` is
  removed. Bytes are unchanged.
* Filters: `sender` combines with one other predicate; more throw.
  `ResolvedTransactionFilter` drops `package`, `module` and `functionTarget`
  for `function`.
* `Transaction.from` rejects a shared input without a boolean `mutable`, an
  epoch outside u64, unknown variants, and a custom intent without
  `intentResolvers`. It writes object ids in full form.
* `TransactionExpiration.epoch` is a `BigInt`; `toJson` adds `$kind`.
* `resolveBalances` replaces `resolveCoinBalance` for `CoinWithBalance`.
* An untyped pure value throws `ArgumentError`, not `SimulationError`.
* `GraphQLRequestException`, `SimulationError` and `TransactionError` extend
  `SuiClientError`; `TransactionError` is no longer const. `SuiGraphQLClient`
  rejects an endpoint that is not an http(s) URL or a `/` path, and throws
  `Missing response data` for a missing connection.
* GraphQL `ListEvents` and `ListCheckpoints` nodes are the `CoreListedEvent`
  and `CoreCheckpointFields` fragments.

### Changed

* Resumable streams: `streamCheckpoints`, `streamTransactions` and
  `streamEvents` on both clients. They reconnect and give every item a
  `resumeToken` that other SDKs can read. Errors are `SuiStreamError`s.
* `SuiGraphQLClient.subscribe` and `subscribeOperation` over server-sent
  events, with a `subscriptionUrl` option. They stream on the web too (new
  dependency: `web`).
* `listCheckpoints`, `verifySignature`, `getAddressAliases` and
  `getDynamicField` on both clients.
* Allowances: `coinWithBalance` and `createBalance` take an `allowance` and
  spend only from it. `tx.withdrawal` builds a `FundsWithdrawal` from the
  sender, the sponsor or an allowance.
* `ObjectCache`, `SerialTransactionExecutor`, `ParallelTransactionExecutor`
  and `CachingTransactionExecutor`. `Transaction.addBuildPlugin` and
  `addSerializationPlugin`.
* `TransactionFilter` takes `affectedAddress` and `affectedObject`.
  `emitModule` and `eventType` accept a package-only prefix.
* `parseTransactionBcs` decodes every transaction kind.
* `findRestrictedMoveCalls`, `validateRestrictedMoveCalls`,
  `BuildOptions.intentNames`, `RetryReason`, `PackageUpgradeErrorDetail.digest`.
* `TransactionResponse.sender` is always set; system transactions report
  `0x0`.
* Regenerated gRPC bindings and the GraphQL schema.

### Fixed

* GraphQL page cursors match gRPC: null on an empty page, the last item on a
  final page.
* GraphQL fills `cleverError.errorCode`, reports `0x0` as the sender of system
  transaction events, and does not retry a malformed JSON body.
* A failure without an error reads as `Unknown` on both transports.
* `listEvents` throws when the node omits a required event field.
* gRPC: `events` is `[]` for a transaction without any, an empty cursor is no
  cursor, `getCoinMetadata` returns null on any error, and a shared input
  keeps `NonExclusiveWrite`.

## 0.14.1

### Changed

* `UpgradePolicy` carries the protocol values: use `.value` (0, 128, 192), not
  `.index`.
* BCS names follow upstream: `InsufficientFundsForWithdraw` and
  `SuiBalanceAccumulatorField`.
* gRPC `CoinData.type` is the object type `Coin<T>`, as on GraphQL.
* `setSender` and `setGasOwner` validate and normalize the address.

### Fixed

* BCS: `Owner` decodes `Party`; `MoveObjectType` decodes
  `BalanceAccumulatorField`.
* Builder: arguments without `$kind`, a thunk added twice, whole-number
  `double` balances, string shared versions, and bad gas values in JSON.
* Crypto: `verifyAddress` takes any spelling of an address; `verify` rejects a
  serialized signature of another key or scheme; `equals` across key types is
  false; Secp256 rejects out-of-range keys and path indexes; a `0x` seed works;
  a negative zkLogin seed throws.
* Multisig `verify` returns false for a wrong-scheme member. Passkeys reject an
  off-curve key and a non-base64 challenge.
* gRPC: no status reads as failed, whole JSON numbers are `int`, a missing
  chain id or protocol config throws, `auxiliaryDataDigest` is filled.
* Checkpoint ranges are validated. `waitForTransaction` keeps the gap of a
  one-entry schedule.
* GraphQL errors keep the command index and the source line.
* Faucet: trailing-slash hosts, V2 failure messages, V3 payout checks.
* `formatDigest` on short input; invalid hex and invalid parent ids throw.

## 0.14.0

### Breaking

* `TransactionResponse.transaction` is a typed `TransactionData`, not a base64
  protobuf string.
* `signPersonalMessage` returns the raw message as `bytes`.
* `queryTransactionsByAddress` and `queryTransactionsBySender` pages are newest
  first.
* GraphQL `simulateTransaction` returns events only with `include.events`.
* `verifyZkLoginSignature` takes an `intentScope` (personal messages).

### Changed

* Ledger queries take `after` and `before` together, in any order.
* `moveCall`, `splitCoins` and `transferObjects` accept serialized values, raw
  bytes, results and intents.

### Fixed

* gRPC: system state start time is in ms and keyed by field name;
  `getCoinMetadata` returns null for an unknown coin; no negative u64 values.
* GraphQL: object `include`, `getMoveFunction` signatures, full simulate
  results, system events in `listEvents`.
* Secp256 `verify` returns false instead of throwing; `publicKeyFromRawBytes`
  checks `address` for every key type.
* No more throws on the web in `deriveDynamicFieldId` and the V3 faucet.
* JSON from other SDKs and v1 JSON restore correctly, and keep balance intents
  working.
* Balance intents respect withdrawals already in the transaction.
* BCS: shared objects keep `NonExclusiveWrite`.

## 0.13.4

### Fixed

* `Transaction(tx)` and `getData()` copies no longer share state with the
  original.
* Balance intents no longer mis-point or crash later commands that reuse a
  result.
* GraphQL: `getDynamicFields` works on wrapped parents (a `Table` inside an
  object); `getTransaction` and `listTransactions` return the error, epoch and
  signatures and honor `include`.
* gRPC: `objectTypes` is filled when asked, and `epoch` without effects.
* Filtered `subscribeCheckpoints` no longer emits progress frames as
  checkpoints.

## 0.13.3

### Added

* `getDynamicFields(..., includeValue: true)` returns each field's value BCS in
  `DynamicFieldEntry.value`, on gRPC and GraphQL. It stays null by default and
  for dynamic object fields, whose value lives in the child object.

## 0.13.2

### Changed

* A `createBalance` intent funded from coin objects sends the remainder to the
  sender's address balance with `coin::send_funds`, also when the amount is
  exact, so no coin object is left behind. Coin-only intents and the gas coin
  are unchanged.
* A `createBalance` intent that the address balance covers alone withdraws with
  `balance::redeem_funds`, so no coin is created.

## 0.13.1

### Added

* `FaucetClient.requestSuiFromFaucetV3`: the proof-of-work faucet, the only
  one testnet serves. Takes a `timeout` and `CancelToken`; HTTP errors throw
  `FaucetError` with the faucet's `code` and any payout `digest`.
* `AsyncSigner`, for signers that answer later (hardware wallets, remote
  signers). `Signer` and every keypair are `AsyncSigner`s; keypairs gained
  `signTransaction`.
* `SuiCoreClient.waitForTransaction`: polls until a digest is found, throwing
  `TimeoutException` after `timeout` (60 seconds by default).
* `subscribeTransactions`, `subscribeEvents` and `subscribeCheckpoints` on the
  gRPC client: live streams with the same filters as the list queries.
* `IntentScope` is exported from `package:sui_dart/sui.dart`.

### Changed

* `SignOptions.signer` is an `AsyncSigner`, and `Transaction.sign` awaits it.
  Passing a keypair works as before.

## 0.13.0

### Breaking

* `SignatureScheme` has a new `MLDSA65` value, so exhaustive switches over it
  need a new case.

### Added

* ML-DSA-65 (FIPS 204) keys: `MLDSA65Keypair` and `MLDSA65PublicKey`, flag
  `0x07`. The secret key is the 32-byte seed, so `suiprivkey` import and export
  work as for other schemes. Signing is hedged.
* ML-DSA-65 derivation from mnemonics at `m/94'/784'/{account}'/{change}'/{address}'`,
  also through `SuiAccount.fromMnemonics(..., SignatureScheme.MLDSA65)`.
* ML-DSA-65 multisig members. Combined multisig signatures may be up to 64 KB.
* `derivePath` takes a `masterKey`; `isValidHardenedPath` takes a `purpose`.

### Fixed

* Mnemonics are trimmed, lowercased and single-spaced (`normalizeMnemonics`)
  before checking and hashing, for every key scheme. Extra spaces, tabs,
  newlines or capitals no longer fail; addresses from already-valid input do
  not change.

## 0.12.4

Synced to `1e60c8b`.

### Added

* `TransactionExpired` execution failure: a transaction committed outside its
  `ValidDuring` or `Validity` timestamp window. `MAX_PROTOCOL_VERSION` is 141.

### Fixed

* Ed25519 derivation rejects a path index at or above 2^31, which wrapped onto
  another account, a non-canonical index such as `01'`, and a seed outside 16 to
  64 bytes.

### Changed

* Protos refreshed from `sui-apis` `79485a8`.

## 0.12.3

### Breaking

* Builds let the node fill in unset object versions, gas price, budget and
  payment in one simulation, through `SuiCoreClient.resolveTransactionPlugin`.
  The SDK no longer lists coins, picks gas, or runs a budget dry run.
* A failed resolution throws `SimulationError`, carrying the parsed
  `executionError`.
* Untyped `pure` values resolve only in `splitCoins` and `transferObjects`; in
  a `moveCall` they fail to build.
* `setExpiration(null)` clears the expiration. An explicit `None` counts as set.
* Move abort messages read `MoveAbort in 1st command, abort code: 7, in
  '0x2::m::f' (instruction 3)` on both transports.

### Added

* GraphQL `simulateTransaction` returns the transaction bytes, epoch, and a
  parsed execution error.
* GraphQL builds resolve through a `ResolveTransaction` query that fetches only
  the transaction bytes, epoch, and status.

### Removed

* `Transaction.normalizeInputs`, `resolveObjectReferences`, `isUsedAsMutable`,
  `isUsedAsReceiving`, `isReceivingType`, and `isBuilderCallArg`.
* `BuildOptions.limits` and `protocolConfig`, `GAS_SAFE_OVERHEAD`, `LIMITS`,
  `DefaultOfflineLimits`, and `MAX_OBJECTS_PER_FETCH`.

## 0.12.2

### Added

* `SenderTransaction.moveCalls`: each Move call as `package::module::function`,
  in call order. `moveCallNames` and `moveCallPackages` drop the module.

## 0.12.1

Synced to `045187f`.

### Added

* Requests send `x-sui-client-protocol-version: 138`, unless the caller sets it.
* `gasPaymentMocked` on simulate results, and `MOCKED_GAS_OBJECT_ID`.

### Fixed

* gRPC `simulateTransaction` reported a failed simulation as successful without
  `include.effects`.
* gRPC name-service lookups return `null` only for an unregistered or expired
  name. Other errors now throw.

### Changed

* Protos refreshed from `sui-apis` `ab6a882` (`MLDSA65` signature scheme).

## 0.12.0

Synced to `df494cd`.

### Added

* `Validity` expirations with optional `allowedProposers` (strictly increasing),
  in BCS, JSON, and gRPC. `Transaction.setTransactionExpiration` sets any kind.
* `SenderAllowance` withdrawals: `Inputs.fundsWithdrawal(funder:, allowance:)`.
* `BuildOptions.assumeSufficientAddressBalances` resolves `coinWithBalance` and
  `createBalance` without a client. A transaction that is otherwise complete,
  avoids `tx.gas`, and has a `ValidDuring` or `Validity` expiration also pays
  gas from the address balance.
* BCS variants `EndOfEpochTransactionKind.ForwardingAddressRegistryCreate` and
  `CommandArgumentError.InvalidTxContext`.

### Fixed

* Restoring v1 JSON turned a `ValidDuring` expiration into `None`, changing the
  signed bytes.
* gRPC encoding of a `ValidDuring` threw on a null epoch and dropped timestamps.
* `serialize()` threw on a transaction read from bytes.

### Changed

* An unknown expiration or withdrawal source now throws, instead of becoming
  `None` or `SENDER`.
* Gas selection takes up to `maxGasObjects` coins (256), not one fewer.
* Vendored protos refreshed from `sui-apis` `187995d`, adding a `version` or
  `at_checkpoint` selector to `GetPackageRequest`.

## 0.11.4

### Added

* Move call packages on transaction history. `TransactionHistoryFields` selects
  `MoveCallCommand.function.fullyQualifiedName`, and
  `SenderTransaction.moveCallPackages` carries the package each call targeted,
  in the same order as `moveCallNames`.

## 0.11.3

### Added

* Move call names on transaction history. `TransactionHistoryFields` selects
  `MoveCallCommand.function.name`, and `SenderTransaction.moveCallNames` carries
  them in call order.

## 0.11.2

### Added

* Events on transaction history. `TransactionHistoryFields` now selects
  `effects.events`, and `SenderTransaction.eventTypes` carries the fully
  qualified struct types a transaction emitted. Filled by both
  `queryTransactionsByAddress` and `queryTransactionsBySender`.

## 0.11.1

Synced to `1056b78`.

### Fixed

* GraphQL `getObjects` sends ids 40 at a time. One request carrying every id can
  exceed the node's request size limit.
* gRPC transaction timestamps keep their sub-second part.
* gRPC transaction effects carry the version the node reported.
* gRPC `getTransaction` reports a failed transaction as failed. `effects.status`
  was only requested when `include.effects` was set, so a default call reported
  every transaction as successful.
* GraphQL `getTransaction` and `listTransactions` return the checkpoint sequence
  number, which was always null on that transport.

### Changed

* Vendored protos refreshed from `sui-apis` `201981c`, adding the
  `TransactionExpiration` `VALIDITY` kind and its `AllowedProposers` message.
  The copies under `lib/grpc/proto/` had drifted behind the generated code, and
  `filter.proto` and `query_options.proto` were missing entirely.

### Removed

* Unreachable JSON-RPC response models: `Checkpoint`, `DevInspectResults`,
  `SuiExecutionResult`, `DynamicFieldPage`, `DynamicFieldInfo`, `Paged`,
  `NextCursor`, `ValidatorsApys`, `ValidatorApy`, and the `lib/types/`
  validator, version, and event models. None was exported from `package:sui_dart`.
* `RPCError`, `RPCValidationError`, and `RPCErrorRequest`, left from the removed
  JSON-RPC transport and never exported.

## 0.11.0

Synced to `ad407b5`.

### Added

* `Inputs.fundsWithdrawal` builds a `FUNDS_WITHDRAWAL` input against the sender's
  or sponsor's address balance.
* `coinWithBalance` and `createBalance` source from the address balance when the
  owned coins fall short, returning the leftover there via `coin::send_funds`.
  Funds held as `Balance<T>` were unspendable through this intent.

### Changed

* Gas payment falls back to the address balance when the sender owns no spare SUI
  coin object, instead of throwing `No valid gas coins found for the transaction.`.

### Fixed

* `simulateTransaction` resolves pending intents before converting to gRPC, which
  is synchronous. A `coinWithBalance` intent failed with `Unknown Command kind`.
* Command clones and `addInput` results keep `String` map keys, which the cast to
  `Map<String, dynamic>` on the way to gRPC requires.
* A `FUNDS_WITHDRAWAL` input converts to gRPC after a BCS round trip. Its
  reservation reads back as a `BigInt`, failing every dry run of a parsed
  transaction with `type '_BigIntImpl' is not a subtype of type 'String'`.
* A `ValidDuring` expiration reaches gRPC as `VALID_DURING` rather than `NONE`,
  keeping the replay protection address-balance gas depends on.

## 0.10.1

### Fixed

* `simulateTransaction` no longer disables transaction checks as a side effect of
  `doGasSelection: false`. Checks follow `checksEnabled` alone, and are disabled
  only when it is explicitly `false`. A caller that relied on the old coupling
  for a gasless simulate should pass `checksEnabled: false`, or build the
  transaction first so it carries an expiration.
* The gas budget dry-run simulates against a mocked gas coin instead of asking
  the node to select one, and carries a `ValidDuring` expiration for replay
  protection. Gas paid from the sender's address balance can now be estimated
  without owning a gas coin.
* gRPC conversion reads a tagged-union variant from its sole key when `$kind` is
  absent, which a JSON round-trip omits.

## 0.10.0

Synced to `f033be4`.

### Breaking

* `SuiCoreClient` gained `resolveNameServiceAddress`, `getProtocolConfig`,
  `listTransactions`, and `listEvents`; implementations of the interface must add
  all four.
* `simulateTransaction` no longer requests gas selection by default. It is
  requested only when the transaction's gas payment is an explicitly empty list,
  which means gas is paid from the sender's address balance; a transaction with
  no gas payment is simulated against a mocked gas coin. Pass
  `doGasSelection: true` for the previous behavior.
* `getTransaction` throws `TransactionError` when the digest is unknown. GraphQL
  threw a bare `Exception`; gRPC returned an empty response.

### Fixed

* `coinWithBalance` / `createBalance`: the `coin::destroy_zero` cleanup for an
  exact-balance match is spliced in with the intent's own commands instead of
  appended to the block. Appended cleanup can land after a Move call that
  consumes `Random`, which the chain rejects.
* BCS `TransactionKind` decodes system transactions. `ChangeEpoch`, `Genesis`,
  and `ConsensusCommitPrologue` were unparseable placeholders and now have typed
  payloads; `AuthenticatorStateUpdate`, `EndOfEpochTransaction`,
  `RandomnessStateUpdate`, `ConsensusCommitPrologueV2`–`V4`, and
  `ProgrammableSystemTransaction` were missing entirely.
* A transaction that pays gas from the sender's address balance is built with a
  `ValidDuring` expiration covering the current and next epoch. With no gas coin
  version to bound it and no expiration set, such a transaction could be
  replayed.

### Added

* `listTransactions` and `listEvents` read the indexed ledger on both transports,
  with sender/function and sender/module/type filters, cursor paging in either
  direction, and optional checkpoint bounds. `Page` gained `startCursor` for
  reading back, and `Event` gained `checkpoint`, `transactionDigest`, and
  `eventIndex`.
* `resolveNameServiceAddress` resolves a SuiNS name to an address (`null` when
  the name is unregistered or expired), on both transports.
* `getProtocolConfig` returns `protocolVersion`, `featureFlags`, and
  `attributes`, on both transports.
* `SuiGraphQLClient` forwards the whole Core API as top-level methods, matching
  `SuiGrpcClient`. `executeTransaction` and `verifyZkLoginSignature` still throw
  `UnsupportedError` there.
* `FaucetRateLimitError` is exported from `package:sui_dart/sui.dart`, so the
  throw `requestSuiFromFaucetV2` documents can be caught by type.
* README sections for the ledger queries, name-service resolution, and protocol
  config, and the transport table covers them.
* `ObjectError` carries a transport-neutral `reason`, the requested `objectId`,
  the transport's `code`, and the underlying `cause`. Missing objects report
  `reason: ObjectErrorReason.notFound` and `code: 'notExists'` on both
  transports.

### Changed

* The faucet tests run offline against a stubbed HTTP adapter. They used to call
  the live devnet faucet's retired `/gas` and `/v1/gas` endpoints, so they failed
  on every run.

### gRPC

* Regenerated `lib/grpc/generated/` from the current protobuf definitions.
  `LedgerService` gained the streaming `ListTransactions`/`ListEvents`/
  `ListCheckpoints` RPCs with the `filter` and `query_options` messages;
  `SubscriptionService` gained `SubscribeTransactions`/`SubscribeEvents`; `Event`
  carries its checkpoint, transaction digest, and index; `CommandArgumentError`
  gained `INVALID_TX_CONTEXT`. `listCheckpoints` has no core-client wrapper yet.

## 0.9.1

### Fixed

* `Transaction.toJson()` encoded the raw block snapshot and threw
  "Converting object to an encodable object failed: Instance of
  'TransactionData'".
* Blocks whose commands reference an earlier command's result now serialize to
  JSON. `TransactionResult` was not encodable, so both `toJson` and
  `toJsonAsync` failed on nearly every real transaction.
* `Transaction.object()` no longer resolves an argument onto an existing pure
  input. A value with no object id matched the first pure input, handing back a
  pure argument where an object was wanted and failing on chain with
  `CommandArgumentError { kind: InvalidUsageOfPureArg }`.

## 0.9.0

This release is breaking throughout: the JSON-RPC surface is gone and the
transport layer is unified behind `SuiCoreClient`.

### Added

* `SuiCoreClient`, a transport-agnostic contract for reads, simulate, and
  execute, with `GrpcCoreClient` and `GraphQLCoreClient` implementations
  reachable via `client.core` on `SuiGrpcClient` and `SuiGraphQLClient`.
* README "Choosing a Transport" comparison table.

### Changed

* `SuiGrpcClient` read methods renamed to match `SuiCoreClient`:
  `listCoins`/`listOwnedObjects`/`listBalances`/`listDynamicFields` are now
  `getCoins`/`getOwnedObjects`/`getAllBalances`/`getDynamicFields`.
* `BuildOptions`/`SerializeTransactionOptions`/`SignOptions` take
  `client: SuiCoreClient` (pass `client.core`) instead of `resolutionClient`.
  GraphQL building is read-only: move-call arguments aren't resolved.
* Renamed `grpc/client.dart` to `grpc/sui_grpc_client.dart` and
  `grpc/core.dart` to `grpc/grpc_core_client.dart`.

### Removed

* JSON-RPC surface: `SuiClient`, `JsonRpcProvider`, `JsonRpcClient`,
  `WebsocketClient`, `RawSigner`, `SignerWithProvider`,
  `SerialTransactionExecutor`, `TxnDataSerializer`. Use `SuiGrpcClient` or
  `SuiGraphQLClient`.
* `TxResolutionClient` / `GrpcResolutionClient` and the deprecated `list*`
  aliases on `GrpcCoreClient`.
* Unused `MultiSig` / `PubkeyWeightPair` (`cryptography/multisig.dart`) and
  `SuiPure` (`bcs/sui_pure.dart`). Use `MultiSigPublicKey` and `schemaFromName`
  (`builder/pure.dart`).

## 0.0.1

* Initial version, created by Mofa Labs.

## 0.0.3

* SuiNS
* Websocket
* Secp256r1

* Programmable Transactions Block

## 0.0.4

* Add requestSuiFromFaucetV1
* Fix TransactionBlock decode json data

## 0.1.0

* Refactor JsonRpcProvider
* Add more rpc methods
* Update readme

## 0.1.1

* Add Events API

## 0.1.2

* Add Web Support

## 0.1.3

* Fix query gas object
* Fix setSigner
* Add Web Demo

## 0.1.4

* Fix TransactionBlock
* Rename ED25519 to Ed25519

## 0.1.5

* Fix TransactionBlock Input Type, Estimate Gas

## 0.1.6

* Add zkLogin

## 0.1.7

* Fix hex pad

## 0.2.0

* Add MultiSig
* Add zkLogin Test

## 0.2.1

* export bech32 private key

## 0.3.0

* Refactor Transaction & BCS

## 0.3.1

* Fix dio use default transformer

## 0.3.2

* Fix bugs

## 0.3.3

* Fix example
* Clean code

## 0.3.4

* Perf: resolve move modules
* Bump BCS

## 0.3.5

* Fix map equality in transaction arguments

## 0.3.6

* Fix parse subIndex failed

## 0.3.7

* Config request options

## 0.3.8

* Refactor: major
* Fix: Update GetDynamicFieldObjects param
* Fix: Remove Flutter dependency

## 0.3.9

* Feat: Handle devInspect both Transaction and build result

## 0.3.10

* Fix: Only set sender if transaction input is valid

## 0.4.0

* Feat: gRPC client integration (`SuiGrpcClient` + `GrpcCoreClient`, transaction resolver, type converters, generated proto bindings)
* Feat: Add `deriveDynamicFieldId` helper for one-shot dynamic-field UID lookup
* Feat: Add `toSuiObject()` converter on `GrpcObjectData`
* Feat: Support `FundsWithdrawal` case in `callArgToGrpcInput`
* Feat: Protobuf value conversion functions for dynamic mapping in gRPC core
* Refactor: Align gRPC types with the canonical on-chain types
* Refactor: Replace untyped `Map<String, dynamic>` / `Map<String, bool>` with typed classes in gRPC core
* Refactor: Improved type safety in transaction handling across `GrpcCoreClient` and `SuiGrpcClient`
* Fix: Use `transaction.bcs` instead of `effects.bcs` in `GrpcCoreClient`
* Fix: Cast `typeArguments` to `String` for move calls in `commandToGrpcCommand`
* Fix: Handle non-string version types in `callArgToGrpcInput`
* Chore: Update Sui URLs to include port 443; upgrade SDK to 3.11.0
* Chore: Upgrade `pointycastle` to 4.0.0

## 0.4.1

* Chore: Swap `bip32` / `bip39` for `bip32_plus` / `bip39_plus` (pointycastle ^4 compatible). Removes the need for a `pointycastle` dependency override in consumers.

## 0.5.0

* Chore: Update package metadata (`homepage`, `repository`, `issue_tracker`).
* Feat: Add an `example/` demonstrating account creation, faucet funding, and balance lookup.
* Chore: Tighten dependency lower bounds and widen `web_socket_channel` to `^3.0.3`.
* Refactor: Move platform-specific HTTP adapters under `lib/src/` so the package reports correct platform support (Android, iOS, Windows, macOS, Linux).
* Style: Resolve all `dart analyze` warnings — add public-API type annotations, remove dead code, and escape doc comments.

## 0.5.1

* Fix: Relax `meta` constraint to `^1.18.0` (was `^1.18.3`). `^1.18.3` cannot resolve on current Flutter stable, which pins `meta 1.18.0`; the package only uses `@immutable`.

## 0.6.0

Synced to `f898c13`.

### Breaking

* `computeZkLoginAddressFromSeed` and `toZkLoginPublicIdentifier` take a `legacyAddress` named argument (defaults to `false`). Previously the two functions disagreed on seed encoding (unpadded vs padded), so the address derived from a seed did not match the address derived from the public identifier. Pass `legacyAddress: true` for the deprecated legacy derivation.
* `Ed25519Keypair.fromSecretKey` now validates the secret key by default (`skipValidation` defaults to `false`).
* BCS `ExecutionStatus` variant `Failed` renamed to `Failure`; effects field `congestedObjects` renamed to `congested_objects`; `UnchangedSharedKind` (variants `MutateDeleted`/`ReadDeleted`) renamed to `UnchangedConsensusKind` (`MutateConsensusStreamEnded`/`ReadConsensusStreamEnded`); effects field `unchangedSharedObjects` renamed to `unchangedConsensusObjects`.

### Fixes

* BCS: `Owner.ConsensusAddressOwner` field order corrected to `{startVersion, owner}` (the previous order produced wrong bytes).
* BCS: `TransactionEffects` is now an enum (`{V1, V2}`) instead of a struct; decoding effects as a struct read both versions back-to-back.
* BCS: added the newer `ExecutionFailureStatus` and `CommandArgumentError` variants, plus `ObjectOut.AccumulatorWriteV1` and the accumulator types, so current chain effects decode without out-of-range-tag errors.
* Transaction builder: `isUsedAsMutable` no longer marks nearly every shared-object input mutable (inverted `MergeCoins`/`SplitCoins` conditions); shared-object mutability now also honors an explicit `mutable` flag.
* Transaction builder: `splitCoins`, `mergeCoins`, `transferObjects`, and `makeMoveVec` now accept string object IDs and route object-position arguments through `object()`.
* Transaction builder: `Transaction.from` accepts base64 BCS bytes in addition to JSON; `getIdFromCallArg` normalizes unresolved object IDs.
* Type parsing: `parseStructTag` rejects malformed tags (empty components, trailing content); `parseTypeTag` handles `vector<...>` (including `vector<struct>`); `normalizeStructTag` rejects top-level vector strings.
* `isValidTransactionDigest` now validates Base58 (digests are Base58, not Base64).
* zkLogin: the Google issuer is normalized consistently across address and public-identifier derivation; `ZkLoginPublicIdentifier` gains legacy/non-legacy handling (`legacyAddress`, `fromBytes({address, legacyAddress})`, `fromProof`, `verifyAddress`).
* Crypto: secp256k1/secp256r1 verification rejects non-canonical (high-S) signatures; point recovery uses the correct per-curve field prime (was hardcoded to secp256k1).
* `ed25519_hd_key.getPublicKey(withZeroByte: true)` no longer crashes on the fixed-length buffer.

### Added

* `lib/cryptography/verify.dart`: `verifySignature`/`verifyPersonalMessageSignature`/`verifyTransactionSignature`, their non-throwing `isValid*` variants, and `publicKeyFromSuiBytes`.
* `lib/utils/format.dart`: `parseToUnits`, `parseToMist`, `formatAddress`, `formatDigest`.
* `lib/utils/move_registry.dart`: `isValidNamedPackage`, `isValidNamedType`.
* `common.dart`: `isValidStructTag`, `isValidTypeTag`, `isValidMoveIdentifier`.
* BCS: `CallArg.FundsWithdrawal` (with `Reservation`/`WithdrawalType`/`WithdrawFrom`), `TransactionExpiration.ValidDuring`, and the `Object`/`ObjectInner`/`MovePackage` schema.
* `FaucetClient.requestSuiFromFaucetV2` (`/v2/gas`) with `FaucetResponseV2`; `V0`/`V1`/status methods are deprecated.
* `PublicKey.verifyAddress`; `MultiSigPublicKey.getThreshold`/`getPublicKeys`; `Ed25519Keypair.deriveKeypairFromSeed`; `deriveObjectId`; constants `SUI_RANDOM_OBJECT_ID`, `SUI_COIN_REGISTRY_OBJECT_ID`, `SUI_DENY_LIST_OBJECT_ID`.

## 0.7.0

Synced to `f898c13`.

### Fixed

* `Transaction.serialize()` no longer throws `Converting object to an encodable object failed`. `serializeV1TransactionData` left the per-command argument/module lists as lazy `Iterable`s (`.map(...)` without `.toList()`), which `jsonEncode` cannot encode; they are now materialized.

### Added

* `Signer` base class (`lib/cryptography/signer.dart`) — a transport-agnostic signing interface with `signTransaction`/`signPersonalMessage` built on `signWithIntent`.
* `ZkLoginSigner` (`lib/zklogin/signer.dart`) — wraps an ephemeral `Keypair` and converts its signatures into zkLogin signatures using the proof `inputs` + `maxEpoch`. Optional `address` validates the derived address against the `legacyAddress` flag. Uses no Poseidon.
* `MultiSigSigner` (`lib/multisig/multisig_signer.dart`) — wraps a `MultiSigPublicKey` and its member keypairs; `signTransaction`/`signPersonalMessage` collect and combine the members' partial signatures. Validates membership, deduplication, and that the combined weight meets the threshold.
* `jwtDecode` (`lib/zklogin/jwt_decode.dart`) — decode a JWT's payload or header without signature verification (`InvalidTokenError` on malformed input).
* `getExtendedEphemeralPublicKey` (`lib/zklogin/utils.dart`) — the flag-prefixed base64 ephemeral public key the zkLogin proving service expects.

### gRPC

* Regenerated `lib/grpc/generated/` from the latest protobuf definitions. `AccumulatorWrite` now carries the authenticated-events shape (`value_kind` + `integer_value` / `integer_tuple` / `event_digest_value`, the `EventDigestEntry` message, and the `AccumulatorValue` enum); `object` and `transaction_execution_service` messages picked up their new fields.
* Added the `ForkingService` (`sui/forking/v1alpha`) client and exposed it as `SuiGrpcClient.forkingService` (admin-only; for `sui-fork` instances).

## 0.8.0

Synced to `f898c13`.

### Added

* Passkey (WebAuthn) signature verification: `PasskeyPublicKey` and `parseSerializedPasskeySignature` (`lib/cryptography/passkey_publickey.dart`), with `SignatureScheme.Passkey` (flag `0x06`) wired into `parseSerializedSignature`, `publicKeyFromRawBytes`, and `publicKeyFromSuiBytes`. Verification reconstructs the WebAuthn signing payload and checks the inner secp256r1 signature against the embedded key.
* Passkey signing (`lib/cryptography/passkey_keypair.dart`): `PasskeyKeypair` plus a `PasskeyProvider` interface the host app backs with a platform WebAuthn/credentials binding. Handles DER signature parsing, low-S normalization, deriving the secp256r1 key from the DER `SubjectPublicKeyInfo`, and assembling the serialized passkey signature; `signAndRecover`/`findCommonPublicKey` identify an existing passkey's key. Signing is async.
* `coinWithBalance` / `createBalance` intents (`lib/builder/intents/coin_with_balance.dart`): `tx.add(coinWithBalance({type, balance}))` yields a coin (or balance) of an exact amount, with the sender's coins selected, merged, and split at build time. Backed by a new async intent-resolution pipeline (`Transaction.addIntentResolver`) and `TransactionBlockDataBuilder.replaceCommand` (which remaps argument indices after splicing). SUI uses the gas coin unless `useGasCoin: false`. Requires a client and sender. The address-balance withdrawal path is not used; surplus remains an owned coin.
* `Transaction.toJsonAsync` / `prepareForSerialization` / `isPreparedForSerialization`: async JSON serialization that resolves intents first (without requiring gas/sender), with a `supportedIntents` option to leave intents for the recipient to resolve. The synchronous `toJson()` is unchanged.
* `SerialTransactionExecutor` (`lib/builder/executor/serial_transaction_executor.dart`): signs and executes transactions one at a time for a single account, reusing the gas coin from each transaction's effects so back-to-back transactions don't wait for indexing. Includes a `SerialQueue` utility. (Caches only the gas coin, not arbitrary owned-object versions; there is no parallel executor.)

## 0.8.1

### Added

* gRPC transaction building: `GrpcResolutionClient` + `BuildOptions.resolutionClient` build transactions over gRPC (coin selection, object/gas/move resolution, dry-run via `simulateTransaction`); `TxResolutionClient` abstracts the transport. Validated on mainnet.
* `SuiGrpcClient`: `buildTransaction` / `signAndExecuteTransaction` (end-to-end over gRPC) and `getDynamicFieldObject` (the `suix_getDynamicFieldObject` equivalent).
* gRPC `Event` exposes `json` alongside `bcs` (u64 fields lose precision in `json`; decode `bcs`).

### Fixed

* gRPC `simulateTransaction(commandResults: true)` / devInspect now return Move call return values — the read mask omitted `command_outputs`, so the server returned none.

### Deprecated

* JSON-RPC layer (`SuiClient`, `JsonRpcClient`, `JsonRpcProvider`, `SignerWithProvider`, `RawSigner`) in favor of `SuiGrpcClient`; JSON-RPC sunsets ~July 2026. Still functional; removed in a future major.

## 0.8.2

### Fixed

* gRPC `simulateTransaction(events: true)` / devInspect now return emitted events — the read mask requested `events` instead of `transaction.events` (events are nested under `transaction`), so the server returned none.

## 0.8.3

### Added

* `ObjectIncludeOptions.display` + `ObjectData.display`: gRPC object reads can fetch the rendered Sui Display (`name`, `image_url`, …) as a `Map`. Null when the type has no Display template.

## 0.8.4

### Fixed

* gRPC event reads: the events read mask used `transaction.events`, which the node rejects as an invalid path (`INVALID_ARGUMENT`), so `getTransaction` / `executeTransaction` / `simulateTransaction(events: true)` returned no events. Corrected to the top-level `events` field, verified against mainnet. Reverts the incorrect 0.8.2 change.
* gRPC dry-run: `dryRunTransaction` simulated without requesting `effects`, so auto gas-budget estimation had no `gasUsed` and a failed simulation reported success. It now requests `effects`.

## 0.8.5

### Changed

* Bump `bcs_dart` to `^0.2.1`.
* Rewrite the README transaction-building guide.

## 0.8.6

### Added

* `simulateTransaction` accepts `checksEnabled`. Pass `false` to run the transaction checks as DISABLED (maps to the gRPC `SimulateTransactionRequest.checks` field). When disabled, the node ignores `doGasSelection`, so an unfunded sender can simulate without gas.

## 0.8.7

### Fixed

* gRPC `simulateTransaction(events: true)` returned no events, so event-driven read queries came back empty. `SimulateTransactionResponse` nests the executed transaction under `transaction`, so simulate now builds its own `transaction.`-prefixed read mask (`_simulateReadMask`), naming the derived per-event JSON explicitly, while `getTransaction` / `executeTransaction` keep the top-level `events` mask. This resolves the 0.8.2/0.8.4 flip-flop, where one shared mask could not satisfy both response shapes: 0.8.2 switched it to `transaction.events` and broke get/execute; 0.8.4 reverted to `events` and re-broke simulate.

### Changed

* `simulateTransaction` disables transaction checks by default when `doGasSelection` is `false` — a read-only simulate has no gas to satisfy gas checks. Gas-selecting simulations keep the node default so real gas/validity errors still surface; pass `checksEnabled` to override.

## 0.8.8

### Added

* Add `SuiGraphQLClient` and `GraphQLTransport` with custom queries, structured
  errors, partial data, cancellation, and cursor pagination.
* Add generated typed operations for transaction and object history, gas
  summaries, events, epochs, validators, and stakes.
* Add a checked-in Sui GraphQL schema and schema-refresh tooling.
