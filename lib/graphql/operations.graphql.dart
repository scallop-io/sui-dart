// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
import 'package:gql/ast.dart';
import 'schema.graphql.dart';

class Fragment$CoreTransactionFields {
  Fragment$CoreTransactionFields({
    required this.digest,
    this.sender,
    this.transactionBcs,
    this.transactionJson,
    required this.signatures,
    this.effects,
  });

  factory Fragment$CoreTransactionFields.fromJson(Map<String, dynamic> json) {
    final l$digest = json['digest'];
    final l$sender = json['sender'];
    final l$transactionBcs = json['transactionBcs'];
    final l$transactionJson = json['transactionJson'];
    final l$signatures = json['signatures'];
    final l$effects = json['effects'];
    return Fragment$CoreTransactionFields(
      digest: (l$digest as String),
      sender: l$sender == null
          ? null
          : Fragment$CoreTransactionFields$sender.fromJson(
              (l$sender as Map<String, dynamic>),
            ),
      transactionBcs: (l$transactionBcs as String?),
      transactionJson: (l$transactionJson as Map<String, dynamic>?),
      signatures: (l$signatures as List<dynamic>)
          .map(
            (e) => Fragment$CoreTransactionFields$signatures.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      effects: l$effects == null
          ? null
          : Fragment$CoreTransactionFields$effects.fromJson(
              (l$effects as Map<String, dynamic>),
            ),
    );
  }

  final String digest;

  final Fragment$CoreTransactionFields$sender? sender;

  final String? transactionBcs;

  final Map<String, dynamic>? transactionJson;

  final List<Fragment$CoreTransactionFields$signatures> signatures;

  final Fragment$CoreTransactionFields$effects? effects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$digest = digest;
    _resultData['digest'] = l$digest;
    final l$sender = sender;
    _resultData['sender'] = l$sender?.toJson();
    final l$transactionBcs = transactionBcs;
    _resultData['transactionBcs'] = l$transactionBcs;
    final l$transactionJson = transactionJson;
    _resultData['transactionJson'] = l$transactionJson;
    final l$signatures = signatures;
    _resultData['signatures'] = l$signatures.map((e) => e.toJson()).toList();
    final l$effects = effects;
    _resultData['effects'] = l$effects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$digest = digest;
    final l$sender = sender;
    final l$transactionBcs = transactionBcs;
    final l$transactionJson = transactionJson;
    final l$signatures = signatures;
    final l$effects = effects;
    return Object.hashAll([
      l$digest,
      l$sender,
      l$transactionBcs,
      l$transactionJson,
      Object.hashAll(l$signatures.map((v) => v)),
      l$effects,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreTransactionFields ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    final l$sender = sender;
    final lOther$sender = other.sender;
    if (l$sender != lOther$sender) {
      return false;
    }
    final l$transactionBcs = transactionBcs;
    final lOther$transactionBcs = other.transactionBcs;
    if (l$transactionBcs != lOther$transactionBcs) {
      return false;
    }
    final l$transactionJson = transactionJson;
    final lOther$transactionJson = other.transactionJson;
    if (l$transactionJson != lOther$transactionJson) {
      return false;
    }
    final l$signatures = signatures;
    final lOther$signatures = other.signatures;
    if (l$signatures.length != lOther$signatures.length) {
      return false;
    }
    for (int i = 0; i < l$signatures.length; i++) {
      final l$signatures$entry = l$signatures[i];
      final lOther$signatures$entry = lOther$signatures[i];
      if (l$signatures$entry != lOther$signatures$entry) {
        return false;
      }
    }
    final l$effects = effects;
    final lOther$effects = other.effects;
    if (l$effects != lOther$effects) {
      return false;
    }
    return true;
  }
}

const fragmentDefinitionCoreTransactionFields = FragmentDefinitionNode(
  name: NameNode(value: 'CoreTransactionFields'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'Transaction'), isNonNull: false),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'digest'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'sender'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'address'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'transactionBcs'),
        alias: null,
        arguments: [],
        directives: [
          DirectiveNode(
            name: NameNode(value: 'include'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'if'),
                value: VariableNode(name: NameNode(value: 'includeBcs')),
              ),
            ],
          ),
        ],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'transactionJson'),
        alias: null,
        arguments: [],
        directives: [
          DirectiveNode(
            name: NameNode(value: 'include'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'if'),
                value: VariableNode(
                  name: NameNode(value: 'includeTransaction'),
                ),
              ),
            ],
          ),
        ],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'signatures'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'signatureBytes'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'effects'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'status'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'timestamp'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'checkpoint'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'sequenceNumber'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'epoch'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'epochId'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'executionError'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'message'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'abortCode'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'sourceLineNumber'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'instructionOffset'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'identifier'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'constant'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'module'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'name'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                        FieldNode(
                          name: NameNode(value: 'package'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: SelectionSetNode(
                            selections: [
                              FieldNode(
                                name: NameNode(value: 'address'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: null,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  FieldNode(
                    name: NameNode(value: 'function'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'name'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'effectsBcs'),
              alias: null,
              arguments: [],
              directives: [
                DirectiveNode(
                  name: NameNode(value: 'include'),
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'if'),
                      value: VariableNode(
                        name: NameNode(value: 'includeEffects'),
                      ),
                    ),
                  ],
                ),
              ],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'effectsJson'),
              alias: null,
              arguments: [],
              directives: [
                DirectiveNode(
                  name: NameNode(value: 'include'),
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'if'),
                      value: VariableNode(
                        name: NameNode(value: 'includeEffectsJson'),
                      ),
                    ),
                  ],
                ),
              ],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'balanceChanges'),
              alias: null,
              arguments: [
                ArgumentNode(
                  name: NameNode(value: 'first'),
                  value: IntValueNode(value: '50'),
                ),
              ],
              directives: [
                DirectiveNode(
                  name: NameNode(value: 'include'),
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'if'),
                      value: VariableNode(
                        name: NameNode(value: 'includeBalanceChanges'),
                      ),
                    ),
                  ],
                ),
              ],
              selectionSet: SelectionSetNode(
                selections: [
                  FragmentSpreadNode(
                    name: NameNode(value: 'CoreBalanceChangePage'),
                    directives: [],
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'events'),
              alias: null,
              arguments: [
                ArgumentNode(
                  name: NameNode(value: 'first'),
                  value: IntValueNode(value: '50'),
                ),
              ],
              directives: [
                DirectiveNode(
                  name: NameNode(value: 'include'),
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'if'),
                      value: VariableNode(
                        name: NameNode(value: 'includeEvents'),
                      ),
                    ),
                  ],
                ),
              ],
              selectionSet: SelectionSetNode(
                selections: [
                  FragmentSpreadNode(
                    name: NameNode(value: 'CoreEventPage'),
                    directives: [],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ],
  ),
);
const documentNodeFragmentCoreTransactionFields = DocumentNode(
  definitions: [
    fragmentDefinitionCoreTransactionFields,
    fragmentDefinitionCoreBalanceChangePage,
    fragmentDefinitionCoreEventPage,
  ],
);

class Fragment$CoreTransactionFields$sender {
  Fragment$CoreTransactionFields$sender({required this.address});

  factory Fragment$CoreTransactionFields$sender.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$CoreTransactionFields$sender(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreTransactionFields$sender ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreTransactionFields$signatures {
  Fragment$CoreTransactionFields$signatures({this.signatureBytes});

  factory Fragment$CoreTransactionFields$signatures.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$signatureBytes = json['signatureBytes'];
    return Fragment$CoreTransactionFields$signatures(
      signatureBytes: (l$signatureBytes as String?),
    );
  }

  final String? signatureBytes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$signatureBytes = signatureBytes;
    _resultData['signatureBytes'] = l$signatureBytes;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$signatureBytes = signatureBytes;
    return Object.hashAll([l$signatureBytes]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreTransactionFields$signatures ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$signatureBytes = signatureBytes;
    final lOther$signatureBytes = other.signatureBytes;
    if (l$signatureBytes != lOther$signatureBytes) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreTransactionFields$effects {
  Fragment$CoreTransactionFields$effects({
    this.status,
    this.timestamp,
    this.checkpoint,
    this.epoch,
    this.executionError,
    this.effectsBcs,
    this.effectsJson,
    this.balanceChanges,
    this.events,
  });

  factory Fragment$CoreTransactionFields$effects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$status = json['status'];
    final l$timestamp = json['timestamp'];
    final l$checkpoint = json['checkpoint'];
    final l$epoch = json['epoch'];
    final l$executionError = json['executionError'];
    final l$effectsBcs = json['effectsBcs'];
    final l$effectsJson = json['effectsJson'];
    final l$balanceChanges = json['balanceChanges'];
    final l$events = json['events'];
    return Fragment$CoreTransactionFields$effects(
      status: l$status == null
          ? null
          : fromJson$Enum$ExecutionStatus((l$status as String)),
      timestamp: (l$timestamp as String?),
      checkpoint: l$checkpoint == null
          ? null
          : Fragment$CoreTransactionFields$effects$checkpoint.fromJson(
              (l$checkpoint as Map<String, dynamic>),
            ),
      epoch: l$epoch == null
          ? null
          : Fragment$CoreTransactionFields$effects$epoch.fromJson(
              (l$epoch as Map<String, dynamic>),
            ),
      executionError: l$executionError == null
          ? null
          : Fragment$CoreTransactionFields$effects$executionError.fromJson(
              (l$executionError as Map<String, dynamic>),
            ),
      effectsBcs: (l$effectsBcs as String?),
      effectsJson: (l$effectsJson as Map<String, dynamic>?),
      balanceChanges: l$balanceChanges == null
          ? null
          : Fragment$CoreBalanceChangePage.fromJson(
              (l$balanceChanges as Map<String, dynamic>),
            ),
      events: l$events == null
          ? null
          : Fragment$CoreEventPage.fromJson((l$events as Map<String, dynamic>)),
    );
  }

  final Enum$ExecutionStatus? status;

  final String? timestamp;

  final Fragment$CoreTransactionFields$effects$checkpoint? checkpoint;

  final Fragment$CoreTransactionFields$effects$epoch? epoch;

  final Fragment$CoreTransactionFields$effects$executionError? executionError;

  final String? effectsBcs;

  final Map<String, dynamic>? effectsJson;

  final Fragment$CoreBalanceChangePage? balanceChanges;

  final Fragment$CoreEventPage? events;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$status = status;
    _resultData['status'] = l$status == null
        ? null
        : toJson$Enum$ExecutionStatus(l$status);
    final l$timestamp = timestamp;
    _resultData['timestamp'] = l$timestamp;
    final l$checkpoint = checkpoint;
    _resultData['checkpoint'] = l$checkpoint?.toJson();
    final l$epoch = epoch;
    _resultData['epoch'] = l$epoch?.toJson();
    final l$executionError = executionError;
    _resultData['executionError'] = l$executionError?.toJson();
    final l$effectsBcs = effectsBcs;
    _resultData['effectsBcs'] = l$effectsBcs;
    final l$effectsJson = effectsJson;
    _resultData['effectsJson'] = l$effectsJson;
    final l$balanceChanges = balanceChanges;
    _resultData['balanceChanges'] = l$balanceChanges?.toJson();
    final l$events = events;
    _resultData['events'] = l$events?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$status = status;
    final l$timestamp = timestamp;
    final l$checkpoint = checkpoint;
    final l$epoch = epoch;
    final l$executionError = executionError;
    final l$effectsBcs = effectsBcs;
    final l$effectsJson = effectsJson;
    final l$balanceChanges = balanceChanges;
    final l$events = events;
    return Object.hashAll([
      l$status,
      l$timestamp,
      l$checkpoint,
      l$epoch,
      l$executionError,
      l$effectsBcs,
      l$effectsJson,
      l$balanceChanges,
      l$events,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreTransactionFields$effects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$timestamp = timestamp;
    final lOther$timestamp = other.timestamp;
    if (l$timestamp != lOther$timestamp) {
      return false;
    }
    final l$checkpoint = checkpoint;
    final lOther$checkpoint = other.checkpoint;
    if (l$checkpoint != lOther$checkpoint) {
      return false;
    }
    final l$epoch = epoch;
    final lOther$epoch = other.epoch;
    if (l$epoch != lOther$epoch) {
      return false;
    }
    final l$executionError = executionError;
    final lOther$executionError = other.executionError;
    if (l$executionError != lOther$executionError) {
      return false;
    }
    final l$effectsBcs = effectsBcs;
    final lOther$effectsBcs = other.effectsBcs;
    if (l$effectsBcs != lOther$effectsBcs) {
      return false;
    }
    final l$effectsJson = effectsJson;
    final lOther$effectsJson = other.effectsJson;
    if (l$effectsJson != lOther$effectsJson) {
      return false;
    }
    final l$balanceChanges = balanceChanges;
    final lOther$balanceChanges = other.balanceChanges;
    if (l$balanceChanges != lOther$balanceChanges) {
      return false;
    }
    final l$events = events;
    final lOther$events = other.events;
    if (l$events != lOther$events) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreTransactionFields$effects$checkpoint {
  Fragment$CoreTransactionFields$effects$checkpoint({
    required this.sequenceNumber,
  });

  factory Fragment$CoreTransactionFields$effects$checkpoint.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$sequenceNumber = json['sequenceNumber'];
    return Fragment$CoreTransactionFields$effects$checkpoint(
      sequenceNumber: (l$sequenceNumber as int),
    );
  }

  final int sequenceNumber;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sequenceNumber = sequenceNumber;
    _resultData['sequenceNumber'] = l$sequenceNumber;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sequenceNumber = sequenceNumber;
    return Object.hashAll([l$sequenceNumber]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreTransactionFields$effects$checkpoint ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sequenceNumber = sequenceNumber;
    final lOther$sequenceNumber = other.sequenceNumber;
    if (l$sequenceNumber != lOther$sequenceNumber) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreTransactionFields$effects$epoch {
  Fragment$CoreTransactionFields$effects$epoch({required this.epochId});

  factory Fragment$CoreTransactionFields$effects$epoch.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$epochId = json['epochId'];
    return Fragment$CoreTransactionFields$effects$epoch(
      epochId: (l$epochId as int),
    );
  }

  final int epochId;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$epochId = epochId;
    _resultData['epochId'] = l$epochId;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$epochId = epochId;
    return Object.hashAll([l$epochId]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreTransactionFields$effects$epoch ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$epochId = epochId;
    final lOther$epochId = other.epochId;
    if (l$epochId != lOther$epochId) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreTransactionFields$effects$executionError {
  Fragment$CoreTransactionFields$effects$executionError({
    required this.message,
    this.abortCode,
    this.sourceLineNumber,
    this.instructionOffset,
    this.identifier,
    this.constant,
    this.module,
    this.function,
  });

  factory Fragment$CoreTransactionFields$effects$executionError.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$abortCode = json['abortCode'];
    final l$sourceLineNumber = json['sourceLineNumber'];
    final l$instructionOffset = json['instructionOffset'];
    final l$identifier = json['identifier'];
    final l$constant = json['constant'];
    final l$module = json['module'];
    final l$function = json['function'];
    return Fragment$CoreTransactionFields$effects$executionError(
      message: (l$message as String),
      abortCode: (l$abortCode as String?),
      sourceLineNumber: (l$sourceLineNumber as int?),
      instructionOffset: (l$instructionOffset as int?),
      identifier: (l$identifier as String?),
      constant: (l$constant as String?),
      module: l$module == null
          ? null
          : Fragment$CoreTransactionFields$effects$executionError$module.fromJson(
              (l$module as Map<String, dynamic>),
            ),
      function: l$function == null
          ? null
          : Fragment$CoreTransactionFields$effects$executionError$function.fromJson(
              (l$function as Map<String, dynamic>),
            ),
    );
  }

  final String message;

  final String? abortCode;

  final int? sourceLineNumber;

  final int? instructionOffset;

  final String? identifier;

  final String? constant;

  final Fragment$CoreTransactionFields$effects$executionError$module? module;

  final Fragment$CoreTransactionFields$effects$executionError$function?
  function;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$message = message;
    _resultData['message'] = l$message;
    final l$abortCode = abortCode;
    _resultData['abortCode'] = l$abortCode;
    final l$sourceLineNumber = sourceLineNumber;
    _resultData['sourceLineNumber'] = l$sourceLineNumber;
    final l$instructionOffset = instructionOffset;
    _resultData['instructionOffset'] = l$instructionOffset;
    final l$identifier = identifier;
    _resultData['identifier'] = l$identifier;
    final l$constant = constant;
    _resultData['constant'] = l$constant;
    final l$module = module;
    _resultData['module'] = l$module?.toJson();
    final l$function = function;
    _resultData['function'] = l$function?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$abortCode = abortCode;
    final l$sourceLineNumber = sourceLineNumber;
    final l$instructionOffset = instructionOffset;
    final l$identifier = identifier;
    final l$constant = constant;
    final l$module = module;
    final l$function = function;
    return Object.hashAll([
      l$message,
      l$abortCode,
      l$sourceLineNumber,
      l$instructionOffset,
      l$identifier,
      l$constant,
      l$module,
      l$function,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreTransactionFields$effects$executionError ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$abortCode = abortCode;
    final lOther$abortCode = other.abortCode;
    if (l$abortCode != lOther$abortCode) {
      return false;
    }
    final l$sourceLineNumber = sourceLineNumber;
    final lOther$sourceLineNumber = other.sourceLineNumber;
    if (l$sourceLineNumber != lOther$sourceLineNumber) {
      return false;
    }
    final l$instructionOffset = instructionOffset;
    final lOther$instructionOffset = other.instructionOffset;
    if (l$instructionOffset != lOther$instructionOffset) {
      return false;
    }
    final l$identifier = identifier;
    final lOther$identifier = other.identifier;
    if (l$identifier != lOther$identifier) {
      return false;
    }
    final l$constant = constant;
    final lOther$constant = other.constant;
    if (l$constant != lOther$constant) {
      return false;
    }
    final l$module = module;
    final lOther$module = other.module;
    if (l$module != lOther$module) {
      return false;
    }
    final l$function = function;
    final lOther$function = other.function;
    if (l$function != lOther$function) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreTransactionFields$effects$executionError$module {
  Fragment$CoreTransactionFields$effects$executionError$module({
    required this.name,
    this.package,
  });

  factory Fragment$CoreTransactionFields$effects$executionError$module.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$package = json['package'];
    return Fragment$CoreTransactionFields$effects$executionError$module(
      name: (l$name as String),
      package: l$package == null
          ? null
          : Fragment$CoreTransactionFields$effects$executionError$module$package.fromJson(
              (l$package as Map<String, dynamic>),
            ),
    );
  }

  final String name;

  final Fragment$CoreTransactionFields$effects$executionError$module$package?
  package;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$package = package;
    _resultData['package'] = l$package?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$package = package;
    return Object.hashAll([l$name, l$package]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$CoreTransactionFields$effects$executionError$module ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$package = package;
    final lOther$package = other.package;
    if (l$package != lOther$package) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreTransactionFields$effects$executionError$module$package {
  Fragment$CoreTransactionFields$effects$executionError$module$package({
    required this.address,
  });

  factory Fragment$CoreTransactionFields$effects$executionError$module$package.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$CoreTransactionFields$effects$executionError$module$package(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$CoreTransactionFields$effects$executionError$module$package ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreTransactionFields$effects$executionError$function {
  Fragment$CoreTransactionFields$effects$executionError$function({
    required this.name,
  });

  factory Fragment$CoreTransactionFields$effects$executionError$function.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    return Fragment$CoreTransactionFields$effects$executionError$function(
      name: (l$name as String),
    );
  }

  final String name;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    return Object.hashAll([l$name]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$CoreTransactionFields$effects$executionError$function ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreBalanceChangePage {
  Fragment$CoreBalanceChangePage({required this.pageInfo, required this.nodes});

  factory Fragment$CoreBalanceChangePage.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Fragment$CoreBalanceChangePage(
      pageInfo: Fragment$CoreBalanceChangePage$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) => Fragment$CoreBalanceChangePage$nodes.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Fragment$CoreBalanceChangePage$pageInfo pageInfo;

  final List<Fragment$CoreBalanceChangePage$nodes> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreBalanceChangePage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

const fragmentDefinitionCoreBalanceChangePage = FragmentDefinitionNode(
  name: NameNode(value: 'CoreBalanceChangePage'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(
      name: NameNode(value: 'BalanceChangeConnection'),
      isNonNull: false,
    ),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'pageInfo'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'hasNextPage'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'endCursor'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'nodes'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'owner'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'address'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'coinType'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'repr'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'amount'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
    ],
  ),
);
const documentNodeFragmentCoreBalanceChangePage = DocumentNode(
  definitions: [fragmentDefinitionCoreBalanceChangePage],
);

class Fragment$CoreBalanceChangePage$pageInfo {
  Fragment$CoreBalanceChangePage$pageInfo({
    required this.hasNextPage,
    this.endCursor,
  });

  factory Fragment$CoreBalanceChangePage$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    final l$endCursor = json['endCursor'];
    return Fragment$CoreBalanceChangePage$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$endCursor = endCursor;
    return Object.hashAll([l$hasNextPage, l$endCursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreBalanceChangePage$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreBalanceChangePage$nodes {
  Fragment$CoreBalanceChangePage$nodes({
    this.owner,
    this.coinType,
    this.amount,
  });

  factory Fragment$CoreBalanceChangePage$nodes.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$owner = json['owner'];
    final l$coinType = json['coinType'];
    final l$amount = json['amount'];
    return Fragment$CoreBalanceChangePage$nodes(
      owner: l$owner == null
          ? null
          : Fragment$CoreBalanceChangePage$nodes$owner.fromJson(
              (l$owner as Map<String, dynamic>),
            ),
      coinType: l$coinType == null
          ? null
          : Fragment$CoreBalanceChangePage$nodes$coinType.fromJson(
              (l$coinType as Map<String, dynamic>),
            ),
      amount: (l$amount as String?),
    );
  }

  final Fragment$CoreBalanceChangePage$nodes$owner? owner;

  final Fragment$CoreBalanceChangePage$nodes$coinType? coinType;

  final String? amount;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$owner = owner;
    _resultData['owner'] = l$owner?.toJson();
    final l$coinType = coinType;
    _resultData['coinType'] = l$coinType?.toJson();
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$owner = owner;
    final l$coinType = coinType;
    final l$amount = amount;
    return Object.hashAll([l$owner, l$coinType, l$amount]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreBalanceChangePage$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$owner = owner;
    final lOther$owner = other.owner;
    if (l$owner != lOther$owner) {
      return false;
    }
    final l$coinType = coinType;
    final lOther$coinType = other.coinType;
    if (l$coinType != lOther$coinType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreBalanceChangePage$nodes$owner {
  Fragment$CoreBalanceChangePage$nodes$owner({required this.address});

  factory Fragment$CoreBalanceChangePage$nodes$owner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$CoreBalanceChangePage$nodes$owner(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreBalanceChangePage$nodes$owner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreBalanceChangePage$nodes$coinType {
  Fragment$CoreBalanceChangePage$nodes$coinType({required this.repr});

  factory Fragment$CoreBalanceChangePage$nodes$coinType.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$repr = json['repr'];
    return Fragment$CoreBalanceChangePage$nodes$coinType(
      repr: (l$repr as String),
    );
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreBalanceChangePage$nodes$coinType ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreEventPage {
  Fragment$CoreEventPage({required this.pageInfo, required this.nodes});

  factory Fragment$CoreEventPage.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Fragment$CoreEventPage(
      pageInfo: Fragment$CoreEventPage$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) => Fragment$CoreEventPage$nodes.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Fragment$CoreEventPage$pageInfo pageInfo;

  final List<Fragment$CoreEventPage$nodes> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreEventPage || runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

const fragmentDefinitionCoreEventPage = FragmentDefinitionNode(
  name: NameNode(value: 'CoreEventPage'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(
      name: NameNode(value: 'EventConnection'),
      isNonNull: false,
    ),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'pageInfo'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'hasNextPage'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'endCursor'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'nodes'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'sender'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'address'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'transactionModule'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'name'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'package'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'address'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'contents'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'type'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'repr'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                      ],
                    ),
                  ),
                  FieldNode(
                    name: NameNode(value: 'json'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'bcs'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ],
  ),
);
const documentNodeFragmentCoreEventPage = DocumentNode(
  definitions: [fragmentDefinitionCoreEventPage],
);

class Fragment$CoreEventPage$pageInfo {
  Fragment$CoreEventPage$pageInfo({required this.hasNextPage, this.endCursor});

  factory Fragment$CoreEventPage$pageInfo.fromJson(Map<String, dynamic> json) {
    final l$hasNextPage = json['hasNextPage'];
    final l$endCursor = json['endCursor'];
    return Fragment$CoreEventPage$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$endCursor = endCursor;
    return Object.hashAll([l$hasNextPage, l$endCursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreEventPage$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreEventPage$nodes {
  Fragment$CoreEventPage$nodes({
    this.sender,
    this.transactionModule,
    this.contents,
  });

  factory Fragment$CoreEventPage$nodes.fromJson(Map<String, dynamic> json) {
    final l$sender = json['sender'];
    final l$transactionModule = json['transactionModule'];
    final l$contents = json['contents'];
    return Fragment$CoreEventPage$nodes(
      sender: l$sender == null
          ? null
          : Fragment$CoreEventPage$nodes$sender.fromJson(
              (l$sender as Map<String, dynamic>),
            ),
      transactionModule: l$transactionModule == null
          ? null
          : Fragment$CoreEventPage$nodes$transactionModule.fromJson(
              (l$transactionModule as Map<String, dynamic>),
            ),
      contents: l$contents == null
          ? null
          : Fragment$CoreEventPage$nodes$contents.fromJson(
              (l$contents as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$CoreEventPage$nodes$sender? sender;

  final Fragment$CoreEventPage$nodes$transactionModule? transactionModule;

  final Fragment$CoreEventPage$nodes$contents? contents;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sender = sender;
    _resultData['sender'] = l$sender?.toJson();
    final l$transactionModule = transactionModule;
    _resultData['transactionModule'] = l$transactionModule?.toJson();
    final l$contents = contents;
    _resultData['contents'] = l$contents?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sender = sender;
    final l$transactionModule = transactionModule;
    final l$contents = contents;
    return Object.hashAll([l$sender, l$transactionModule, l$contents]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreEventPage$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sender = sender;
    final lOther$sender = other.sender;
    if (l$sender != lOther$sender) {
      return false;
    }
    final l$transactionModule = transactionModule;
    final lOther$transactionModule = other.transactionModule;
    if (l$transactionModule != lOther$transactionModule) {
      return false;
    }
    final l$contents = contents;
    final lOther$contents = other.contents;
    if (l$contents != lOther$contents) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreEventPage$nodes$sender {
  Fragment$CoreEventPage$nodes$sender({required this.address});

  factory Fragment$CoreEventPage$nodes$sender.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$CoreEventPage$nodes$sender(address: (l$address as String));
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreEventPage$nodes$sender ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreEventPage$nodes$transactionModule {
  Fragment$CoreEventPage$nodes$transactionModule({
    required this.name,
    this.package,
  });

  factory Fragment$CoreEventPage$nodes$transactionModule.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$package = json['package'];
    return Fragment$CoreEventPage$nodes$transactionModule(
      name: (l$name as String),
      package: l$package == null
          ? null
          : Fragment$CoreEventPage$nodes$transactionModule$package.fromJson(
              (l$package as Map<String, dynamic>),
            ),
    );
  }

  final String name;

  final Fragment$CoreEventPage$nodes$transactionModule$package? package;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$package = package;
    _resultData['package'] = l$package?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$package = package;
    return Object.hashAll([l$name, l$package]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreEventPage$nodes$transactionModule ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$package = package;
    final lOther$package = other.package;
    if (l$package != lOther$package) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreEventPage$nodes$transactionModule$package {
  Fragment$CoreEventPage$nodes$transactionModule$package({
    required this.address,
  });

  factory Fragment$CoreEventPage$nodes$transactionModule$package.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$CoreEventPage$nodes$transactionModule$package(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreEventPage$nodes$transactionModule$package ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreEventPage$nodes$contents {
  Fragment$CoreEventPage$nodes$contents({this.type, this.json, this.bcs});

  factory Fragment$CoreEventPage$nodes$contents.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$type = json['type'];
    final l$json = json['json'];
    final l$bcs = json['bcs'];
    return Fragment$CoreEventPage$nodes$contents(
      type: l$type == null
          ? null
          : Fragment$CoreEventPage$nodes$contents$type.fromJson(
              (l$type as Map<String, dynamic>),
            ),
      json: (l$json as Map<String, dynamic>?),
      bcs: (l$bcs as String?),
    );
  }

  final Fragment$CoreEventPage$nodes$contents$type? type;

  final Map<String, dynamic>? json;

  final String? bcs;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$type = type;
    _resultData['type'] = l$type?.toJson();
    final l$json = json;
    _resultData['json'] = l$json;
    final l$bcs = bcs;
    _resultData['bcs'] = l$bcs;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$type = type;
    final l$json = json;
    final l$bcs = bcs;
    return Object.hashAll([l$type, l$json, l$bcs]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreEventPage$nodes$contents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$json = json;
    final lOther$json = other.json;
    if (l$json != lOther$json) {
      return false;
    }
    final l$bcs = bcs;
    final lOther$bcs = other.bcs;
    if (l$bcs != lOther$bcs) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreEventPage$nodes$contents$type {
  Fragment$CoreEventPage$nodes$contents$type({required this.repr});

  factory Fragment$CoreEventPage$nodes$contents$type.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$repr = json['repr'];
    return Fragment$CoreEventPage$nodes$contents$type(repr: (l$repr as String));
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreEventPage$nodes$contents$type ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreOwnerFields {
  Fragment$CoreOwnerFields({required this.$__typename});

  factory Fragment$CoreOwnerFields.fromJson(Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "AddressOwner":
        return Fragment$CoreOwnerFields$$AddressOwner.fromJson(json);

      case "ObjectOwner":
        return Fragment$CoreOwnerFields$$ObjectOwner.fromJson(json);

      case "Shared":
        return Fragment$CoreOwnerFields$$Shared.fromJson(json);

      case "ConsensusAddressOwner":
        return Fragment$CoreOwnerFields$$ConsensusAddressOwner.fromJson(json);

      case "Immutable":
        return Fragment$CoreOwnerFields$$Immutable.fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Fragment$CoreOwnerFields($__typename: (l$$__typename as String));
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreOwnerFields ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$CoreOwnerFields
    on Fragment$CoreOwnerFields {
  _T when<_T>({
    required _T Function(Fragment$CoreOwnerFields$$AddressOwner) addressOwner,
    required _T Function(Fragment$CoreOwnerFields$$ObjectOwner) objectOwner,
    required _T Function(Fragment$CoreOwnerFields$$Shared) shared,
    required _T Function(Fragment$CoreOwnerFields$$ConsensusAddressOwner)
    consensusAddressOwner,
    required _T Function(Fragment$CoreOwnerFields$$Immutable) immutable,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "AddressOwner":
        return addressOwner(this as Fragment$CoreOwnerFields$$AddressOwner);

      case "ObjectOwner":
        return objectOwner(this as Fragment$CoreOwnerFields$$ObjectOwner);

      case "Shared":
        return shared(this as Fragment$CoreOwnerFields$$Shared);

      case "ConsensusAddressOwner":
        return consensusAddressOwner(
          this as Fragment$CoreOwnerFields$$ConsensusAddressOwner,
        );

      case "Immutable":
        return immutable(this as Fragment$CoreOwnerFields$$Immutable);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(Fragment$CoreOwnerFields$$AddressOwner)? addressOwner,
    _T Function(Fragment$CoreOwnerFields$$ObjectOwner)? objectOwner,
    _T Function(Fragment$CoreOwnerFields$$Shared)? shared,
    _T Function(Fragment$CoreOwnerFields$$ConsensusAddressOwner)?
    consensusAddressOwner,
    _T Function(Fragment$CoreOwnerFields$$Immutable)? immutable,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "AddressOwner":
        if (addressOwner != null) {
          return addressOwner(this as Fragment$CoreOwnerFields$$AddressOwner);
        } else {
          return orElse();
        }

      case "ObjectOwner":
        if (objectOwner != null) {
          return objectOwner(this as Fragment$CoreOwnerFields$$ObjectOwner);
        } else {
          return orElse();
        }

      case "Shared":
        if (shared != null) {
          return shared(this as Fragment$CoreOwnerFields$$Shared);
        } else {
          return orElse();
        }

      case "ConsensusAddressOwner":
        if (consensusAddressOwner != null) {
          return consensusAddressOwner(
            this as Fragment$CoreOwnerFields$$ConsensusAddressOwner,
          );
        } else {
          return orElse();
        }

      case "Immutable":
        if (immutable != null) {
          return immutable(this as Fragment$CoreOwnerFields$$Immutable);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

const fragmentDefinitionCoreOwnerFields = FragmentDefinitionNode(
  name: NameNode(value: 'CoreOwnerFields'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'Owner'), isNonNull: false),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      InlineFragmentNode(
        typeCondition: TypeConditionNode(
          on: NamedTypeNode(
            name: NameNode(value: 'AddressOwner'),
            isNonNull: false,
          ),
        ),
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'address'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'address'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      InlineFragmentNode(
        typeCondition: TypeConditionNode(
          on: NamedTypeNode(
            name: NameNode(value: 'ObjectOwner'),
            isNonNull: false,
          ),
        ),
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'address'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'address'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      InlineFragmentNode(
        typeCondition: TypeConditionNode(
          on: NamedTypeNode(name: NameNode(value: 'Shared'), isNonNull: false),
        ),
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'initialSharedVersion'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      InlineFragmentNode(
        typeCondition: TypeConditionNode(
          on: NamedTypeNode(
            name: NameNode(value: 'ConsensusAddressOwner'),
            isNonNull: false,
          ),
        ),
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'address'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'address'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'startVersion'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
    ],
  ),
);
const documentNodeFragmentCoreOwnerFields = DocumentNode(
  definitions: [fragmentDefinitionCoreOwnerFields],
);

class Fragment$CoreOwnerFields$$AddressOwner
    implements Fragment$CoreOwnerFields {
  Fragment$CoreOwnerFields$$AddressOwner({
    this.address,
    this.$__typename = 'AddressOwner',
  });

  factory Fragment$CoreOwnerFields$$AddressOwner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$$__typename = json['__typename'];
    return Fragment$CoreOwnerFields$$AddressOwner(
      address: l$address == null
          ? null
          : Fragment$CoreOwnerFields$$AddressOwner$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$CoreOwnerFields$$AddressOwner$address? address;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$$__typename = $__typename;
    return Object.hashAll([l$address, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreOwnerFields$$AddressOwner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreOwnerFields$$AddressOwner$address {
  Fragment$CoreOwnerFields$$AddressOwner$address({required this.address});

  factory Fragment$CoreOwnerFields$$AddressOwner$address.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$CoreOwnerFields$$AddressOwner$address(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreOwnerFields$$AddressOwner$address ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreOwnerFields$$ObjectOwner
    implements Fragment$CoreOwnerFields {
  Fragment$CoreOwnerFields$$ObjectOwner({
    this.address,
    this.$__typename = 'ObjectOwner',
  });

  factory Fragment$CoreOwnerFields$$ObjectOwner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$$__typename = json['__typename'];
    return Fragment$CoreOwnerFields$$ObjectOwner(
      address: l$address == null
          ? null
          : Fragment$CoreOwnerFields$$ObjectOwner$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$CoreOwnerFields$$ObjectOwner$address? address;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$$__typename = $__typename;
    return Object.hashAll([l$address, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreOwnerFields$$ObjectOwner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreOwnerFields$$ObjectOwner$address {
  Fragment$CoreOwnerFields$$ObjectOwner$address({required this.address});

  factory Fragment$CoreOwnerFields$$ObjectOwner$address.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$CoreOwnerFields$$ObjectOwner$address(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreOwnerFields$$ObjectOwner$address ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreOwnerFields$$Shared implements Fragment$CoreOwnerFields {
  Fragment$CoreOwnerFields$$Shared({
    this.initialSharedVersion,
    this.$__typename = 'Shared',
  });

  factory Fragment$CoreOwnerFields$$Shared.fromJson(Map<String, dynamic> json) {
    final l$initialSharedVersion = json['initialSharedVersion'];
    final l$$__typename = json['__typename'];
    return Fragment$CoreOwnerFields$$Shared(
      initialSharedVersion: (l$initialSharedVersion as int?),
      $__typename: (l$$__typename as String),
    );
  }

  final int? initialSharedVersion;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$initialSharedVersion = initialSharedVersion;
    _resultData['initialSharedVersion'] = l$initialSharedVersion;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$initialSharedVersion = initialSharedVersion;
    final l$$__typename = $__typename;
    return Object.hashAll([l$initialSharedVersion, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreOwnerFields$$Shared ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$initialSharedVersion = initialSharedVersion;
    final lOther$initialSharedVersion = other.initialSharedVersion;
    if (l$initialSharedVersion != lOther$initialSharedVersion) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreOwnerFields$$ConsensusAddressOwner
    implements Fragment$CoreOwnerFields {
  Fragment$CoreOwnerFields$$ConsensusAddressOwner({
    this.address,
    this.startVersion,
    this.$__typename = 'ConsensusAddressOwner',
  });

  factory Fragment$CoreOwnerFields$$ConsensusAddressOwner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$startVersion = json['startVersion'];
    final l$$__typename = json['__typename'];
    return Fragment$CoreOwnerFields$$ConsensusAddressOwner(
      address: l$address == null
          ? null
          : Fragment$CoreOwnerFields$$ConsensusAddressOwner$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
      startVersion: (l$startVersion as int?),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$CoreOwnerFields$$ConsensusAddressOwner$address? address;

  final int? startVersion;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    final l$startVersion = startVersion;
    _resultData['startVersion'] = l$startVersion;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$startVersion = startVersion;
    final l$$__typename = $__typename;
    return Object.hashAll([l$address, l$startVersion, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreOwnerFields$$ConsensusAddressOwner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$startVersion = startVersion;
    final lOther$startVersion = other.startVersion;
    if (l$startVersion != lOther$startVersion) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreOwnerFields$$ConsensusAddressOwner$address {
  Fragment$CoreOwnerFields$$ConsensusAddressOwner$address({
    required this.address,
  });

  factory Fragment$CoreOwnerFields$$ConsensusAddressOwner$address.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$CoreOwnerFields$$ConsensusAddressOwner$address(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreOwnerFields$$ConsensusAddressOwner$address ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreOwnerFields$$Immutable implements Fragment$CoreOwnerFields {
  Fragment$CoreOwnerFields$$Immutable({this.$__typename = 'Immutable'});

  factory Fragment$CoreOwnerFields$$Immutable.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$CoreOwnerFields$$Immutable(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreOwnerFields$$Immutable ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreObjectContents {
  Fragment$CoreObjectContents({this.type, this.json, this.bcs, this.display});

  factory Fragment$CoreObjectContents.fromJson(Map<String, dynamic> json) {
    final l$type = json['type'];
    final l$json = json['json'];
    final l$bcs = json['bcs'];
    final l$display = json['display'];
    return Fragment$CoreObjectContents(
      type: l$type == null
          ? null
          : Fragment$CoreObjectContents$type.fromJson(
              (l$type as Map<String, dynamic>),
            ),
      json: (l$json as Map<String, dynamic>?),
      bcs: (l$bcs as String?),
      display: l$display == null
          ? null
          : Fragment$CoreObjectContents$display.fromJson(
              (l$display as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$CoreObjectContents$type? type;

  final Map<String, dynamic>? json;

  final String? bcs;

  final Fragment$CoreObjectContents$display? display;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$type = type;
    _resultData['type'] = l$type?.toJson();
    final l$json = json;
    _resultData['json'] = l$json;
    final l$bcs = bcs;
    _resultData['bcs'] = l$bcs;
    final l$display = display;
    _resultData['display'] = l$display?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$type = type;
    final l$json = json;
    final l$bcs = bcs;
    final l$display = display;
    return Object.hashAll([l$type, l$json, l$bcs, l$display]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreObjectContents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$json = json;
    final lOther$json = other.json;
    if (l$json != lOther$json) {
      return false;
    }
    final l$bcs = bcs;
    final lOther$bcs = other.bcs;
    if (l$bcs != lOther$bcs) {
      return false;
    }
    final l$display = display;
    final lOther$display = other.display;
    if (l$display != lOther$display) {
      return false;
    }
    return true;
  }
}

const fragmentDefinitionCoreObjectContents = FragmentDefinitionNode(
  name: NameNode(value: 'CoreObjectContents'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'MoveValue'), isNonNull: false),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'type'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'repr'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'json'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'bcs'),
        alias: null,
        arguments: [],
        directives: [
          DirectiveNode(
            name: NameNode(value: 'include'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'if'),
                value: VariableNode(name: NameNode(value: 'includeContent')),
              ),
            ],
          ),
        ],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'display'),
        alias: null,
        arguments: [],
        directives: [
          DirectiveNode(
            name: NameNode(value: 'include'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'if'),
                value: VariableNode(name: NameNode(value: 'includeDisplay')),
              ),
            ],
          ),
        ],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'output'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
    ],
  ),
);
const documentNodeFragmentCoreObjectContents = DocumentNode(
  definitions: [fragmentDefinitionCoreObjectContents],
);

class Fragment$CoreObjectContents$type {
  Fragment$CoreObjectContents$type({required this.repr});

  factory Fragment$CoreObjectContents$type.fromJson(Map<String, dynamic> json) {
    final l$repr = json['repr'];
    return Fragment$CoreObjectContents$type(repr: (l$repr as String));
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreObjectContents$type ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreObjectContents$display {
  Fragment$CoreObjectContents$display({this.output});

  factory Fragment$CoreObjectContents$display.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$output = json['output'];
    return Fragment$CoreObjectContents$display(
      output: (l$output as Map<String, dynamic>?),
    );
  }

  final Map<String, dynamic>? output;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$output = output;
    _resultData['output'] = l$output;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$output = output;
    return Object.hashAll([l$output]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreObjectContents$display ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$output = output;
    final lOther$output = other.output;
    if (l$output != lOther$output) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreBalanceFields {
  Fragment$CoreBalanceFields({
    this.coinType,
    this.totalBalance,
    this.coinBalance,
    this.addressBalance,
  });

  factory Fragment$CoreBalanceFields.fromJson(Map<String, dynamic> json) {
    final l$coinType = json['coinType'];
    final l$totalBalance = json['totalBalance'];
    final l$coinBalance = json['coinBalance'];
    final l$addressBalance = json['addressBalance'];
    return Fragment$CoreBalanceFields(
      coinType: l$coinType == null
          ? null
          : Fragment$CoreBalanceFields$coinType.fromJson(
              (l$coinType as Map<String, dynamic>),
            ),
      totalBalance: (l$totalBalance as String?),
      coinBalance: (l$coinBalance as String?),
      addressBalance: (l$addressBalance as String?),
    );
  }

  final Fragment$CoreBalanceFields$coinType? coinType;

  final String? totalBalance;

  final String? coinBalance;

  final String? addressBalance;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$coinType = coinType;
    _resultData['coinType'] = l$coinType?.toJson();
    final l$totalBalance = totalBalance;
    _resultData['totalBalance'] = l$totalBalance;
    final l$coinBalance = coinBalance;
    _resultData['coinBalance'] = l$coinBalance;
    final l$addressBalance = addressBalance;
    _resultData['addressBalance'] = l$addressBalance;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$coinType = coinType;
    final l$totalBalance = totalBalance;
    final l$coinBalance = coinBalance;
    final l$addressBalance = addressBalance;
    return Object.hashAll([
      l$coinType,
      l$totalBalance,
      l$coinBalance,
      l$addressBalance,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreBalanceFields ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$coinType = coinType;
    final lOther$coinType = other.coinType;
    if (l$coinType != lOther$coinType) {
      return false;
    }
    final l$totalBalance = totalBalance;
    final lOther$totalBalance = other.totalBalance;
    if (l$totalBalance != lOther$totalBalance) {
      return false;
    }
    final l$coinBalance = coinBalance;
    final lOther$coinBalance = other.coinBalance;
    if (l$coinBalance != lOther$coinBalance) {
      return false;
    }
    final l$addressBalance = addressBalance;
    final lOther$addressBalance = other.addressBalance;
    if (l$addressBalance != lOther$addressBalance) {
      return false;
    }
    return true;
  }
}

const fragmentDefinitionCoreBalanceFields = FragmentDefinitionNode(
  name: NameNode(value: 'CoreBalanceFields'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'Balance'), isNonNull: false),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'coinType'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'repr'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'totalBalance'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'coinBalance'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'addressBalance'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ],
  ),
);
const documentNodeFragmentCoreBalanceFields = DocumentNode(
  definitions: [fragmentDefinitionCoreBalanceFields],
);

class Fragment$CoreBalanceFields$coinType {
  Fragment$CoreBalanceFields$coinType({required this.repr});

  factory Fragment$CoreBalanceFields$coinType.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$repr = json['repr'];
    return Fragment$CoreBalanceFields$coinType(repr: (l$repr as String));
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreBalanceFields$coinType ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields {
  Fragment$TransactionHistoryFields({
    required this.digest,
    this.sender,
    this.kind,
    this.effects,
  });

  factory Fragment$TransactionHistoryFields.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$digest = json['digest'];
    final l$sender = json['sender'];
    final l$kind = json['kind'];
    final l$effects = json['effects'];
    return Fragment$TransactionHistoryFields(
      digest: (l$digest as String),
      sender: l$sender == null
          ? null
          : Fragment$TransactionHistoryFields$sender.fromJson(
              (l$sender as Map<String, dynamic>),
            ),
      kind: l$kind == null
          ? null
          : Fragment$TransactionHistoryFields$kind.fromJson(
              (l$kind as Map<String, dynamic>),
            ),
      effects: l$effects == null
          ? null
          : Fragment$TransactionHistoryFields$effects.fromJson(
              (l$effects as Map<String, dynamic>),
            ),
    );
  }

  final String digest;

  final Fragment$TransactionHistoryFields$sender? sender;

  final Fragment$TransactionHistoryFields$kind? kind;

  final Fragment$TransactionHistoryFields$effects? effects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$digest = digest;
    _resultData['digest'] = l$digest;
    final l$sender = sender;
    _resultData['sender'] = l$sender?.toJson();
    final l$kind = kind;
    _resultData['kind'] = l$kind?.toJson();
    final l$effects = effects;
    _resultData['effects'] = l$effects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$digest = digest;
    final l$sender = sender;
    final l$kind = kind;
    final l$effects = effects;
    return Object.hashAll([l$digest, l$sender, l$kind, l$effects]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$TransactionHistoryFields ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    final l$sender = sender;
    final lOther$sender = other.sender;
    if (l$sender != lOther$sender) {
      return false;
    }
    final l$kind = kind;
    final lOther$kind = other.kind;
    if (l$kind != lOther$kind) {
      return false;
    }
    final l$effects = effects;
    final lOther$effects = other.effects;
    if (l$effects != lOther$effects) {
      return false;
    }
    return true;
  }
}

const fragmentDefinitionTransactionHistoryFields = FragmentDefinitionNode(
  name: NameNode(value: 'TransactionHistoryFields'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'Transaction'), isNonNull: false),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'digest'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'sender'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'address'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'kind'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: '__typename'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            InlineFragmentNode(
              typeCondition: TypeConditionNode(
                on: NamedTypeNode(
                  name: NameNode(value: 'ProgrammableTransaction'),
                  isNonNull: false,
                ),
              ),
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'commands'),
                    alias: null,
                    arguments: [
                      ArgumentNode(
                        name: NameNode(value: 'first'),
                        value: IntValueNode(value: '50'),
                      ),
                    ],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'pageInfo'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: SelectionSetNode(
                            selections: [
                              FieldNode(
                                name: NameNode(value: 'hasNextPage'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: null,
                              ),
                            ],
                          ),
                        ),
                        FieldNode(
                          name: NameNode(value: 'nodes'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: SelectionSetNode(
                            selections: [
                              FieldNode(
                                name: NameNode(value: '__typename'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: null,
                              ),
                              InlineFragmentNode(
                                typeCondition: TypeConditionNode(
                                  on: NamedTypeNode(
                                    name: NameNode(value: 'MoveCallCommand'),
                                    isNonNull: false,
                                  ),
                                ),
                                directives: [],
                                selectionSet: SelectionSetNode(
                                  selections: [
                                    FieldNode(
                                      name: NameNode(value: 'function'),
                                      alias: null,
                                      arguments: [],
                                      directives: [],
                                      selectionSet: SelectionSetNode(
                                        selections: [
                                          FieldNode(
                                            name: NameNode(value: 'name'),
                                            alias: null,
                                            arguments: [],
                                            directives: [],
                                            selectionSet: null,
                                          ),
                                          FieldNode(
                                            name: NameNode(
                                              value: 'fullyQualifiedName',
                                            ),
                                            alias: null,
                                            arguments: [],
                                            directives: [],
                                            selectionSet: null,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'effects'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'timestamp'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'status'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'gasEffects'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'gasSummary'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'computationCost'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                        FieldNode(
                          name: NameNode(value: 'storageCost'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                        FieldNode(
                          name: NameNode(value: 'storageRebate'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'balanceChanges'),
              alias: null,
              arguments: [
                ArgumentNode(
                  name: NameNode(value: 'first'),
                  value: IntValueNode(value: '50'),
                ),
              ],
              directives: [
                DirectiveNode(
                  name: NameNode(value: 'include'),
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'if'),
                      value: VariableNode(
                        name: NameNode(value: 'showBalanceChanges'),
                      ),
                    ),
                  ],
                ),
              ],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'pageInfo'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'hasNextPage'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                      ],
                    ),
                  ),
                  FieldNode(
                    name: NameNode(value: 'nodes'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'amount'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                        FieldNode(
                          name: NameNode(value: 'coinType'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: SelectionSetNode(
                            selections: [
                              FieldNode(
                                name: NameNode(value: 'repr'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: null,
                              ),
                            ],
                          ),
                        ),
                        FieldNode(
                          name: NameNode(value: 'owner'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: SelectionSetNode(
                            selections: [
                              FieldNode(
                                name: NameNode(value: 'address'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: null,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'objectChanges'),
              alias: null,
              arguments: [
                ArgumentNode(
                  name: NameNode(value: 'first'),
                  value: IntValueNode(value: '50'),
                ),
              ],
              directives: [
                DirectiveNode(
                  name: NameNode(value: 'include'),
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'if'),
                      value: VariableNode(
                        name: NameNode(value: 'showObjectChanges'),
                      ),
                    ),
                  ],
                ),
              ],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'pageInfo'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'hasNextPage'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                      ],
                    ),
                  ),
                  FieldNode(
                    name: NameNode(value: 'nodes'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'address'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                        FieldNode(
                          name: NameNode(value: 'idCreated'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                        FieldNode(
                          name: NameNode(value: 'idDeleted'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                        FieldNode(
                          name: NameNode(value: 'inputState'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: SelectionSetNode(
                            selections: [
                              FieldNode(
                                name: NameNode(value: 'owner'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: SelectionSetNode(
                                  selections: [
                                    FieldNode(
                                      name: NameNode(value: '__typename'),
                                      alias: null,
                                      arguments: [],
                                      directives: [],
                                      selectionSet: null,
                                    ),
                                    InlineFragmentNode(
                                      typeCondition: TypeConditionNode(
                                        on: NamedTypeNode(
                                          name: NameNode(value: 'AddressOwner'),
                                          isNonNull: false,
                                        ),
                                      ),
                                      directives: [],
                                      selectionSet: SelectionSetNode(
                                        selections: [
                                          FieldNode(
                                            name: NameNode(value: 'address'),
                                            alias: null,
                                            arguments: [],
                                            directives: [],
                                            selectionSet: SelectionSetNode(
                                              selections: [
                                                FieldNode(
                                                  name: NameNode(
                                                    value: 'address',
                                                  ),
                                                  alias: null,
                                                  arguments: [],
                                                  directives: [],
                                                  selectionSet: null,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        FieldNode(
                          name: NameNode(value: 'outputState'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: SelectionSetNode(
                            selections: [
                              FieldNode(
                                name: NameNode(value: 'owner'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: SelectionSetNode(
                                  selections: [
                                    FieldNode(
                                      name: NameNode(value: '__typename'),
                                      alias: null,
                                      arguments: [],
                                      directives: [],
                                      selectionSet: null,
                                    ),
                                    InlineFragmentNode(
                                      typeCondition: TypeConditionNode(
                                        on: NamedTypeNode(
                                          name: NameNode(value: 'AddressOwner'),
                                          isNonNull: false,
                                        ),
                                      ),
                                      directives: [],
                                      selectionSet: SelectionSetNode(
                                        selections: [
                                          FieldNode(
                                            name: NameNode(value: 'address'),
                                            alias: null,
                                            arguments: [],
                                            directives: [],
                                            selectionSet: SelectionSetNode(
                                              selections: [
                                                FieldNode(
                                                  name: NameNode(
                                                    value: 'address',
                                                  ),
                                                  alias: null,
                                                  arguments: [],
                                                  directives: [],
                                                  selectionSet: null,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              FieldNode(
                                name: NameNode(value: 'asMoveObject'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: SelectionSetNode(
                                  selections: [
                                    FieldNode(
                                      name: NameNode(value: 'contents'),
                                      alias: null,
                                      arguments: [],
                                      directives: [],
                                      selectionSet: SelectionSetNode(
                                        selections: [
                                          FieldNode(
                                            name: NameNode(value: 'type'),
                                            alias: null,
                                            arguments: [],
                                            directives: [],
                                            selectionSet: SelectionSetNode(
                                              selections: [
                                                FieldNode(
                                                  name: NameNode(value: 'repr'),
                                                  alias: null,
                                                  arguments: [],
                                                  directives: [],
                                                  selectionSet: null,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'events'),
              alias: null,
              arguments: [
                ArgumentNode(
                  name: NameNode(value: 'first'),
                  value: IntValueNode(value: '50'),
                ),
              ],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'nodes'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'contents'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: SelectionSetNode(
                            selections: [
                              FieldNode(
                                name: NameNode(value: 'type'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: SelectionSetNode(
                                  selections: [
                                    FieldNode(
                                      name: NameNode(value: 'repr'),
                                      alias: null,
                                      arguments: [],
                                      directives: [],
                                      selectionSet: null,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ],
  ),
);
const documentNodeFragmentTransactionHistoryFields = DocumentNode(
  definitions: [fragmentDefinitionTransactionHistoryFields],
);

class Fragment$TransactionHistoryFields$sender {
  Fragment$TransactionHistoryFields$sender({required this.address});

  factory Fragment$TransactionHistoryFields$sender.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$TransactionHistoryFields$sender(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$TransactionHistoryFields$sender ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind {
  Fragment$TransactionHistoryFields$kind({required this.$__typename});

  factory Fragment$TransactionHistoryFields$kind.fromJson(
    Map<String, dynamic> json,
  ) {
    switch (json["__typename"] as String) {
      case "ProgrammableTransaction":
        return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction.fromJson(
          json,
        );

      case "GenesisTransaction":
        return Fragment$TransactionHistoryFields$kind$$GenesisTransaction.fromJson(
          json,
        );

      case "ConsensusCommitPrologueTransaction":
        return Fragment$TransactionHistoryFields$kind$$ConsensusCommitPrologueTransaction.fromJson(
          json,
        );

      case "ChangeEpochTransaction":
        return Fragment$TransactionHistoryFields$kind$$ChangeEpochTransaction.fromJson(
          json,
        );

      case "RandomnessStateUpdateTransaction":
        return Fragment$TransactionHistoryFields$kind$$RandomnessStateUpdateTransaction.fromJson(
          json,
        );

      case "AuthenticatorStateUpdateTransaction":
        return Fragment$TransactionHistoryFields$kind$$AuthenticatorStateUpdateTransaction.fromJson(
          json,
        );

      case "EndOfEpochTransaction":
        return Fragment$TransactionHistoryFields$kind$$EndOfEpochTransaction.fromJson(
          json,
        );

      case "ProgrammableSystemTransaction":
        return Fragment$TransactionHistoryFields$kind$$ProgrammableSystemTransaction.fromJson(
          json,
        );

      default:
        final l$$__typename = json['__typename'];
        return Fragment$TransactionHistoryFields$kind(
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$TransactionHistoryFields$kind ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$TransactionHistoryFields$kind
    on Fragment$TransactionHistoryFields$kind {
  _T when<_T>({
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction,
    )
    programmableTransaction,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$GenesisTransaction,
    )
    genesisTransaction,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ConsensusCommitPrologueTransaction,
    )
    consensusCommitPrologueTransaction,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ChangeEpochTransaction,
    )
    changeEpochTransaction,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$RandomnessStateUpdateTransaction,
    )
    randomnessStateUpdateTransaction,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$AuthenticatorStateUpdateTransaction,
    )
    authenticatorStateUpdateTransaction,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$EndOfEpochTransaction,
    )
    endOfEpochTransaction,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableSystemTransaction,
    )
    programmableSystemTransaction,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProgrammableTransaction":
        return programmableTransaction(
          this
              as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction,
        );

      case "GenesisTransaction":
        return genesisTransaction(
          this as Fragment$TransactionHistoryFields$kind$$GenesisTransaction,
        );

      case "ConsensusCommitPrologueTransaction":
        return consensusCommitPrologueTransaction(
          this
              as Fragment$TransactionHistoryFields$kind$$ConsensusCommitPrologueTransaction,
        );

      case "ChangeEpochTransaction":
        return changeEpochTransaction(
          this
              as Fragment$TransactionHistoryFields$kind$$ChangeEpochTransaction,
        );

      case "RandomnessStateUpdateTransaction":
        return randomnessStateUpdateTransaction(
          this
              as Fragment$TransactionHistoryFields$kind$$RandomnessStateUpdateTransaction,
        );

      case "AuthenticatorStateUpdateTransaction":
        return authenticatorStateUpdateTransaction(
          this
              as Fragment$TransactionHistoryFields$kind$$AuthenticatorStateUpdateTransaction,
        );

      case "EndOfEpochTransaction":
        return endOfEpochTransaction(
          this as Fragment$TransactionHistoryFields$kind$$EndOfEpochTransaction,
        );

      case "ProgrammableSystemTransaction":
        return programmableSystemTransaction(
          this
              as Fragment$TransactionHistoryFields$kind$$ProgrammableSystemTransaction,
        );

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction,
    )?
    programmableTransaction,
    _T Function(Fragment$TransactionHistoryFields$kind$$GenesisTransaction)?
    genesisTransaction,
    _T Function(
      Fragment$TransactionHistoryFields$kind$$ConsensusCommitPrologueTransaction,
    )?
    consensusCommitPrologueTransaction,
    _T Function(Fragment$TransactionHistoryFields$kind$$ChangeEpochTransaction)?
    changeEpochTransaction,
    _T Function(
      Fragment$TransactionHistoryFields$kind$$RandomnessStateUpdateTransaction,
    )?
    randomnessStateUpdateTransaction,
    _T Function(
      Fragment$TransactionHistoryFields$kind$$AuthenticatorStateUpdateTransaction,
    )?
    authenticatorStateUpdateTransaction,
    _T Function(Fragment$TransactionHistoryFields$kind$$EndOfEpochTransaction)?
    endOfEpochTransaction,
    _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableSystemTransaction,
    )?
    programmableSystemTransaction,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProgrammableTransaction":
        if (programmableTransaction != null) {
          return programmableTransaction(
            this
                as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction,
          );
        } else {
          return orElse();
        }

      case "GenesisTransaction":
        if (genesisTransaction != null) {
          return genesisTransaction(
            this as Fragment$TransactionHistoryFields$kind$$GenesisTransaction,
          );
        } else {
          return orElse();
        }

      case "ConsensusCommitPrologueTransaction":
        if (consensusCommitPrologueTransaction != null) {
          return consensusCommitPrologueTransaction(
            this
                as Fragment$TransactionHistoryFields$kind$$ConsensusCommitPrologueTransaction,
          );
        } else {
          return orElse();
        }

      case "ChangeEpochTransaction":
        if (changeEpochTransaction != null) {
          return changeEpochTransaction(
            this
                as Fragment$TransactionHistoryFields$kind$$ChangeEpochTransaction,
          );
        } else {
          return orElse();
        }

      case "RandomnessStateUpdateTransaction":
        if (randomnessStateUpdateTransaction != null) {
          return randomnessStateUpdateTransaction(
            this
                as Fragment$TransactionHistoryFields$kind$$RandomnessStateUpdateTransaction,
          );
        } else {
          return orElse();
        }

      case "AuthenticatorStateUpdateTransaction":
        if (authenticatorStateUpdateTransaction != null) {
          return authenticatorStateUpdateTransaction(
            this
                as Fragment$TransactionHistoryFields$kind$$AuthenticatorStateUpdateTransaction,
          );
        } else {
          return orElse();
        }

      case "EndOfEpochTransaction":
        if (endOfEpochTransaction != null) {
          return endOfEpochTransaction(
            this
                as Fragment$TransactionHistoryFields$kind$$EndOfEpochTransaction,
          );
        } else {
          return orElse();
        }

      case "ProgrammableSystemTransaction":
        if (programmableSystemTransaction != null) {
          return programmableSystemTransaction(
            this
                as Fragment$TransactionHistoryFields$kind$$ProgrammableSystemTransaction,
          );
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction
    implements Fragment$TransactionHistoryFields$kind {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction({
    this.commands,
    this.$__typename = 'ProgrammableTransaction',
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$commands = json['commands'];
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction(
      commands: l$commands == null
          ? null
          : Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands.fromJson(
              (l$commands as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands?
  commands;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$commands = commands;
    _resultData['commands'] = l$commands?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$commands = commands;
    final l$$__typename = $__typename;
    return Object.hashAll([l$commands, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$commands = commands;
    final lOther$commands = other.commands;
    if (l$commands != lOther$commands) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands({
    required this.pageInfo,
    required this.nodes,
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands(
      pageInfo:
          Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$pageInfo.fromJson(
            (l$pageInfo as Map<String, dynamic>),
          ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) =>
                Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
    );
  }

  final Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$pageInfo
  pageInfo;

  final List<
    Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes
  >
  nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$pageInfo {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$pageInfo({
    required this.hasNextPage,
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
    );
  }

  final bool hasNextPage;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    return Object.hashAll([l$hasNextPage]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes({
    required this.$__typename,
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes.fromJson(
    Map<String, dynamic> json,
  ) {
    switch (json["__typename"] as String) {
      case "MoveCallCommand":
        return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand.fromJson(
          json,
        );

      case "MakeMoveVecCommand":
        return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MakeMoveVecCommand.fromJson(
          json,
        );

      case "MergeCoinsCommand":
        return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MergeCoinsCommand.fromJson(
          json,
        );

      case "PublishCommand":
        return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$PublishCommand.fromJson(
          json,
        );

      case "SplitCoinsCommand":
        return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$SplitCoinsCommand.fromJson(
          json,
        );

      case "TransferObjectsCommand":
        return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$TransferObjectsCommand.fromJson(
          json,
        );

      case "UpgradeCommand":
        return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$UpgradeCommand.fromJson(
          json,
        );

      case "OtherCommand":
        return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$OtherCommand.fromJson(
          json,
        );

      default:
        final l$$__typename = json['__typename'];
        return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes(
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes
    on Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes {
  _T when<_T>({
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand,
    )
    moveCallCommand,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MakeMoveVecCommand,
    )
    makeMoveVecCommand,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MergeCoinsCommand,
    )
    mergeCoinsCommand,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$PublishCommand,
    )
    publishCommand,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$SplitCoinsCommand,
    )
    splitCoinsCommand,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$TransferObjectsCommand,
    )
    transferObjectsCommand,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$UpgradeCommand,
    )
    upgradeCommand,
    required _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$OtherCommand,
    )
    otherCommand,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MoveCallCommand":
        return moveCallCommand(
          this
              as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand,
        );

      case "MakeMoveVecCommand":
        return makeMoveVecCommand(
          this
              as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MakeMoveVecCommand,
        );

      case "MergeCoinsCommand":
        return mergeCoinsCommand(
          this
              as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MergeCoinsCommand,
        );

      case "PublishCommand":
        return publishCommand(
          this
              as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$PublishCommand,
        );

      case "SplitCoinsCommand":
        return splitCoinsCommand(
          this
              as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$SplitCoinsCommand,
        );

      case "TransferObjectsCommand":
        return transferObjectsCommand(
          this
              as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$TransferObjectsCommand,
        );

      case "UpgradeCommand":
        return upgradeCommand(
          this
              as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$UpgradeCommand,
        );

      case "OtherCommand":
        return otherCommand(
          this
              as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$OtherCommand,
        );

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand,
    )?
    moveCallCommand,
    _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MakeMoveVecCommand,
    )?
    makeMoveVecCommand,
    _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MergeCoinsCommand,
    )?
    mergeCoinsCommand,
    _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$PublishCommand,
    )?
    publishCommand,
    _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$SplitCoinsCommand,
    )?
    splitCoinsCommand,
    _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$TransferObjectsCommand,
    )?
    transferObjectsCommand,
    _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$UpgradeCommand,
    )?
    upgradeCommand,
    _T Function(
      Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$OtherCommand,
    )?
    otherCommand,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MoveCallCommand":
        if (moveCallCommand != null) {
          return moveCallCommand(
            this
                as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand,
          );
        } else {
          return orElse();
        }

      case "MakeMoveVecCommand":
        if (makeMoveVecCommand != null) {
          return makeMoveVecCommand(
            this
                as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MakeMoveVecCommand,
          );
        } else {
          return orElse();
        }

      case "MergeCoinsCommand":
        if (mergeCoinsCommand != null) {
          return mergeCoinsCommand(
            this
                as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MergeCoinsCommand,
          );
        } else {
          return orElse();
        }

      case "PublishCommand":
        if (publishCommand != null) {
          return publishCommand(
            this
                as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$PublishCommand,
          );
        } else {
          return orElse();
        }

      case "SplitCoinsCommand":
        if (splitCoinsCommand != null) {
          return splitCoinsCommand(
            this
                as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$SplitCoinsCommand,
          );
        } else {
          return orElse();
        }

      case "TransferObjectsCommand":
        if (transferObjectsCommand != null) {
          return transferObjectsCommand(
            this
                as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$TransferObjectsCommand,
          );
        } else {
          return orElse();
        }

      case "UpgradeCommand":
        if (upgradeCommand != null) {
          return upgradeCommand(
            this
                as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$UpgradeCommand,
          );
        } else {
          return orElse();
        }

      case "OtherCommand":
        if (otherCommand != null) {
          return otherCommand(
            this
                as Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$OtherCommand,
          );
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand
    implements
        Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand({
    required this.function,
    this.$__typename = 'MoveCallCommand',
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$function = json['function'];
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand(
      function:
          Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand$function.fromJson(
            (l$function as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand$function
  function;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$function = function;
    _resultData['function'] = l$function.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$function = function;
    final l$$__typename = $__typename;
    return Object.hashAll([l$function, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$function = function;
    final lOther$function = other.function;
    if (l$function != lOther$function) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand$function {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand$function({
    required this.name,
    required this.fullyQualifiedName,
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand$function.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$fullyQualifiedName = json['fullyQualifiedName'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand$function(
      name: (l$name as String),
      fullyQualifiedName: (l$fullyQualifiedName as String),
    );
  }

  final String name;

  final String fullyQualifiedName;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$fullyQualifiedName = fullyQualifiedName;
    _resultData['fullyQualifiedName'] = l$fullyQualifiedName;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$fullyQualifiedName = fullyQualifiedName;
    return Object.hashAll([l$name, l$fullyQualifiedName]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MoveCallCommand$function ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$fullyQualifiedName = fullyQualifiedName;
    final lOther$fullyQualifiedName = other.fullyQualifiedName;
    if (l$fullyQualifiedName != lOther$fullyQualifiedName) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MakeMoveVecCommand
    implements
        Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MakeMoveVecCommand({
    this.$__typename = 'MakeMoveVecCommand',
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MakeMoveVecCommand.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MakeMoveVecCommand(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MakeMoveVecCommand ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MergeCoinsCommand
    implements
        Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MergeCoinsCommand({
    this.$__typename = 'MergeCoinsCommand',
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MergeCoinsCommand.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MergeCoinsCommand(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$MergeCoinsCommand ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$PublishCommand
    implements
        Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$PublishCommand({
    this.$__typename = 'PublishCommand',
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$PublishCommand.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$PublishCommand(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$PublishCommand ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$SplitCoinsCommand
    implements
        Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$SplitCoinsCommand({
    this.$__typename = 'SplitCoinsCommand',
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$SplitCoinsCommand.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$SplitCoinsCommand(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$SplitCoinsCommand ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$TransferObjectsCommand
    implements
        Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$TransferObjectsCommand({
    this.$__typename = 'TransferObjectsCommand',
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$TransferObjectsCommand.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$TransferObjectsCommand(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$TransferObjectsCommand ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$UpgradeCommand
    implements
        Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$UpgradeCommand({
    this.$__typename = 'UpgradeCommand',
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$UpgradeCommand.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$UpgradeCommand(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$UpgradeCommand ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$OtherCommand
    implements
        Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes {
  Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$OtherCommand({
    this.$__typename = 'OtherCommand',
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$OtherCommand.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$OtherCommand(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableTransaction$commands$nodes$$OtherCommand ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$GenesisTransaction
    implements Fragment$TransactionHistoryFields$kind {
  Fragment$TransactionHistoryFields$kind$$GenesisTransaction({
    this.$__typename = 'GenesisTransaction',
  });

  factory Fragment$TransactionHistoryFields$kind$$GenesisTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$GenesisTransaction(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$TransactionHistoryFields$kind$$GenesisTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ConsensusCommitPrologueTransaction
    implements Fragment$TransactionHistoryFields$kind {
  Fragment$TransactionHistoryFields$kind$$ConsensusCommitPrologueTransaction({
    this.$__typename = 'ConsensusCommitPrologueTransaction',
  });

  factory Fragment$TransactionHistoryFields$kind$$ConsensusCommitPrologueTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ConsensusCommitPrologueTransaction(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ConsensusCommitPrologueTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ChangeEpochTransaction
    implements Fragment$TransactionHistoryFields$kind {
  Fragment$TransactionHistoryFields$kind$$ChangeEpochTransaction({
    this.$__typename = 'ChangeEpochTransaction',
  });

  factory Fragment$TransactionHistoryFields$kind$$ChangeEpochTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ChangeEpochTransaction(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ChangeEpochTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$RandomnessStateUpdateTransaction
    implements Fragment$TransactionHistoryFields$kind {
  Fragment$TransactionHistoryFields$kind$$RandomnessStateUpdateTransaction({
    this.$__typename = 'RandomnessStateUpdateTransaction',
  });

  factory Fragment$TransactionHistoryFields$kind$$RandomnessStateUpdateTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$RandomnessStateUpdateTransaction(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$RandomnessStateUpdateTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$AuthenticatorStateUpdateTransaction
    implements Fragment$TransactionHistoryFields$kind {
  Fragment$TransactionHistoryFields$kind$$AuthenticatorStateUpdateTransaction({
    this.$__typename = 'AuthenticatorStateUpdateTransaction',
  });

  factory Fragment$TransactionHistoryFields$kind$$AuthenticatorStateUpdateTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$AuthenticatorStateUpdateTransaction(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$AuthenticatorStateUpdateTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$EndOfEpochTransaction
    implements Fragment$TransactionHistoryFields$kind {
  Fragment$TransactionHistoryFields$kind$$EndOfEpochTransaction({
    this.$__typename = 'EndOfEpochTransaction',
  });

  factory Fragment$TransactionHistoryFields$kind$$EndOfEpochTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$EndOfEpochTransaction(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$EndOfEpochTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$kind$$ProgrammableSystemTransaction
    implements Fragment$TransactionHistoryFields$kind {
  Fragment$TransactionHistoryFields$kind$$ProgrammableSystemTransaction({
    this.$__typename = 'ProgrammableSystemTransaction',
  });

  factory Fragment$TransactionHistoryFields$kind$$ProgrammableSystemTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$kind$$ProgrammableSystemTransaction(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$kind$$ProgrammableSystemTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects {
  Fragment$TransactionHistoryFields$effects({
    this.timestamp,
    this.status,
    this.gasEffects,
    this.balanceChanges,
    this.objectChanges,
    this.events,
  });

  factory Fragment$TransactionHistoryFields$effects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$timestamp = json['timestamp'];
    final l$status = json['status'];
    final l$gasEffects = json['gasEffects'];
    final l$balanceChanges = json['balanceChanges'];
    final l$objectChanges = json['objectChanges'];
    final l$events = json['events'];
    return Fragment$TransactionHistoryFields$effects(
      timestamp: (l$timestamp as String?),
      status: l$status == null
          ? null
          : fromJson$Enum$ExecutionStatus((l$status as String)),
      gasEffects: l$gasEffects == null
          ? null
          : Fragment$TransactionHistoryFields$effects$gasEffects.fromJson(
              (l$gasEffects as Map<String, dynamic>),
            ),
      balanceChanges: l$balanceChanges == null
          ? null
          : Fragment$TransactionHistoryFields$effects$balanceChanges.fromJson(
              (l$balanceChanges as Map<String, dynamic>),
            ),
      objectChanges: l$objectChanges == null
          ? null
          : Fragment$TransactionHistoryFields$effects$objectChanges.fromJson(
              (l$objectChanges as Map<String, dynamic>),
            ),
      events: l$events == null
          ? null
          : Fragment$TransactionHistoryFields$effects$events.fromJson(
              (l$events as Map<String, dynamic>),
            ),
    );
  }

  final String? timestamp;

  final Enum$ExecutionStatus? status;

  final Fragment$TransactionHistoryFields$effects$gasEffects? gasEffects;

  final Fragment$TransactionHistoryFields$effects$balanceChanges?
  balanceChanges;

  final Fragment$TransactionHistoryFields$effects$objectChanges? objectChanges;

  final Fragment$TransactionHistoryFields$effects$events? events;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$timestamp = timestamp;
    _resultData['timestamp'] = l$timestamp;
    final l$status = status;
    _resultData['status'] = l$status == null
        ? null
        : toJson$Enum$ExecutionStatus(l$status);
    final l$gasEffects = gasEffects;
    _resultData['gasEffects'] = l$gasEffects?.toJson();
    final l$balanceChanges = balanceChanges;
    _resultData['balanceChanges'] = l$balanceChanges?.toJson();
    final l$objectChanges = objectChanges;
    _resultData['objectChanges'] = l$objectChanges?.toJson();
    final l$events = events;
    _resultData['events'] = l$events?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$timestamp = timestamp;
    final l$status = status;
    final l$gasEffects = gasEffects;
    final l$balanceChanges = balanceChanges;
    final l$objectChanges = objectChanges;
    final l$events = events;
    return Object.hashAll([
      l$timestamp,
      l$status,
      l$gasEffects,
      l$balanceChanges,
      l$objectChanges,
      l$events,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$TransactionHistoryFields$effects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$timestamp = timestamp;
    final lOther$timestamp = other.timestamp;
    if (l$timestamp != lOther$timestamp) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$gasEffects = gasEffects;
    final lOther$gasEffects = other.gasEffects;
    if (l$gasEffects != lOther$gasEffects) {
      return false;
    }
    final l$balanceChanges = balanceChanges;
    final lOther$balanceChanges = other.balanceChanges;
    if (l$balanceChanges != lOther$balanceChanges) {
      return false;
    }
    final l$objectChanges = objectChanges;
    final lOther$objectChanges = other.objectChanges;
    if (l$objectChanges != lOther$objectChanges) {
      return false;
    }
    final l$events = events;
    final lOther$events = other.events;
    if (l$events != lOther$events) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$gasEffects {
  Fragment$TransactionHistoryFields$effects$gasEffects({this.gasSummary});

  factory Fragment$TransactionHistoryFields$effects$gasEffects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$gasSummary = json['gasSummary'];
    return Fragment$TransactionHistoryFields$effects$gasEffects(
      gasSummary: l$gasSummary == null
          ? null
          : Fragment$TransactionHistoryFields$effects$gasEffects$gasSummary.fromJson(
              (l$gasSummary as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$TransactionHistoryFields$effects$gasEffects$gasSummary?
  gasSummary;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$gasSummary = gasSummary;
    _resultData['gasSummary'] = l$gasSummary?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$gasSummary = gasSummary;
    return Object.hashAll([l$gasSummary]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$TransactionHistoryFields$effects$gasEffects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$gasSummary = gasSummary;
    final lOther$gasSummary = other.gasSummary;
    if (l$gasSummary != lOther$gasSummary) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$gasEffects$gasSummary {
  Fragment$TransactionHistoryFields$effects$gasEffects$gasSummary({
    this.computationCost,
    this.storageCost,
    this.storageRebate,
  });

  factory Fragment$TransactionHistoryFields$effects$gasEffects$gasSummary.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$computationCost = json['computationCost'];
    final l$storageCost = json['storageCost'];
    final l$storageRebate = json['storageRebate'];
    return Fragment$TransactionHistoryFields$effects$gasEffects$gasSummary(
      computationCost: (l$computationCost as int?),
      storageCost: (l$storageCost as int?),
      storageRebate: (l$storageRebate as int?),
    );
  }

  final int? computationCost;

  final int? storageCost;

  final int? storageRebate;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$computationCost = computationCost;
    _resultData['computationCost'] = l$computationCost;
    final l$storageCost = storageCost;
    _resultData['storageCost'] = l$storageCost;
    final l$storageRebate = storageRebate;
    _resultData['storageRebate'] = l$storageRebate;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$computationCost = computationCost;
    final l$storageCost = storageCost;
    final l$storageRebate = storageRebate;
    return Object.hashAll([l$computationCost, l$storageCost, l$storageRebate]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$gasEffects$gasSummary ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$computationCost = computationCost;
    final lOther$computationCost = other.computationCost;
    if (l$computationCost != lOther$computationCost) {
      return false;
    }
    final l$storageCost = storageCost;
    final lOther$storageCost = other.storageCost;
    if (l$storageCost != lOther$storageCost) {
      return false;
    }
    final l$storageRebate = storageRebate;
    final lOther$storageRebate = other.storageRebate;
    if (l$storageRebate != lOther$storageRebate) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$balanceChanges {
  Fragment$TransactionHistoryFields$effects$balanceChanges({
    required this.pageInfo,
    required this.nodes,
  });

  factory Fragment$TransactionHistoryFields$effects$balanceChanges.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Fragment$TransactionHistoryFields$effects$balanceChanges(
      pageInfo:
          Fragment$TransactionHistoryFields$effects$balanceChanges$pageInfo.fromJson(
            (l$pageInfo as Map<String, dynamic>),
          ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) =>
                Fragment$TransactionHistoryFields$effects$balanceChanges$nodes.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
    );
  }

  final Fragment$TransactionHistoryFields$effects$balanceChanges$pageInfo
  pageInfo;

  final List<Fragment$TransactionHistoryFields$effects$balanceChanges$nodes>
  nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$TransactionHistoryFields$effects$balanceChanges ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$balanceChanges$pageInfo {
  Fragment$TransactionHistoryFields$effects$balanceChanges$pageInfo({
    required this.hasNextPage,
  });

  factory Fragment$TransactionHistoryFields$effects$balanceChanges$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    return Fragment$TransactionHistoryFields$effects$balanceChanges$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
    );
  }

  final bool hasNextPage;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    return Object.hashAll([l$hasNextPage]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$balanceChanges$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$balanceChanges$nodes {
  Fragment$TransactionHistoryFields$effects$balanceChanges$nodes({
    this.amount,
    this.coinType,
    this.owner,
  });

  factory Fragment$TransactionHistoryFields$effects$balanceChanges$nodes.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$amount = json['amount'];
    final l$coinType = json['coinType'];
    final l$owner = json['owner'];
    return Fragment$TransactionHistoryFields$effects$balanceChanges$nodes(
      amount: (l$amount as String?),
      coinType: l$coinType == null
          ? null
          : Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$coinType.fromJson(
              (l$coinType as Map<String, dynamic>),
            ),
      owner: l$owner == null
          ? null
          : Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$owner.fromJson(
              (l$owner as Map<String, dynamic>),
            ),
    );
  }

  final String? amount;

  final Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$coinType?
  coinType;

  final Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$owner?
  owner;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$coinType = coinType;
    _resultData['coinType'] = l$coinType?.toJson();
    final l$owner = owner;
    _resultData['owner'] = l$owner?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$coinType = coinType;
    final l$owner = owner;
    return Object.hashAll([l$amount, l$coinType, l$owner]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$balanceChanges$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$coinType = coinType;
    final lOther$coinType = other.coinType;
    if (l$coinType != lOther$coinType) {
      return false;
    }
    final l$owner = owner;
    final lOther$owner = other.owner;
    if (l$owner != lOther$owner) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$coinType {
  Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$coinType({
    required this.repr,
  });

  factory Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$coinType.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$repr = json['repr'];
    return Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$coinType(
      repr: (l$repr as String),
    );
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$coinType ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$owner {
  Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$owner({
    required this.address,
  });

  factory Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$owner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$owner(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$balanceChanges$nodes$owner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges {
  Fragment$TransactionHistoryFields$effects$objectChanges({
    required this.pageInfo,
    required this.nodes,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Fragment$TransactionHistoryFields$effects$objectChanges(
      pageInfo:
          Fragment$TransactionHistoryFields$effects$objectChanges$pageInfo.fromJson(
            (l$pageInfo as Map<String, dynamic>),
          ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) =>
                Fragment$TransactionHistoryFields$effects$objectChanges$nodes.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
    );
  }

  final Fragment$TransactionHistoryFields$effects$objectChanges$pageInfo
  pageInfo;

  final List<Fragment$TransactionHistoryFields$effects$objectChanges$nodes>
  nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$TransactionHistoryFields$effects$objectChanges ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$pageInfo {
  Fragment$TransactionHistoryFields$effects$objectChanges$pageInfo({
    required this.hasNextPage,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
    );
  }

  final bool hasNextPage;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    return Object.hashAll([l$hasNextPage]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes({
    required this.address,
    this.idCreated,
    this.idDeleted,
    this.inputState,
    this.outputState,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$idCreated = json['idCreated'];
    final l$idDeleted = json['idDeleted'];
    final l$inputState = json['inputState'];
    final l$outputState = json['outputState'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes(
      address: (l$address as String),
      idCreated: (l$idCreated as bool?),
      idDeleted: (l$idDeleted as bool?),
      inputState: l$inputState == null
          ? null
          : Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState.fromJson(
              (l$inputState as Map<String, dynamic>),
            ),
      outputState: l$outputState == null
          ? null
          : Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState.fromJson(
              (l$outputState as Map<String, dynamic>),
            ),
    );
  }

  final String address;

  final bool? idCreated;

  final bool? idDeleted;

  final Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState?
  inputState;

  final Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState?
  outputState;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$idCreated = idCreated;
    _resultData['idCreated'] = l$idCreated;
    final l$idDeleted = idDeleted;
    _resultData['idDeleted'] = l$idDeleted;
    final l$inputState = inputState;
    _resultData['inputState'] = l$inputState?.toJson();
    final l$outputState = outputState;
    _resultData['outputState'] = l$outputState?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$idCreated = idCreated;
    final l$idDeleted = idDeleted;
    final l$inputState = inputState;
    final l$outputState = outputState;
    return Object.hashAll([
      l$address,
      l$idCreated,
      l$idDeleted,
      l$inputState,
      l$outputState,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$idCreated = idCreated;
    final lOther$idCreated = other.idCreated;
    if (l$idCreated != lOther$idCreated) {
      return false;
    }
    final l$idDeleted = idDeleted;
    final lOther$idDeleted = other.idDeleted;
    if (l$idDeleted != lOther$idDeleted) {
      return false;
    }
    final l$inputState = inputState;
    final lOther$inputState = other.inputState;
    if (l$inputState != lOther$inputState) {
      return false;
    }
    final l$outputState = outputState;
    final lOther$outputState = other.outputState;
    if (l$outputState != lOther$outputState) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState({
    this.owner,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$owner = json['owner'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState(
      owner: l$owner == null
          ? null
          : Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner.fromJson(
              (l$owner as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner?
  owner;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$owner = owner;
    _resultData['owner'] = l$owner?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$owner = owner;
    return Object.hashAll([l$owner]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$owner = owner;
    final lOther$owner = other.owner;
    if (l$owner != lOther$owner) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner({
    required this.$__typename,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner.fromJson(
    Map<String, dynamic> json,
  ) {
    switch (json["__typename"] as String) {
      case "AddressOwner":
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner.fromJson(
          json,
        );

      case "ObjectOwner":
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ObjectOwner.fromJson(
          json,
        );

      case "Shared":
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Shared.fromJson(
          json,
        );

      case "Immutable":
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Immutable.fromJson(
          json,
        );

      case "ConsensusAddressOwner":
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ConsensusAddressOwner.fromJson(
          json,
        );

      default:
        final l$$__typename = json['__typename'];
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner(
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner
    on Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner {
  _T when<_T>({
    required _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner,
    )
    addressOwner,
    required _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ObjectOwner,
    )
    objectOwner,
    required _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Shared,
    )
    shared,
    required _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Immutable,
    )
    immutable,
    required _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ConsensusAddressOwner,
    )
    consensusAddressOwner,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "AddressOwner":
        return addressOwner(
          this
              as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner,
        );

      case "ObjectOwner":
        return objectOwner(
          this
              as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ObjectOwner,
        );

      case "Shared":
        return shared(
          this
              as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Shared,
        );

      case "Immutable":
        return immutable(
          this
              as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Immutable,
        );

      case "ConsensusAddressOwner":
        return consensusAddressOwner(
          this
              as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ConsensusAddressOwner,
        );

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner,
    )?
    addressOwner,
    _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ObjectOwner,
    )?
    objectOwner,
    _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Shared,
    )?
    shared,
    _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Immutable,
    )?
    immutable,
    _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ConsensusAddressOwner,
    )?
    consensusAddressOwner,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "AddressOwner":
        if (addressOwner != null) {
          return addressOwner(
            this
                as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner,
          );
        } else {
          return orElse();
        }

      case "ObjectOwner":
        if (objectOwner != null) {
          return objectOwner(
            this
                as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ObjectOwner,
          );
        } else {
          return orElse();
        }

      case "Shared":
        if (shared != null) {
          return shared(
            this
                as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Shared,
          );
        } else {
          return orElse();
        }

      case "Immutable":
        if (immutable != null) {
          return immutable(
            this
                as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Immutable,
          );
        } else {
          return orElse();
        }

      case "ConsensusAddressOwner":
        if (consensusAddressOwner != null) {
          return consensusAddressOwner(
            this
                as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ConsensusAddressOwner,
          );
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner
    implements
        Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner({
    this.address,
    this.$__typename = 'AddressOwner',
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner(
      address: l$address == null
          ? null
          : Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner$address?
  address;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$$__typename = $__typename;
    return Object.hashAll([l$address, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner$address {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner$address({
    required this.address,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner$address.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner$address(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$AddressOwner$address ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ObjectOwner
    implements
        Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ObjectOwner({
    this.$__typename = 'ObjectOwner',
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ObjectOwner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ObjectOwner(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ObjectOwner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Shared
    implements
        Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Shared({
    this.$__typename = 'Shared',
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Shared.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Shared(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Shared ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Immutable
    implements
        Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Immutable({
    this.$__typename = 'Immutable',
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Immutable.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Immutable(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$Immutable ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ConsensusAddressOwner
    implements
        Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ConsensusAddressOwner({
    this.$__typename = 'ConsensusAddressOwner',
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ConsensusAddressOwner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ConsensusAddressOwner(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$inputState$owner$$ConsensusAddressOwner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState({
    this.owner,
    this.asMoveObject,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$owner = json['owner'];
    final l$asMoveObject = json['asMoveObject'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState(
      owner: l$owner == null
          ? null
          : Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner.fromJson(
              (l$owner as Map<String, dynamic>),
            ),
      asMoveObject: l$asMoveObject == null
          ? null
          : Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject.fromJson(
              (l$asMoveObject as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner?
  owner;

  final Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject?
  asMoveObject;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$owner = owner;
    _resultData['owner'] = l$owner?.toJson();
    final l$asMoveObject = asMoveObject;
    _resultData['asMoveObject'] = l$asMoveObject?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$owner = owner;
    final l$asMoveObject = asMoveObject;
    return Object.hashAll([l$owner, l$asMoveObject]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$owner = owner;
    final lOther$owner = other.owner;
    if (l$owner != lOther$owner) {
      return false;
    }
    final l$asMoveObject = asMoveObject;
    final lOther$asMoveObject = other.asMoveObject;
    if (l$asMoveObject != lOther$asMoveObject) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner({
    required this.$__typename,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner.fromJson(
    Map<String, dynamic> json,
  ) {
    switch (json["__typename"] as String) {
      case "AddressOwner":
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner.fromJson(
          json,
        );

      case "ObjectOwner":
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ObjectOwner.fromJson(
          json,
        );

      case "Shared":
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Shared.fromJson(
          json,
        );

      case "Immutable":
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Immutable.fromJson(
          json,
        );

      case "ConsensusAddressOwner":
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ConsensusAddressOwner.fromJson(
          json,
        );

      default:
        final l$$__typename = json['__typename'];
        return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner(
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner
    on
        Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner {
  _T when<_T>({
    required _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner,
    )
    addressOwner,
    required _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ObjectOwner,
    )
    objectOwner,
    required _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Shared,
    )
    shared,
    required _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Immutable,
    )
    immutable,
    required _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ConsensusAddressOwner,
    )
    consensusAddressOwner,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "AddressOwner":
        return addressOwner(
          this
              as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner,
        );

      case "ObjectOwner":
        return objectOwner(
          this
              as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ObjectOwner,
        );

      case "Shared":
        return shared(
          this
              as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Shared,
        );

      case "Immutable":
        return immutable(
          this
              as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Immutable,
        );

      case "ConsensusAddressOwner":
        return consensusAddressOwner(
          this
              as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ConsensusAddressOwner,
        );

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner,
    )?
    addressOwner,
    _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ObjectOwner,
    )?
    objectOwner,
    _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Shared,
    )?
    shared,
    _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Immutable,
    )?
    immutable,
    _T Function(
      Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ConsensusAddressOwner,
    )?
    consensusAddressOwner,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "AddressOwner":
        if (addressOwner != null) {
          return addressOwner(
            this
                as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner,
          );
        } else {
          return orElse();
        }

      case "ObjectOwner":
        if (objectOwner != null) {
          return objectOwner(
            this
                as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ObjectOwner,
          );
        } else {
          return orElse();
        }

      case "Shared":
        if (shared != null) {
          return shared(
            this
                as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Shared,
          );
        } else {
          return orElse();
        }

      case "Immutable":
        if (immutable != null) {
          return immutable(
            this
                as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Immutable,
          );
        } else {
          return orElse();
        }

      case "ConsensusAddressOwner":
        if (consensusAddressOwner != null) {
          return consensusAddressOwner(
            this
                as Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ConsensusAddressOwner,
          );
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner
    implements
        Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner({
    this.address,
    this.$__typename = 'AddressOwner',
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner(
      address: l$address == null
          ? null
          : Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner$address?
  address;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$$__typename = $__typename;
    return Object.hashAll([l$address, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner$address {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner$address({
    required this.address,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner$address.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner$address(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$AddressOwner$address ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ObjectOwner
    implements
        Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ObjectOwner({
    this.$__typename = 'ObjectOwner',
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ObjectOwner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ObjectOwner(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ObjectOwner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Shared
    implements
        Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Shared({
    this.$__typename = 'Shared',
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Shared.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Shared(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Shared ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Immutable
    implements
        Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Immutable({
    this.$__typename = 'Immutable',
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Immutable.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Immutable(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$Immutable ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ConsensusAddressOwner
    implements
        Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ConsensusAddressOwner({
    this.$__typename = 'ConsensusAddressOwner',
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ConsensusAddressOwner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ConsensusAddressOwner(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$owner$$ConsensusAddressOwner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject({
    this.contents,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$contents = json['contents'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject(
      contents: l$contents == null
          ? null
          : Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents.fromJson(
              (l$contents as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents?
  contents;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$contents = contents;
    _resultData['contents'] = l$contents?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$contents = contents;
    return Object.hashAll([l$contents]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$contents = contents;
    final lOther$contents = other.contents;
    if (l$contents != lOther$contents) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents({
    this.type,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$type = json['type'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents(
      type: l$type == null
          ? null
          : Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents$type.fromJson(
              (l$type as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents$type?
  type;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$type = type;
    _resultData['type'] = l$type?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$type = type;
    return Object.hashAll([l$type]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents$type {
  Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents$type({
    required this.repr,
  });

  factory Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents$type.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$repr = json['repr'];
    return Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents$type(
      repr: (l$repr as String),
    );
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$objectChanges$nodes$outputState$asMoveObject$contents$type ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$events {
  Fragment$TransactionHistoryFields$effects$events({required this.nodes});

  factory Fragment$TransactionHistoryFields$effects$events.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$nodes = json['nodes'];
    return Fragment$TransactionHistoryFields$effects$events(
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) =>
                Fragment$TransactionHistoryFields$effects$events$nodes.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
    );
  }

  final List<Fragment$TransactionHistoryFields$effects$events$nodes> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$nodes = nodes;
    return Object.hashAll([Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$TransactionHistoryFields$effects$events ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$events$nodes {
  Fragment$TransactionHistoryFields$effects$events$nodes({this.contents});

  factory Fragment$TransactionHistoryFields$effects$events$nodes.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$contents = json['contents'];
    return Fragment$TransactionHistoryFields$effects$events$nodes(
      contents: l$contents == null
          ? null
          : Fragment$TransactionHistoryFields$effects$events$nodes$contents.fromJson(
              (l$contents as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$TransactionHistoryFields$effects$events$nodes$contents?
  contents;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$contents = contents;
    _resultData['contents'] = l$contents?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$contents = contents;
    return Object.hashAll([l$contents]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$TransactionHistoryFields$effects$events$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$contents = contents;
    final lOther$contents = other.contents;
    if (l$contents != lOther$contents) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$events$nodes$contents {
  Fragment$TransactionHistoryFields$effects$events$nodes$contents({this.type});

  factory Fragment$TransactionHistoryFields$effects$events$nodes$contents.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$type = json['type'];
    return Fragment$TransactionHistoryFields$effects$events$nodes$contents(
      type: l$type == null
          ? null
          : Fragment$TransactionHistoryFields$effects$events$nodes$contents$type.fromJson(
              (l$type as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$TransactionHistoryFields$effects$events$nodes$contents$type?
  type;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$type = type;
    _resultData['type'] = l$type?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$type = type;
    return Object.hashAll([l$type]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$events$nodes$contents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }
}

class Fragment$TransactionHistoryFields$effects$events$nodes$contents$type {
  Fragment$TransactionHistoryFields$effects$events$nodes$contents$type({
    required this.repr,
  });

  factory Fragment$TransactionHistoryFields$effects$events$nodes$contents$type.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$repr = json['repr'];
    return Fragment$TransactionHistoryFields$effects$events$nodes$contents$type(
      repr: (l$repr as String),
    );
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Fragment$TransactionHistoryFields$effects$events$nodes$contents$type ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreListedEvent {
  Fragment$CoreListedEvent({
    required this.sequenceNumber,
    this.sender,
    this.transactionModule,
    this.contents,
    this.transaction,
  });

  factory Fragment$CoreListedEvent.fromJson(Map<String, dynamic> json) {
    final l$sequenceNumber = json['sequenceNumber'];
    final l$sender = json['sender'];
    final l$transactionModule = json['transactionModule'];
    final l$contents = json['contents'];
    final l$transaction = json['transaction'];
    return Fragment$CoreListedEvent(
      sequenceNumber: (l$sequenceNumber as int),
      sender: l$sender == null
          ? null
          : Fragment$CoreListedEvent$sender.fromJson(
              (l$sender as Map<String, dynamic>),
            ),
      transactionModule: l$transactionModule == null
          ? null
          : Fragment$CoreListedEvent$transactionModule.fromJson(
              (l$transactionModule as Map<String, dynamic>),
            ),
      contents: l$contents == null
          ? null
          : Fragment$CoreListedEvent$contents.fromJson(
              (l$contents as Map<String, dynamic>),
            ),
      transaction: l$transaction == null
          ? null
          : Fragment$CoreListedEvent$transaction.fromJson(
              (l$transaction as Map<String, dynamic>),
            ),
    );
  }

  final int sequenceNumber;

  final Fragment$CoreListedEvent$sender? sender;

  final Fragment$CoreListedEvent$transactionModule? transactionModule;

  final Fragment$CoreListedEvent$contents? contents;

  final Fragment$CoreListedEvent$transaction? transaction;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sequenceNumber = sequenceNumber;
    _resultData['sequenceNumber'] = l$sequenceNumber;
    final l$sender = sender;
    _resultData['sender'] = l$sender?.toJson();
    final l$transactionModule = transactionModule;
    _resultData['transactionModule'] = l$transactionModule?.toJson();
    final l$contents = contents;
    _resultData['contents'] = l$contents?.toJson();
    final l$transaction = transaction;
    _resultData['transaction'] = l$transaction?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sequenceNumber = sequenceNumber;
    final l$sender = sender;
    final l$transactionModule = transactionModule;
    final l$contents = contents;
    final l$transaction = transaction;
    return Object.hashAll([
      l$sequenceNumber,
      l$sender,
      l$transactionModule,
      l$contents,
      l$transaction,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreListedEvent ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sequenceNumber = sequenceNumber;
    final lOther$sequenceNumber = other.sequenceNumber;
    if (l$sequenceNumber != lOther$sequenceNumber) {
      return false;
    }
    final l$sender = sender;
    final lOther$sender = other.sender;
    if (l$sender != lOther$sender) {
      return false;
    }
    final l$transactionModule = transactionModule;
    final lOther$transactionModule = other.transactionModule;
    if (l$transactionModule != lOther$transactionModule) {
      return false;
    }
    final l$contents = contents;
    final lOther$contents = other.contents;
    if (l$contents != lOther$contents) {
      return false;
    }
    final l$transaction = transaction;
    final lOther$transaction = other.transaction;
    if (l$transaction != lOther$transaction) {
      return false;
    }
    return true;
  }
}

const fragmentDefinitionCoreListedEvent = FragmentDefinitionNode(
  name: NameNode(value: 'CoreListedEvent'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'Event'), isNonNull: false),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'sequenceNumber'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'sender'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'address'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'transactionModule'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'name'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'package'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'address'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'contents'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'type'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'repr'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: 'json'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'bcs'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'transaction'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'digest'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'effects'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'checkpoint'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(
                      selections: [
                        FieldNode(
                          name: NameNode(value: 'sequenceNumber'),
                          alias: null,
                          arguments: [],
                          directives: [],
                          selectionSet: null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ],
  ),
);
const documentNodeFragmentCoreListedEvent = DocumentNode(
  definitions: [fragmentDefinitionCoreListedEvent],
);

class Fragment$CoreListedEvent$sender {
  Fragment$CoreListedEvent$sender({required this.address});

  factory Fragment$CoreListedEvent$sender.fromJson(Map<String, dynamic> json) {
    final l$address = json['address'];
    return Fragment$CoreListedEvent$sender(address: (l$address as String));
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreListedEvent$sender ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreListedEvent$transactionModule {
  Fragment$CoreListedEvent$transactionModule({
    required this.name,
    this.package,
  });

  factory Fragment$CoreListedEvent$transactionModule.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$package = json['package'];
    return Fragment$CoreListedEvent$transactionModule(
      name: (l$name as String),
      package: l$package == null
          ? null
          : Fragment$CoreListedEvent$transactionModule$package.fromJson(
              (l$package as Map<String, dynamic>),
            ),
    );
  }

  final String name;

  final Fragment$CoreListedEvent$transactionModule$package? package;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$package = package;
    _resultData['package'] = l$package?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$package = package;
    return Object.hashAll([l$name, l$package]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreListedEvent$transactionModule ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$package = package;
    final lOther$package = other.package;
    if (l$package != lOther$package) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreListedEvent$transactionModule$package {
  Fragment$CoreListedEvent$transactionModule$package({required this.address});

  factory Fragment$CoreListedEvent$transactionModule$package.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Fragment$CoreListedEvent$transactionModule$package(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreListedEvent$transactionModule$package ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreListedEvent$contents {
  Fragment$CoreListedEvent$contents({this.type, this.json, this.bcs});

  factory Fragment$CoreListedEvent$contents.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$type = json['type'];
    final l$json = json['json'];
    final l$bcs = json['bcs'];
    return Fragment$CoreListedEvent$contents(
      type: l$type == null
          ? null
          : Fragment$CoreListedEvent$contents$type.fromJson(
              (l$type as Map<String, dynamic>),
            ),
      json: (l$json as Map<String, dynamic>?),
      bcs: (l$bcs as String?),
    );
  }

  final Fragment$CoreListedEvent$contents$type? type;

  final Map<String, dynamic>? json;

  final String? bcs;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$type = type;
    _resultData['type'] = l$type?.toJson();
    final l$json = json;
    _resultData['json'] = l$json;
    final l$bcs = bcs;
    _resultData['bcs'] = l$bcs;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$type = type;
    final l$json = json;
    final l$bcs = bcs;
    return Object.hashAll([l$type, l$json, l$bcs]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreListedEvent$contents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$json = json;
    final lOther$json = other.json;
    if (l$json != lOther$json) {
      return false;
    }
    final l$bcs = bcs;
    final lOther$bcs = other.bcs;
    if (l$bcs != lOther$bcs) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreListedEvent$contents$type {
  Fragment$CoreListedEvent$contents$type({required this.repr});

  factory Fragment$CoreListedEvent$contents$type.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$repr = json['repr'];
    return Fragment$CoreListedEvent$contents$type(repr: (l$repr as String));
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreListedEvent$contents$type ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreListedEvent$transaction {
  Fragment$CoreListedEvent$transaction({required this.digest, this.effects});

  factory Fragment$CoreListedEvent$transaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$digest = json['digest'];
    final l$effects = json['effects'];
    return Fragment$CoreListedEvent$transaction(
      digest: (l$digest as String),
      effects: l$effects == null
          ? null
          : Fragment$CoreListedEvent$transaction$effects.fromJson(
              (l$effects as Map<String, dynamic>),
            ),
    );
  }

  final String digest;

  final Fragment$CoreListedEvent$transaction$effects? effects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$digest = digest;
    _resultData['digest'] = l$digest;
    final l$effects = effects;
    _resultData['effects'] = l$effects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$digest = digest;
    final l$effects = effects;
    return Object.hashAll([l$digest, l$effects]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreListedEvent$transaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    final l$effects = effects;
    final lOther$effects = other.effects;
    if (l$effects != lOther$effects) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreListedEvent$transaction$effects {
  Fragment$CoreListedEvent$transaction$effects({this.checkpoint});

  factory Fragment$CoreListedEvent$transaction$effects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$checkpoint = json['checkpoint'];
    return Fragment$CoreListedEvent$transaction$effects(
      checkpoint: l$checkpoint == null
          ? null
          : Fragment$CoreListedEvent$transaction$effects$checkpoint.fromJson(
              (l$checkpoint as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$CoreListedEvent$transaction$effects$checkpoint? checkpoint;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$checkpoint = checkpoint;
    _resultData['checkpoint'] = l$checkpoint?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$checkpoint = checkpoint;
    return Object.hashAll([l$checkpoint]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreListedEvent$transaction$effects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$checkpoint = checkpoint;
    final lOther$checkpoint = other.checkpoint;
    if (l$checkpoint != lOther$checkpoint) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreListedEvent$transaction$effects$checkpoint {
  Fragment$CoreListedEvent$transaction$effects$checkpoint({
    required this.sequenceNumber,
  });

  factory Fragment$CoreListedEvent$transaction$effects$checkpoint.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$sequenceNumber = json['sequenceNumber'];
    return Fragment$CoreListedEvent$transaction$effects$checkpoint(
      sequenceNumber: (l$sequenceNumber as int),
    );
  }

  final int sequenceNumber;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sequenceNumber = sequenceNumber;
    _resultData['sequenceNumber'] = l$sequenceNumber;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sequenceNumber = sequenceNumber;
    return Object.hashAll([l$sequenceNumber]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreListedEvent$transaction$effects$checkpoint ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sequenceNumber = sequenceNumber;
    final lOther$sequenceNumber = other.sequenceNumber;
    if (l$sequenceNumber != lOther$sequenceNumber) {
      return false;
    }
    return true;
  }
}

class Fragment$CoreCheckpointFields {
  Fragment$CoreCheckpointFields({
    required this.sequenceNumber,
    this.digest,
    this.timestamp,
    this.epoch,
  });

  factory Fragment$CoreCheckpointFields.fromJson(Map<String, dynamic> json) {
    final l$sequenceNumber = json['sequenceNumber'];
    final l$digest = json['digest'];
    final l$timestamp = json['timestamp'];
    final l$epoch = json['epoch'];
    return Fragment$CoreCheckpointFields(
      sequenceNumber: (l$sequenceNumber as int),
      digest: (l$digest as String?),
      timestamp: (l$timestamp as String?),
      epoch: l$epoch == null
          ? null
          : Fragment$CoreCheckpointFields$epoch.fromJson(
              (l$epoch as Map<String, dynamic>),
            ),
    );
  }

  final int sequenceNumber;

  final String? digest;

  final String? timestamp;

  final Fragment$CoreCheckpointFields$epoch? epoch;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sequenceNumber = sequenceNumber;
    _resultData['sequenceNumber'] = l$sequenceNumber;
    final l$digest = digest;
    _resultData['digest'] = l$digest;
    final l$timestamp = timestamp;
    _resultData['timestamp'] = l$timestamp;
    final l$epoch = epoch;
    _resultData['epoch'] = l$epoch?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sequenceNumber = sequenceNumber;
    final l$digest = digest;
    final l$timestamp = timestamp;
    final l$epoch = epoch;
    return Object.hashAll([l$sequenceNumber, l$digest, l$timestamp, l$epoch]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreCheckpointFields ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sequenceNumber = sequenceNumber;
    final lOther$sequenceNumber = other.sequenceNumber;
    if (l$sequenceNumber != lOther$sequenceNumber) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    final l$timestamp = timestamp;
    final lOther$timestamp = other.timestamp;
    if (l$timestamp != lOther$timestamp) {
      return false;
    }
    final l$epoch = epoch;
    final lOther$epoch = other.epoch;
    if (l$epoch != lOther$epoch) {
      return false;
    }
    return true;
  }
}

const fragmentDefinitionCoreCheckpointFields = FragmentDefinitionNode(
  name: NameNode(value: 'CoreCheckpointFields'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'Checkpoint'), isNonNull: false),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'sequenceNumber'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'digest'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'timestamp'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'epoch'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'epochId'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
    ],
  ),
);
const documentNodeFragmentCoreCheckpointFields = DocumentNode(
  definitions: [fragmentDefinitionCoreCheckpointFields],
);

class Fragment$CoreCheckpointFields$epoch {
  Fragment$CoreCheckpointFields$epoch({required this.epochId});

  factory Fragment$CoreCheckpointFields$epoch.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$epochId = json['epochId'];
    return Fragment$CoreCheckpointFields$epoch(epochId: (l$epochId as int));
  }

  final int epochId;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$epochId = epochId;
    _resultData['epochId'] = l$epochId;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$epochId = epochId;
    return Object.hashAll([l$epochId]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$CoreCheckpointFields$epoch ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$epochId = epochId;
    final lOther$epochId = other.epochId;
    if (l$epochId != lOther$epochId) {
      return false;
    }
    return true;
  }
}

class Fragment$StreamPageInfo {
  Fragment$StreamPageInfo({
    required this.hasNextPage,
    required this.hasPreviousPage,
    this.startCursor,
    this.endCursor,
  });

  factory Fragment$StreamPageInfo.fromJson(Map<String, dynamic> json) {
    final l$hasNextPage = json['hasNextPage'];
    final l$hasPreviousPage = json['hasPreviousPage'];
    final l$startCursor = json['startCursor'];
    final l$endCursor = json['endCursor'];
    return Fragment$StreamPageInfo(
      hasNextPage: (l$hasNextPage as bool),
      hasPreviousPage: (l$hasPreviousPage as bool),
      startCursor: (l$startCursor as String?),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final bool hasPreviousPage;

  final String? startCursor;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    _resultData['hasPreviousPage'] = l$hasPreviousPage;
    final l$startCursor = startCursor;
    _resultData['startCursor'] = l$startCursor;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    final l$startCursor = startCursor;
    final l$endCursor = endCursor;
    return Object.hashAll([
      l$hasNextPage,
      l$hasPreviousPage,
      l$startCursor,
      l$endCursor,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$StreamPageInfo || runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$hasPreviousPage = hasPreviousPage;
    final lOther$hasPreviousPage = other.hasPreviousPage;
    if (l$hasPreviousPage != lOther$hasPreviousPage) {
      return false;
    }
    final l$startCursor = startCursor;
    final lOther$startCursor = other.startCursor;
    if (l$startCursor != lOther$startCursor) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

const fragmentDefinitionStreamPageInfo = FragmentDefinitionNode(
  name: NameNode(value: 'StreamPageInfo'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'PageInfo'), isNonNull: false),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'hasNextPage'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'hasPreviousPage'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'startCursor'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'endCursor'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ],
  ),
);
const documentNodeFragmentStreamPageInfo = DocumentNode(
  definitions: [fragmentDefinitionStreamPageInfo],
);

class Query$ChainIdentifier {
  Query$ChainIdentifier({required this.chainIdentifier});

  factory Query$ChainIdentifier.fromJson(Map<String, dynamic> json) {
    final l$chainIdentifier = json['chainIdentifier'];
    return Query$ChainIdentifier(
      chainIdentifier: (l$chainIdentifier as String),
    );
  }

  final String chainIdentifier;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$chainIdentifier = chainIdentifier;
    _resultData['chainIdentifier'] = l$chainIdentifier;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$chainIdentifier = chainIdentifier;
    return Object.hashAll([l$chainIdentifier]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ChainIdentifier || runtimeType != other.runtimeType) {
      return false;
    }
    final l$chainIdentifier = chainIdentifier;
    final lOther$chainIdentifier = other.chainIdentifier;
    if (l$chainIdentifier != lOther$chainIdentifier) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryChainIdentifier = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ChainIdentifier'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'chainIdentifier'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
  ],
);

class Variables$Query$GetDefaultNameServiceName {
  factory Variables$Query$GetDefaultNameServiceName({
    required String address,
  }) => Variables$Query$GetDefaultNameServiceName._({r'address': address});

  Variables$Query$GetDefaultNameServiceName._(this._$data);

  factory Variables$Query$GetDefaultNameServiceName.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$address = data['address'];
    result$data['address'] = (l$address as String);
    return Variables$Query$GetDefaultNameServiceName._(result$data);
  }

  Map<String, dynamic> _$data;

  String get address => (_$data['address'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$address = address;
    result$data['address'] = l$address;
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetDefaultNameServiceName ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }
}

class Query$GetDefaultNameServiceName {
  Query$GetDefaultNameServiceName({this.address});

  factory Query$GetDefaultNameServiceName.fromJson(Map<String, dynamic> json) {
    final l$address = json['address'];
    return Query$GetDefaultNameServiceName(
      address: l$address == null
          ? null
          : Query$GetDefaultNameServiceName$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetDefaultNameServiceName$address? address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDefaultNameServiceName ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetDefaultNameServiceName = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetDefaultNameServiceName'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'address')),
          type: NamedTypeNode(
            name: NameNode(value: 'SuiAddress'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'address'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'address'),
                value: VariableNode(name: NameNode(value: 'address')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'defaultNameRecord'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'domain'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$GetDefaultNameServiceName$address {
  Query$GetDefaultNameServiceName$address({this.defaultNameRecord});

  factory Query$GetDefaultNameServiceName$address.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$defaultNameRecord = json['defaultNameRecord'];
    return Query$GetDefaultNameServiceName$address(
      defaultNameRecord: l$defaultNameRecord == null
          ? null
          : Query$GetDefaultNameServiceName$address$defaultNameRecord.fromJson(
              (l$defaultNameRecord as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetDefaultNameServiceName$address$defaultNameRecord?
  defaultNameRecord;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$defaultNameRecord = defaultNameRecord;
    _resultData['defaultNameRecord'] = l$defaultNameRecord?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$defaultNameRecord = defaultNameRecord;
    return Object.hashAll([l$defaultNameRecord]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDefaultNameServiceName$address ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$defaultNameRecord = defaultNameRecord;
    final lOther$defaultNameRecord = other.defaultNameRecord;
    if (l$defaultNameRecord != lOther$defaultNameRecord) {
      return false;
    }
    return true;
  }
}

class Query$GetDefaultNameServiceName$address$defaultNameRecord {
  Query$GetDefaultNameServiceName$address$defaultNameRecord({
    required this.domain,
  });

  factory Query$GetDefaultNameServiceName$address$defaultNameRecord.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$domain = json['domain'];
    return Query$GetDefaultNameServiceName$address$defaultNameRecord(
      domain: (l$domain as String),
    );
  }

  final String domain;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$domain = domain;
    _resultData['domain'] = l$domain;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$domain = domain;
    return Object.hashAll([l$domain]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDefaultNameServiceName$address$defaultNameRecord ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$domain = domain;
    final lOther$domain = other.domain;
    if (l$domain != lOther$domain) {
      return false;
    }
    return true;
  }
}

class Variables$Query$GetTransaction {
  factory Variables$Query$GetTransaction({
    required String digest,
    bool? includeEffects,
    bool? includeEvents,
    bool? includeBalanceChanges,
    bool? includeEffectsJson,
    bool? includeBcs,
    bool? includeTransaction,
  }) => Variables$Query$GetTransaction._({
    r'digest': digest,
    if (includeEffects != null) r'includeEffects': includeEffects,
    if (includeEvents != null) r'includeEvents': includeEvents,
    if (includeBalanceChanges != null)
      r'includeBalanceChanges': includeBalanceChanges,
    if (includeEffectsJson != null) r'includeEffectsJson': includeEffectsJson,
    if (includeBcs != null) r'includeBcs': includeBcs,
    if (includeTransaction != null) r'includeTransaction': includeTransaction,
  });

  Variables$Query$GetTransaction._(this._$data);

  factory Variables$Query$GetTransaction.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$digest = data['digest'];
    result$data['digest'] = (l$digest as String);
    if (data.containsKey('includeEffects')) {
      final l$includeEffects = data['includeEffects'];
      result$data['includeEffects'] = (l$includeEffects as bool?);
    }
    if (data.containsKey('includeEvents')) {
      final l$includeEvents = data['includeEvents'];
      result$data['includeEvents'] = (l$includeEvents as bool?);
    }
    if (data.containsKey('includeBalanceChanges')) {
      final l$includeBalanceChanges = data['includeBalanceChanges'];
      result$data['includeBalanceChanges'] = (l$includeBalanceChanges as bool?);
    }
    if (data.containsKey('includeEffectsJson')) {
      final l$includeEffectsJson = data['includeEffectsJson'];
      result$data['includeEffectsJson'] = (l$includeEffectsJson as bool?);
    }
    if (data.containsKey('includeBcs')) {
      final l$includeBcs = data['includeBcs'];
      result$data['includeBcs'] = (l$includeBcs as bool?);
    }
    if (data.containsKey('includeTransaction')) {
      final l$includeTransaction = data['includeTransaction'];
      result$data['includeTransaction'] = (l$includeTransaction as bool?);
    }
    return Variables$Query$GetTransaction._(result$data);
  }

  Map<String, dynamic> _$data;

  String get digest => (_$data['digest'] as String);

  bool? get includeEffects => (_$data['includeEffects'] as bool?);

  bool? get includeEvents => (_$data['includeEvents'] as bool?);

  bool? get includeBalanceChanges => (_$data['includeBalanceChanges'] as bool?);

  bool? get includeEffectsJson => (_$data['includeEffectsJson'] as bool?);

  bool? get includeBcs => (_$data['includeBcs'] as bool?);

  bool? get includeTransaction => (_$data['includeTransaction'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$digest = digest;
    result$data['digest'] = l$digest;
    if (_$data.containsKey('includeEffects')) {
      final l$includeEffects = includeEffects;
      result$data['includeEffects'] = l$includeEffects;
    }
    if (_$data.containsKey('includeEvents')) {
      final l$includeEvents = includeEvents;
      result$data['includeEvents'] = l$includeEvents;
    }
    if (_$data.containsKey('includeBalanceChanges')) {
      final l$includeBalanceChanges = includeBalanceChanges;
      result$data['includeBalanceChanges'] = l$includeBalanceChanges;
    }
    if (_$data.containsKey('includeEffectsJson')) {
      final l$includeEffectsJson = includeEffectsJson;
      result$data['includeEffectsJson'] = l$includeEffectsJson;
    }
    if (_$data.containsKey('includeBcs')) {
      final l$includeBcs = includeBcs;
      result$data['includeBcs'] = l$includeBcs;
    }
    if (_$data.containsKey('includeTransaction')) {
      final l$includeTransaction = includeTransaction;
      result$data['includeTransaction'] = l$includeTransaction;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    final l$includeEffects = includeEffects;
    final lOther$includeEffects = other.includeEffects;
    if (_$data.containsKey('includeEffects') !=
        other._$data.containsKey('includeEffects')) {
      return false;
    }
    if (l$includeEffects != lOther$includeEffects) {
      return false;
    }
    final l$includeEvents = includeEvents;
    final lOther$includeEvents = other.includeEvents;
    if (_$data.containsKey('includeEvents') !=
        other._$data.containsKey('includeEvents')) {
      return false;
    }
    if (l$includeEvents != lOther$includeEvents) {
      return false;
    }
    final l$includeBalanceChanges = includeBalanceChanges;
    final lOther$includeBalanceChanges = other.includeBalanceChanges;
    if (_$data.containsKey('includeBalanceChanges') !=
        other._$data.containsKey('includeBalanceChanges')) {
      return false;
    }
    if (l$includeBalanceChanges != lOther$includeBalanceChanges) {
      return false;
    }
    final l$includeEffectsJson = includeEffectsJson;
    final lOther$includeEffectsJson = other.includeEffectsJson;
    if (_$data.containsKey('includeEffectsJson') !=
        other._$data.containsKey('includeEffectsJson')) {
      return false;
    }
    if (l$includeEffectsJson != lOther$includeEffectsJson) {
      return false;
    }
    final l$includeBcs = includeBcs;
    final lOther$includeBcs = other.includeBcs;
    if (_$data.containsKey('includeBcs') !=
        other._$data.containsKey('includeBcs')) {
      return false;
    }
    if (l$includeBcs != lOther$includeBcs) {
      return false;
    }
    final l$includeTransaction = includeTransaction;
    final lOther$includeTransaction = other.includeTransaction;
    if (_$data.containsKey('includeTransaction') !=
        other._$data.containsKey('includeTransaction')) {
      return false;
    }
    if (l$includeTransaction != lOther$includeTransaction) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$digest = digest;
    final l$includeEffects = includeEffects;
    final l$includeEvents = includeEvents;
    final l$includeBalanceChanges = includeBalanceChanges;
    final l$includeEffectsJson = includeEffectsJson;
    final l$includeBcs = includeBcs;
    final l$includeTransaction = includeTransaction;
    return Object.hashAll([
      l$digest,
      _$data.containsKey('includeEffects') ? l$includeEffects : const {},
      _$data.containsKey('includeEvents') ? l$includeEvents : const {},
      _$data.containsKey('includeBalanceChanges')
          ? l$includeBalanceChanges
          : const {},
      _$data.containsKey('includeEffectsJson')
          ? l$includeEffectsJson
          : const {},
      _$data.containsKey('includeBcs') ? l$includeBcs : const {},
      _$data.containsKey('includeTransaction')
          ? l$includeTransaction
          : const {},
    ]);
  }
}

class Query$GetTransaction {
  Query$GetTransaction({this.transaction});

  factory Query$GetTransaction.fromJson(Map<String, dynamic> json) {
    final l$transaction = json['transaction'];
    return Query$GetTransaction(
      transaction: l$transaction == null
          ? null
          : Fragment$CoreTransactionFields.fromJson(
              (l$transaction as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$CoreTransactionFields? transaction;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transaction = transaction;
    _resultData['transaction'] = l$transaction?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transaction = transaction;
    return Object.hashAll([l$transaction]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetTransaction || runtimeType != other.runtimeType) {
      return false;
    }
    final l$transaction = transaction;
    final lOther$transaction = other.transaction;
    if (l$transaction != lOther$transaction) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetTransaction = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetTransaction'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'digest')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEffects')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEvents')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'includeBalanceChanges'),
          ),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEffectsJson')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeBcs')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeTransaction')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'transaction'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'digest'),
                value: VariableNode(name: NameNode(value: 'digest')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FragmentSpreadNode(
                  name: NameNode(value: 'CoreTransactionFields'),
                  directives: [],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreTransactionFields,
    fragmentDefinitionCoreBalanceChangePage,
    fragmentDefinitionCoreEventPage,
  ],
);

class Variables$Query$GetTransactionBalanceChanges {
  factory Variables$Query$GetTransactionBalanceChanges({
    required String digest,
    String? after,
  }) => Variables$Query$GetTransactionBalanceChanges._({
    r'digest': digest,
    if (after != null) r'after': after,
  });

  Variables$Query$GetTransactionBalanceChanges._(this._$data);

  factory Variables$Query$GetTransactionBalanceChanges.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$digest = data['digest'];
    result$data['digest'] = (l$digest as String);
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    return Variables$Query$GetTransactionBalanceChanges._(result$data);
  }

  Map<String, dynamic> _$data;

  String get digest => (_$data['digest'] as String);

  String? get after => (_$data['after'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$digest = digest;
    result$data['digest'] = l$digest;
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetTransactionBalanceChanges ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$digest = digest;
    final l$after = after;
    return Object.hashAll([
      l$digest,
      _$data.containsKey('after') ? l$after : const {},
    ]);
  }
}

class Query$GetTransactionBalanceChanges {
  Query$GetTransactionBalanceChanges({this.transaction});

  factory Query$GetTransactionBalanceChanges.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$transaction = json['transaction'];
    return Query$GetTransactionBalanceChanges(
      transaction: l$transaction == null
          ? null
          : Query$GetTransactionBalanceChanges$transaction.fromJson(
              (l$transaction as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetTransactionBalanceChanges$transaction? transaction;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transaction = transaction;
    _resultData['transaction'] = l$transaction?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transaction = transaction;
    return Object.hashAll([l$transaction]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetTransactionBalanceChanges ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transaction = transaction;
    final lOther$transaction = other.transaction;
    if (l$transaction != lOther$transaction) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetTransactionBalanceChanges = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetTransactionBalanceChanges'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'digest')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'transaction'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'digest'),
                value: VariableNode(name: NameNode(value: 'digest')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'effects'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'balanceChanges'),
                        alias: null,
                        arguments: [
                          ArgumentNode(
                            name: NameNode(value: 'first'),
                            value: IntValueNode(value: '50'),
                          ),
                          ArgumentNode(
                            name: NameNode(value: 'after'),
                            value: VariableNode(name: NameNode(value: 'after')),
                          ),
                        ],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'CoreBalanceChangePage'),
                              directives: [],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreBalanceChangePage,
  ],
);

class Query$GetTransactionBalanceChanges$transaction {
  Query$GetTransactionBalanceChanges$transaction({this.effects});

  factory Query$GetTransactionBalanceChanges$transaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$effects = json['effects'];
    return Query$GetTransactionBalanceChanges$transaction(
      effects: l$effects == null
          ? null
          : Query$GetTransactionBalanceChanges$transaction$effects.fromJson(
              (l$effects as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetTransactionBalanceChanges$transaction$effects? effects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$effects = effects;
    _resultData['effects'] = l$effects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$effects = effects;
    return Object.hashAll([l$effects]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetTransactionBalanceChanges$transaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$effects = effects;
    final lOther$effects = other.effects;
    if (l$effects != lOther$effects) {
      return false;
    }
    return true;
  }
}

class Query$GetTransactionBalanceChanges$transaction$effects {
  Query$GetTransactionBalanceChanges$transaction$effects({this.balanceChanges});

  factory Query$GetTransactionBalanceChanges$transaction$effects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$balanceChanges = json['balanceChanges'];
    return Query$GetTransactionBalanceChanges$transaction$effects(
      balanceChanges: l$balanceChanges == null
          ? null
          : Fragment$CoreBalanceChangePage.fromJson(
              (l$balanceChanges as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$CoreBalanceChangePage? balanceChanges;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$balanceChanges = balanceChanges;
    _resultData['balanceChanges'] = l$balanceChanges?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$balanceChanges = balanceChanges;
    return Object.hashAll([l$balanceChanges]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetTransactionBalanceChanges$transaction$effects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$balanceChanges = balanceChanges;
    final lOther$balanceChanges = other.balanceChanges;
    if (l$balanceChanges != lOther$balanceChanges) {
      return false;
    }
    return true;
  }
}

class Variables$Query$GetTransactionEvents {
  factory Variables$Query$GetTransactionEvents({
    required String digest,
    String? after,
  }) => Variables$Query$GetTransactionEvents._({
    r'digest': digest,
    if (after != null) r'after': after,
  });

  Variables$Query$GetTransactionEvents._(this._$data);

  factory Variables$Query$GetTransactionEvents.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$digest = data['digest'];
    result$data['digest'] = (l$digest as String);
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    return Variables$Query$GetTransactionEvents._(result$data);
  }

  Map<String, dynamic> _$data;

  String get digest => (_$data['digest'] as String);

  String? get after => (_$data['after'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$digest = digest;
    result$data['digest'] = l$digest;
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetTransactionEvents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$digest = digest;
    final l$after = after;
    return Object.hashAll([
      l$digest,
      _$data.containsKey('after') ? l$after : const {},
    ]);
  }
}

class Query$GetTransactionEvents {
  Query$GetTransactionEvents({this.transaction});

  factory Query$GetTransactionEvents.fromJson(Map<String, dynamic> json) {
    final l$transaction = json['transaction'];
    return Query$GetTransactionEvents(
      transaction: l$transaction == null
          ? null
          : Query$GetTransactionEvents$transaction.fromJson(
              (l$transaction as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetTransactionEvents$transaction? transaction;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transaction = transaction;
    _resultData['transaction'] = l$transaction?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transaction = transaction;
    return Object.hashAll([l$transaction]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetTransactionEvents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transaction = transaction;
    final lOther$transaction = other.transaction;
    if (l$transaction != lOther$transaction) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetTransactionEvents = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetTransactionEvents'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'digest')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'transaction'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'digest'),
                value: VariableNode(name: NameNode(value: 'digest')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'effects'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'events'),
                        alias: null,
                        arguments: [
                          ArgumentNode(
                            name: NameNode(value: 'first'),
                            value: IntValueNode(value: '50'),
                          ),
                          ArgumentNode(
                            name: NameNode(value: 'after'),
                            value: VariableNode(name: NameNode(value: 'after')),
                          ),
                        ],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'CoreEventPage'),
                              directives: [],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreEventPage,
  ],
);

class Query$GetTransactionEvents$transaction {
  Query$GetTransactionEvents$transaction({this.effects});

  factory Query$GetTransactionEvents$transaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$effects = json['effects'];
    return Query$GetTransactionEvents$transaction(
      effects: l$effects == null
          ? null
          : Query$GetTransactionEvents$transaction$effects.fromJson(
              (l$effects as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetTransactionEvents$transaction$effects? effects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$effects = effects;
    _resultData['effects'] = l$effects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$effects = effects;
    return Object.hashAll([l$effects]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetTransactionEvents$transaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$effects = effects;
    final lOther$effects = other.effects;
    if (l$effects != lOther$effects) {
      return false;
    }
    return true;
  }
}

class Query$GetTransactionEvents$transaction$effects {
  Query$GetTransactionEvents$transaction$effects({this.events});

  factory Query$GetTransactionEvents$transaction$effects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$events = json['events'];
    return Query$GetTransactionEvents$transaction$effects(
      events: l$events == null
          ? null
          : Fragment$CoreEventPage.fromJson((l$events as Map<String, dynamic>)),
    );
  }

  final Fragment$CoreEventPage? events;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$events = events;
    _resultData['events'] = l$events?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$events = events;
    return Object.hashAll([l$events]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetTransactionEvents$transaction$effects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$events = events;
    final lOther$events = other.events;
    if (l$events != lOther$events) {
      return false;
    }
    return true;
  }
}

class Variables$Query$GetMoveFunction {
  factory Variables$Query$GetMoveFunction({
    required String package,
    required String module,
    required String function,
  }) => Variables$Query$GetMoveFunction._({
    r'package': package,
    r'module': module,
    r'function': function,
  });

  Variables$Query$GetMoveFunction._(this._$data);

  factory Variables$Query$GetMoveFunction.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$package = data['package'];
    result$data['package'] = (l$package as String);
    final l$module = data['module'];
    result$data['module'] = (l$module as String);
    final l$function = data['function'];
    result$data['function'] = (l$function as String);
    return Variables$Query$GetMoveFunction._(result$data);
  }

  Map<String, dynamic> _$data;

  String get package => (_$data['package'] as String);

  String get module => (_$data['module'] as String);

  String get function => (_$data['function'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$package = package;
    result$data['package'] = l$package;
    final l$module = module;
    result$data['module'] = l$module;
    final l$function = function;
    result$data['function'] = l$function;
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetMoveFunction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$package = package;
    final lOther$package = other.package;
    if (l$package != lOther$package) {
      return false;
    }
    final l$module = module;
    final lOther$module = other.module;
    if (l$module != lOther$module) {
      return false;
    }
    final l$function = function;
    final lOther$function = other.function;
    if (l$function != lOther$function) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$package = package;
    final l$module = module;
    final l$function = function;
    return Object.hashAll([l$package, l$module, l$function]);
  }
}

class Query$GetMoveFunction {
  Query$GetMoveFunction({this.package});

  factory Query$GetMoveFunction.fromJson(Map<String, dynamic> json) {
    final l$package = json['package'];
    return Query$GetMoveFunction(
      package: l$package == null
          ? null
          : Query$GetMoveFunction$package.fromJson(
              (l$package as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetMoveFunction$package? package;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$package = package;
    _resultData['package'] = l$package?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$package = package;
    return Object.hashAll([l$package]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMoveFunction || runtimeType != other.runtimeType) {
      return false;
    }
    final l$package = package;
    final lOther$package = other.package;
    if (l$package != lOther$package) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetMoveFunction = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetMoveFunction'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'package')),
          type: NamedTypeNode(
            name: NameNode(value: 'SuiAddress'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'module')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'function')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'package'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'address'),
                value: VariableNode(name: NameNode(value: 'package')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'module'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'name'),
                      value: VariableNode(name: NameNode(value: 'module')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'function'),
                        alias: null,
                        arguments: [
                          ArgumentNode(
                            name: NameNode(value: 'name'),
                            value: VariableNode(
                              name: NameNode(value: 'function'),
                            ),
                          ),
                        ],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'name'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'isEntry'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'visibility'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'typeParameters'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'constraints'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                ],
                              ),
                            ),
                            FieldNode(
                              name: NameNode(value: 'parameters'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'signature'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                ],
                              ),
                            ),
                            FieldNode(
                              name: NameNode(value: 'return'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'signature'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$GetMoveFunction$package {
  Query$GetMoveFunction$package({this.module});

  factory Query$GetMoveFunction$package.fromJson(Map<String, dynamic> json) {
    final l$module = json['module'];
    return Query$GetMoveFunction$package(
      module: l$module == null
          ? null
          : Query$GetMoveFunction$package$module.fromJson(
              (l$module as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetMoveFunction$package$module? module;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$module = module;
    _resultData['module'] = l$module?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$module = module;
    return Object.hashAll([l$module]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMoveFunction$package ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$module = module;
    final lOther$module = other.module;
    if (l$module != lOther$module) {
      return false;
    }
    return true;
  }
}

class Query$GetMoveFunction$package$module {
  Query$GetMoveFunction$package$module({this.function});

  factory Query$GetMoveFunction$package$module.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$function = json['function'];
    return Query$GetMoveFunction$package$module(
      function: l$function == null
          ? null
          : Query$GetMoveFunction$package$module$function.fromJson(
              (l$function as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetMoveFunction$package$module$function? function;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$function = function;
    _resultData['function'] = l$function?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$function = function;
    return Object.hashAll([l$function]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMoveFunction$package$module ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$function = function;
    final lOther$function = other.function;
    if (l$function != lOther$function) {
      return false;
    }
    return true;
  }
}

class Query$GetMoveFunction$package$module$function {
  Query$GetMoveFunction$package$module$function({
    required this.name,
    this.isEntry,
    this.visibility,
    this.typeParameters,
    this.parameters,
    this.$return,
  });

  factory Query$GetMoveFunction$package$module$function.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$isEntry = json['isEntry'];
    final l$visibility = json['visibility'];
    final l$typeParameters = json['typeParameters'];
    final l$parameters = json['parameters'];
    final l$$return = json['return'];
    return Query$GetMoveFunction$package$module$function(
      name: (l$name as String),
      isEntry: (l$isEntry as bool?),
      visibility: l$visibility == null
          ? null
          : fromJson$Enum$MoveVisibility((l$visibility as String)),
      typeParameters: (l$typeParameters as List<dynamic>?)
          ?.map(
            (e) =>
                Query$GetMoveFunction$package$module$function$typeParameters.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      parameters: (l$parameters as List<dynamic>?)
          ?.map(
            (e) =>
                Query$GetMoveFunction$package$module$function$parameters.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      $return: (l$$return as List<dynamic>?)
          ?.map(
            (e) =>
                Query$GetMoveFunction$package$module$function$return.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
    );
  }

  final String name;

  final bool? isEntry;

  final Enum$MoveVisibility? visibility;

  final List<Query$GetMoveFunction$package$module$function$typeParameters>?
  typeParameters;

  final List<Query$GetMoveFunction$package$module$function$parameters>?
  parameters;

  final List<Query$GetMoveFunction$package$module$function$return>? $return;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$isEntry = isEntry;
    _resultData['isEntry'] = l$isEntry;
    final l$visibility = visibility;
    _resultData['visibility'] = l$visibility == null
        ? null
        : toJson$Enum$MoveVisibility(l$visibility);
    final l$typeParameters = typeParameters;
    _resultData['typeParameters'] = l$typeParameters
        ?.map((e) => e.toJson())
        .toList();
    final l$parameters = parameters;
    _resultData['parameters'] = l$parameters?.map((e) => e.toJson()).toList();
    final l$$return = $return;
    _resultData['return'] = l$$return?.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$isEntry = isEntry;
    final l$visibility = visibility;
    final l$typeParameters = typeParameters;
    final l$parameters = parameters;
    final l$$return = $return;
    return Object.hashAll([
      l$name,
      l$isEntry,
      l$visibility,
      l$typeParameters == null
          ? null
          : Object.hashAll(l$typeParameters.map((v) => v)),
      l$parameters == null ? null : Object.hashAll(l$parameters.map((v) => v)),
      l$$return == null ? null : Object.hashAll(l$$return.map((v) => v)),
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMoveFunction$package$module$function ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$isEntry = isEntry;
    final lOther$isEntry = other.isEntry;
    if (l$isEntry != lOther$isEntry) {
      return false;
    }
    final l$visibility = visibility;
    final lOther$visibility = other.visibility;
    if (l$visibility != lOther$visibility) {
      return false;
    }
    final l$typeParameters = typeParameters;
    final lOther$typeParameters = other.typeParameters;
    if (l$typeParameters != null && lOther$typeParameters != null) {
      if (l$typeParameters.length != lOther$typeParameters.length) {
        return false;
      }
      for (int i = 0; i < l$typeParameters.length; i++) {
        final l$typeParameters$entry = l$typeParameters[i];
        final lOther$typeParameters$entry = lOther$typeParameters[i];
        if (l$typeParameters$entry != lOther$typeParameters$entry) {
          return false;
        }
      }
    } else if (l$typeParameters != lOther$typeParameters) {
      return false;
    }
    final l$parameters = parameters;
    final lOther$parameters = other.parameters;
    if (l$parameters != null && lOther$parameters != null) {
      if (l$parameters.length != lOther$parameters.length) {
        return false;
      }
      for (int i = 0; i < l$parameters.length; i++) {
        final l$parameters$entry = l$parameters[i];
        final lOther$parameters$entry = lOther$parameters[i];
        if (l$parameters$entry != lOther$parameters$entry) {
          return false;
        }
      }
    } else if (l$parameters != lOther$parameters) {
      return false;
    }
    final l$$return = $return;
    final lOther$$return = other.$return;
    if (l$$return != null && lOther$$return != null) {
      if (l$$return.length != lOther$$return.length) {
        return false;
      }
      for (int i = 0; i < l$$return.length; i++) {
        final l$$return$entry = l$$return[i];
        final lOther$$return$entry = lOther$$return[i];
        if (l$$return$entry != lOther$$return$entry) {
          return false;
        }
      }
    } else if (l$$return != lOther$$return) {
      return false;
    }
    return true;
  }
}

class Query$GetMoveFunction$package$module$function$typeParameters {
  Query$GetMoveFunction$package$module$function$typeParameters({
    required this.constraints,
  });

  factory Query$GetMoveFunction$package$module$function$typeParameters.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$constraints = json['constraints'];
    return Query$GetMoveFunction$package$module$function$typeParameters(
      constraints: (l$constraints as List<dynamic>)
          .map((e) => fromJson$Enum$MoveAbility((e as String)))
          .toList(),
    );
  }

  final List<Enum$MoveAbility> constraints;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$constraints = constraints;
    _resultData['constraints'] = l$constraints
        .map((e) => toJson$Enum$MoveAbility(e))
        .toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$constraints = constraints;
    return Object.hashAll([Object.hashAll(l$constraints.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetMoveFunction$package$module$function$typeParameters ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$constraints = constraints;
    final lOther$constraints = other.constraints;
    if (l$constraints.length != lOther$constraints.length) {
      return false;
    }
    for (int i = 0; i < l$constraints.length; i++) {
      final l$constraints$entry = l$constraints[i];
      final lOther$constraints$entry = lOther$constraints[i];
      if (l$constraints$entry != lOther$constraints$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$GetMoveFunction$package$module$function$parameters {
  Query$GetMoveFunction$package$module$function$parameters({
    required this.signature,
  });

  factory Query$GetMoveFunction$package$module$function$parameters.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$signature = json['signature'];
    return Query$GetMoveFunction$package$module$function$parameters(
      signature: (l$signature as Map<String, dynamic>),
    );
  }

  final Map<String, dynamic> signature;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$signature = signature;
    _resultData['signature'] = l$signature;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$signature = signature;
    return Object.hashAll([l$signature]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMoveFunction$package$module$function$parameters ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$signature = signature;
    final lOther$signature = other.signature;
    if (l$signature != lOther$signature) {
      return false;
    }
    return true;
  }
}

class Query$GetMoveFunction$package$module$function$return {
  Query$GetMoveFunction$package$module$function$return({
    required this.signature,
  });

  factory Query$GetMoveFunction$package$module$function$return.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$signature = json['signature'];
    return Query$GetMoveFunction$package$module$function$return(
      signature: (l$signature as Map<String, dynamic>),
    );
  }

  final Map<String, dynamic> signature;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$signature = signature;
    _resultData['signature'] = l$signature;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$signature = signature;
    return Object.hashAll([l$signature]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMoveFunction$package$module$function$return ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$signature = signature;
    final lOther$signature = other.signature;
    if (l$signature != lOther$signature) {
      return false;
    }
    return true;
  }
}

class Variables$Query$SimulateTransaction {
  factory Variables$Query$SimulateTransaction({
    required Map<String, dynamic> tx,
    bool? checksEnabled,
    bool? doGasSelection,
    bool? includeCommandResults,
    bool? includeEffects,
    bool? includeEvents,
    bool? includeBalanceChanges,
    bool? includeEffectsJson,
    bool? includeBcs,
    bool? includeTransaction,
  }) => Variables$Query$SimulateTransaction._({
    r'tx': tx,
    if (checksEnabled != null) r'checksEnabled': checksEnabled,
    if (doGasSelection != null) r'doGasSelection': doGasSelection,
    if (includeCommandResults != null)
      r'includeCommandResults': includeCommandResults,
    if (includeEffects != null) r'includeEffects': includeEffects,
    if (includeEvents != null) r'includeEvents': includeEvents,
    if (includeBalanceChanges != null)
      r'includeBalanceChanges': includeBalanceChanges,
    if (includeEffectsJson != null) r'includeEffectsJson': includeEffectsJson,
    if (includeBcs != null) r'includeBcs': includeBcs,
    if (includeTransaction != null) r'includeTransaction': includeTransaction,
  });

  Variables$Query$SimulateTransaction._(this._$data);

  factory Variables$Query$SimulateTransaction.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$tx = data['tx'];
    result$data['tx'] = (l$tx as Map<String, dynamic>);
    if (data.containsKey('checksEnabled')) {
      final l$checksEnabled = data['checksEnabled'];
      result$data['checksEnabled'] = (l$checksEnabled as bool?);
    }
    if (data.containsKey('doGasSelection')) {
      final l$doGasSelection = data['doGasSelection'];
      result$data['doGasSelection'] = (l$doGasSelection as bool?);
    }
    if (data.containsKey('includeCommandResults')) {
      final l$includeCommandResults = data['includeCommandResults'];
      result$data['includeCommandResults'] = (l$includeCommandResults as bool?);
    }
    if (data.containsKey('includeEffects')) {
      final l$includeEffects = data['includeEffects'];
      result$data['includeEffects'] = (l$includeEffects as bool?);
    }
    if (data.containsKey('includeEvents')) {
      final l$includeEvents = data['includeEvents'];
      result$data['includeEvents'] = (l$includeEvents as bool?);
    }
    if (data.containsKey('includeBalanceChanges')) {
      final l$includeBalanceChanges = data['includeBalanceChanges'];
      result$data['includeBalanceChanges'] = (l$includeBalanceChanges as bool?);
    }
    if (data.containsKey('includeEffectsJson')) {
      final l$includeEffectsJson = data['includeEffectsJson'];
      result$data['includeEffectsJson'] = (l$includeEffectsJson as bool?);
    }
    if (data.containsKey('includeBcs')) {
      final l$includeBcs = data['includeBcs'];
      result$data['includeBcs'] = (l$includeBcs as bool?);
    }
    if (data.containsKey('includeTransaction')) {
      final l$includeTransaction = data['includeTransaction'];
      result$data['includeTransaction'] = (l$includeTransaction as bool?);
    }
    return Variables$Query$SimulateTransaction._(result$data);
  }

  Map<String, dynamic> _$data;

  Map<String, dynamic> get tx => (_$data['tx'] as Map<String, dynamic>);

  bool? get checksEnabled => (_$data['checksEnabled'] as bool?);

  bool? get doGasSelection => (_$data['doGasSelection'] as bool?);

  bool? get includeCommandResults => (_$data['includeCommandResults'] as bool?);

  bool? get includeEffects => (_$data['includeEffects'] as bool?);

  bool? get includeEvents => (_$data['includeEvents'] as bool?);

  bool? get includeBalanceChanges => (_$data['includeBalanceChanges'] as bool?);

  bool? get includeEffectsJson => (_$data['includeEffectsJson'] as bool?);

  bool? get includeBcs => (_$data['includeBcs'] as bool?);

  bool? get includeTransaction => (_$data['includeTransaction'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$tx = tx;
    result$data['tx'] = l$tx;
    if (_$data.containsKey('checksEnabled')) {
      final l$checksEnabled = checksEnabled;
      result$data['checksEnabled'] = l$checksEnabled;
    }
    if (_$data.containsKey('doGasSelection')) {
      final l$doGasSelection = doGasSelection;
      result$data['doGasSelection'] = l$doGasSelection;
    }
    if (_$data.containsKey('includeCommandResults')) {
      final l$includeCommandResults = includeCommandResults;
      result$data['includeCommandResults'] = l$includeCommandResults;
    }
    if (_$data.containsKey('includeEffects')) {
      final l$includeEffects = includeEffects;
      result$data['includeEffects'] = l$includeEffects;
    }
    if (_$data.containsKey('includeEvents')) {
      final l$includeEvents = includeEvents;
      result$data['includeEvents'] = l$includeEvents;
    }
    if (_$data.containsKey('includeBalanceChanges')) {
      final l$includeBalanceChanges = includeBalanceChanges;
      result$data['includeBalanceChanges'] = l$includeBalanceChanges;
    }
    if (_$data.containsKey('includeEffectsJson')) {
      final l$includeEffectsJson = includeEffectsJson;
      result$data['includeEffectsJson'] = l$includeEffectsJson;
    }
    if (_$data.containsKey('includeBcs')) {
      final l$includeBcs = includeBcs;
      result$data['includeBcs'] = l$includeBcs;
    }
    if (_$data.containsKey('includeTransaction')) {
      final l$includeTransaction = includeTransaction;
      result$data['includeTransaction'] = l$includeTransaction;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$SimulateTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$tx = tx;
    final lOther$tx = other.tx;
    if (l$tx != lOther$tx) {
      return false;
    }
    final l$checksEnabled = checksEnabled;
    final lOther$checksEnabled = other.checksEnabled;
    if (_$data.containsKey('checksEnabled') !=
        other._$data.containsKey('checksEnabled')) {
      return false;
    }
    if (l$checksEnabled != lOther$checksEnabled) {
      return false;
    }
    final l$doGasSelection = doGasSelection;
    final lOther$doGasSelection = other.doGasSelection;
    if (_$data.containsKey('doGasSelection') !=
        other._$data.containsKey('doGasSelection')) {
      return false;
    }
    if (l$doGasSelection != lOther$doGasSelection) {
      return false;
    }
    final l$includeCommandResults = includeCommandResults;
    final lOther$includeCommandResults = other.includeCommandResults;
    if (_$data.containsKey('includeCommandResults') !=
        other._$data.containsKey('includeCommandResults')) {
      return false;
    }
    if (l$includeCommandResults != lOther$includeCommandResults) {
      return false;
    }
    final l$includeEffects = includeEffects;
    final lOther$includeEffects = other.includeEffects;
    if (_$data.containsKey('includeEffects') !=
        other._$data.containsKey('includeEffects')) {
      return false;
    }
    if (l$includeEffects != lOther$includeEffects) {
      return false;
    }
    final l$includeEvents = includeEvents;
    final lOther$includeEvents = other.includeEvents;
    if (_$data.containsKey('includeEvents') !=
        other._$data.containsKey('includeEvents')) {
      return false;
    }
    if (l$includeEvents != lOther$includeEvents) {
      return false;
    }
    final l$includeBalanceChanges = includeBalanceChanges;
    final lOther$includeBalanceChanges = other.includeBalanceChanges;
    if (_$data.containsKey('includeBalanceChanges') !=
        other._$data.containsKey('includeBalanceChanges')) {
      return false;
    }
    if (l$includeBalanceChanges != lOther$includeBalanceChanges) {
      return false;
    }
    final l$includeEffectsJson = includeEffectsJson;
    final lOther$includeEffectsJson = other.includeEffectsJson;
    if (_$data.containsKey('includeEffectsJson') !=
        other._$data.containsKey('includeEffectsJson')) {
      return false;
    }
    if (l$includeEffectsJson != lOther$includeEffectsJson) {
      return false;
    }
    final l$includeBcs = includeBcs;
    final lOther$includeBcs = other.includeBcs;
    if (_$data.containsKey('includeBcs') !=
        other._$data.containsKey('includeBcs')) {
      return false;
    }
    if (l$includeBcs != lOther$includeBcs) {
      return false;
    }
    final l$includeTransaction = includeTransaction;
    final lOther$includeTransaction = other.includeTransaction;
    if (_$data.containsKey('includeTransaction') !=
        other._$data.containsKey('includeTransaction')) {
      return false;
    }
    if (l$includeTransaction != lOther$includeTransaction) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$tx = tx;
    final l$checksEnabled = checksEnabled;
    final l$doGasSelection = doGasSelection;
    final l$includeCommandResults = includeCommandResults;
    final l$includeEffects = includeEffects;
    final l$includeEvents = includeEvents;
    final l$includeBalanceChanges = includeBalanceChanges;
    final l$includeEffectsJson = includeEffectsJson;
    final l$includeBcs = includeBcs;
    final l$includeTransaction = includeTransaction;
    return Object.hashAll([
      l$tx,
      _$data.containsKey('checksEnabled') ? l$checksEnabled : const {},
      _$data.containsKey('doGasSelection') ? l$doGasSelection : const {},
      _$data.containsKey('includeCommandResults')
          ? l$includeCommandResults
          : const {},
      _$data.containsKey('includeEffects') ? l$includeEffects : const {},
      _$data.containsKey('includeEvents') ? l$includeEvents : const {},
      _$data.containsKey('includeBalanceChanges')
          ? l$includeBalanceChanges
          : const {},
      _$data.containsKey('includeEffectsJson')
          ? l$includeEffectsJson
          : const {},
      _$data.containsKey('includeBcs') ? l$includeBcs : const {},
      _$data.containsKey('includeTransaction')
          ? l$includeTransaction
          : const {},
    ]);
  }
}

class Query$SimulateTransaction {
  Query$SimulateTransaction({required this.simulateTransaction});

  factory Query$SimulateTransaction.fromJson(Map<String, dynamic> json) {
    final l$simulateTransaction = json['simulateTransaction'];
    return Query$SimulateTransaction(
      simulateTransaction:
          Query$SimulateTransaction$simulateTransaction.fromJson(
            (l$simulateTransaction as Map<String, dynamic>),
          ),
    );
  }

  final Query$SimulateTransaction$simulateTransaction simulateTransaction;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$simulateTransaction = simulateTransaction;
    _resultData['simulateTransaction'] = l$simulateTransaction.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$simulateTransaction = simulateTransaction;
    return Object.hashAll([l$simulateTransaction]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$SimulateTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$simulateTransaction = simulateTransaction;
    final lOther$simulateTransaction = other.simulateTransaction;
    if (l$simulateTransaction != lOther$simulateTransaction) {
      return false;
    }
    return true;
  }
}

const documentNodeQuerySimulateTransaction = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'SimulateTransaction'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'tx')),
          type: NamedTypeNode(name: NameNode(value: 'JSON'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'checksEnabled')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'doGasSelection')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'includeCommandResults'),
          ),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEffects')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEvents')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'includeBalanceChanges'),
          ),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEffectsJson')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeBcs')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeTransaction')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'simulateTransaction'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'transaction'),
                value: VariableNode(name: NameNode(value: 'tx')),
              ),
              ArgumentNode(
                name: NameNode(value: 'checksEnabled'),
                value: VariableNode(name: NameNode(value: 'checksEnabled')),
              ),
              ArgumentNode(
                name: NameNode(value: 'doGasSelection'),
                value: VariableNode(name: NameNode(value: 'doGasSelection')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'effects'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'transaction'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'CoreTransactionFields'),
                              directives: [],
                            ),
                            FieldNode(
                              name: NameNode(value: 'effects'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'gasEffects'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: SelectionSetNode(
                                      selections: [
                                        FieldNode(
                                          name: NameNode(value: 'gasObject'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: SelectionSetNode(
                                            selections: [
                                              FieldNode(
                                                name: NameNode(
                                                  value: 'address',
                                                ),
                                                alias: null,
                                                arguments: [],
                                                directives: [],
                                                selectionSet: null,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'outputs'),
                  alias: null,
                  arguments: [],
                  directives: [
                    DirectiveNode(
                      name: NameNode(value: 'include'),
                      arguments: [
                        ArgumentNode(
                          name: NameNode(value: 'if'),
                          value: VariableNode(
                            name: NameNode(value: 'includeCommandResults'),
                          ),
                        ),
                      ],
                    ),
                  ],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'returnValues'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'value'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'bcs'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'mutatedReferences'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'value'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'bcs'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreTransactionFields,
    fragmentDefinitionCoreBalanceChangePage,
    fragmentDefinitionCoreEventPage,
  ],
);

class Query$SimulateTransaction$simulateTransaction {
  Query$SimulateTransaction$simulateTransaction({this.effects, this.outputs});

  factory Query$SimulateTransaction$simulateTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$effects = json['effects'];
    final l$outputs = json['outputs'];
    return Query$SimulateTransaction$simulateTransaction(
      effects: l$effects == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects.fromJson(
              (l$effects as Map<String, dynamic>),
            ),
      outputs: (l$outputs as List<dynamic>?)
          ?.map(
            (e) =>
                Query$SimulateTransaction$simulateTransaction$outputs.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
    );
  }

  final Query$SimulateTransaction$simulateTransaction$effects? effects;

  final List<Query$SimulateTransaction$simulateTransaction$outputs>? outputs;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$effects = effects;
    _resultData['effects'] = l$effects?.toJson();
    final l$outputs = outputs;
    _resultData['outputs'] = l$outputs?.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$effects = effects;
    final l$outputs = outputs;
    return Object.hashAll([
      l$effects,
      l$outputs == null ? null : Object.hashAll(l$outputs.map((v) => v)),
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$SimulateTransaction$simulateTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$effects = effects;
    final lOther$effects = other.effects;
    if (l$effects != lOther$effects) {
      return false;
    }
    final l$outputs = outputs;
    final lOther$outputs = other.outputs;
    if (l$outputs != null && lOther$outputs != null) {
      if (l$outputs.length != lOther$outputs.length) {
        return false;
      }
      for (int i = 0; i < l$outputs.length; i++) {
        final l$outputs$entry = l$outputs[i];
        final lOther$outputs$entry = lOther$outputs[i];
        if (l$outputs$entry != lOther$outputs$entry) {
          return false;
        }
      }
    } else if (l$outputs != lOther$outputs) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects {
  Query$SimulateTransaction$simulateTransaction$effects({this.transaction});

  factory Query$SimulateTransaction$simulateTransaction$effects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$transaction = json['transaction'];
    return Query$SimulateTransaction$simulateTransaction$effects(
      transaction: l$transaction == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects$transaction.fromJson(
              (l$transaction as Map<String, dynamic>),
            ),
    );
  }

  final Query$SimulateTransaction$simulateTransaction$effects$transaction?
  transaction;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transaction = transaction;
    _resultData['transaction'] = l$transaction?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transaction = transaction;
    return Object.hashAll([l$transaction]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$SimulateTransaction$simulateTransaction$effects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transaction = transaction;
    final lOther$transaction = other.transaction;
    if (l$transaction != lOther$transaction) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction
    implements Fragment$CoreTransactionFields {
  Query$SimulateTransaction$simulateTransaction$effects$transaction({
    required this.digest,
    this.sender,
    this.transactionBcs,
    this.transactionJson,
    required this.signatures,
    this.effects,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$digest = json['digest'];
    final l$sender = json['sender'];
    final l$transactionBcs = json['transactionBcs'];
    final l$transactionJson = json['transactionJson'];
    final l$signatures = json['signatures'];
    final l$effects = json['effects'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction(
      digest: (l$digest as String),
      sender: l$sender == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects$transaction$sender.fromJson(
              (l$sender as Map<String, dynamic>),
            ),
      transactionBcs: (l$transactionBcs as String?),
      transactionJson: (l$transactionJson as Map<String, dynamic>?),
      signatures: (l$signatures as List<dynamic>)
          .map(
            (e) =>
                Query$SimulateTransaction$simulateTransaction$effects$transaction$signatures.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      effects: l$effects == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects$transaction$effects.fromJson(
              (l$effects as Map<String, dynamic>),
            ),
    );
  }

  final String digest;

  final Query$SimulateTransaction$simulateTransaction$effects$transaction$sender?
  sender;

  final String? transactionBcs;

  final Map<String, dynamic>? transactionJson;

  final List<
    Query$SimulateTransaction$simulateTransaction$effects$transaction$signatures
  >
  signatures;

  final Query$SimulateTransaction$simulateTransaction$effects$transaction$effects?
  effects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$digest = digest;
    _resultData['digest'] = l$digest;
    final l$sender = sender;
    _resultData['sender'] = l$sender?.toJson();
    final l$transactionBcs = transactionBcs;
    _resultData['transactionBcs'] = l$transactionBcs;
    final l$transactionJson = transactionJson;
    _resultData['transactionJson'] = l$transactionJson;
    final l$signatures = signatures;
    _resultData['signatures'] = l$signatures.map((e) => e.toJson()).toList();
    final l$effects = effects;
    _resultData['effects'] = l$effects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$digest = digest;
    final l$sender = sender;
    final l$transactionBcs = transactionBcs;
    final l$transactionJson = transactionJson;
    final l$signatures = signatures;
    final l$effects = effects;
    return Object.hashAll([
      l$digest,
      l$sender,
      l$transactionBcs,
      l$transactionJson,
      Object.hashAll(l$signatures.map((v) => v)),
      l$effects,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    final l$sender = sender;
    final lOther$sender = other.sender;
    if (l$sender != lOther$sender) {
      return false;
    }
    final l$transactionBcs = transactionBcs;
    final lOther$transactionBcs = other.transactionBcs;
    if (l$transactionBcs != lOther$transactionBcs) {
      return false;
    }
    final l$transactionJson = transactionJson;
    final lOther$transactionJson = other.transactionJson;
    if (l$transactionJson != lOther$transactionJson) {
      return false;
    }
    final l$signatures = signatures;
    final lOther$signatures = other.signatures;
    if (l$signatures.length != lOther$signatures.length) {
      return false;
    }
    for (int i = 0; i < l$signatures.length; i++) {
      final l$signatures$entry = l$signatures[i];
      final lOther$signatures$entry = lOther$signatures[i];
      if (l$signatures$entry != lOther$signatures$entry) {
        return false;
      }
    }
    final l$effects = effects;
    final lOther$effects = other.effects;
    if (l$effects != lOther$effects) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction$sender
    implements Fragment$CoreTransactionFields$sender {
  Query$SimulateTransaction$simulateTransaction$effects$transaction$sender({
    required this.address,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction$sender.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction$sender(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction$sender ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction$signatures
    implements Fragment$CoreTransactionFields$signatures {
  Query$SimulateTransaction$simulateTransaction$effects$transaction$signatures({
    this.signatureBytes,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction$signatures.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$signatureBytes = json['signatureBytes'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction$signatures(
      signatureBytes: (l$signatureBytes as String?),
    );
  }

  final String? signatureBytes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$signatureBytes = signatureBytes;
    _resultData['signatureBytes'] = l$signatureBytes;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$signatureBytes = signatureBytes;
    return Object.hashAll([l$signatureBytes]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction$signatures ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$signatureBytes = signatureBytes;
    final lOther$signatureBytes = other.signatureBytes;
    if (l$signatureBytes != lOther$signatureBytes) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction$effects
    implements Fragment$CoreTransactionFields$effects {
  Query$SimulateTransaction$simulateTransaction$effects$transaction$effects({
    this.status,
    this.timestamp,
    this.checkpoint,
    this.epoch,
    this.executionError,
    this.effectsBcs,
    this.effectsJson,
    this.balanceChanges,
    this.events,
    this.gasEffects,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction$effects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$status = json['status'];
    final l$timestamp = json['timestamp'];
    final l$checkpoint = json['checkpoint'];
    final l$epoch = json['epoch'];
    final l$executionError = json['executionError'];
    final l$effectsBcs = json['effectsBcs'];
    final l$effectsJson = json['effectsJson'];
    final l$balanceChanges = json['balanceChanges'];
    final l$events = json['events'];
    final l$gasEffects = json['gasEffects'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction$effects(
      status: l$status == null
          ? null
          : fromJson$Enum$ExecutionStatus((l$status as String)),
      timestamp: (l$timestamp as String?),
      checkpoint: l$checkpoint == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$checkpoint.fromJson(
              (l$checkpoint as Map<String, dynamic>),
            ),
      epoch: l$epoch == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$epoch.fromJson(
              (l$epoch as Map<String, dynamic>),
            ),
      executionError: l$executionError == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError.fromJson(
              (l$executionError as Map<String, dynamic>),
            ),
      effectsBcs: (l$effectsBcs as String?),
      effectsJson: (l$effectsJson as Map<String, dynamic>?),
      balanceChanges: l$balanceChanges == null
          ? null
          : Fragment$CoreBalanceChangePage.fromJson(
              (l$balanceChanges as Map<String, dynamic>),
            ),
      events: l$events == null
          ? null
          : Fragment$CoreEventPage.fromJson((l$events as Map<String, dynamic>)),
      gasEffects: l$gasEffects == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects.fromJson(
              (l$gasEffects as Map<String, dynamic>),
            ),
    );
  }

  final Enum$ExecutionStatus? status;

  final String? timestamp;

  final Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$checkpoint?
  checkpoint;

  final Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$epoch?
  epoch;

  final Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError?
  executionError;

  final String? effectsBcs;

  final Map<String, dynamic>? effectsJson;

  final Fragment$CoreBalanceChangePage? balanceChanges;

  final Fragment$CoreEventPage? events;

  final Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects?
  gasEffects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$status = status;
    _resultData['status'] = l$status == null
        ? null
        : toJson$Enum$ExecutionStatus(l$status);
    final l$timestamp = timestamp;
    _resultData['timestamp'] = l$timestamp;
    final l$checkpoint = checkpoint;
    _resultData['checkpoint'] = l$checkpoint?.toJson();
    final l$epoch = epoch;
    _resultData['epoch'] = l$epoch?.toJson();
    final l$executionError = executionError;
    _resultData['executionError'] = l$executionError?.toJson();
    final l$effectsBcs = effectsBcs;
    _resultData['effectsBcs'] = l$effectsBcs;
    final l$effectsJson = effectsJson;
    _resultData['effectsJson'] = l$effectsJson;
    final l$balanceChanges = balanceChanges;
    _resultData['balanceChanges'] = l$balanceChanges?.toJson();
    final l$events = events;
    _resultData['events'] = l$events?.toJson();
    final l$gasEffects = gasEffects;
    _resultData['gasEffects'] = l$gasEffects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$status = status;
    final l$timestamp = timestamp;
    final l$checkpoint = checkpoint;
    final l$epoch = epoch;
    final l$executionError = executionError;
    final l$effectsBcs = effectsBcs;
    final l$effectsJson = effectsJson;
    final l$balanceChanges = balanceChanges;
    final l$events = events;
    final l$gasEffects = gasEffects;
    return Object.hashAll([
      l$status,
      l$timestamp,
      l$checkpoint,
      l$epoch,
      l$executionError,
      l$effectsBcs,
      l$effectsJson,
      l$balanceChanges,
      l$events,
      l$gasEffects,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction$effects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$timestamp = timestamp;
    final lOther$timestamp = other.timestamp;
    if (l$timestamp != lOther$timestamp) {
      return false;
    }
    final l$checkpoint = checkpoint;
    final lOther$checkpoint = other.checkpoint;
    if (l$checkpoint != lOther$checkpoint) {
      return false;
    }
    final l$epoch = epoch;
    final lOther$epoch = other.epoch;
    if (l$epoch != lOther$epoch) {
      return false;
    }
    final l$executionError = executionError;
    final lOther$executionError = other.executionError;
    if (l$executionError != lOther$executionError) {
      return false;
    }
    final l$effectsBcs = effectsBcs;
    final lOther$effectsBcs = other.effectsBcs;
    if (l$effectsBcs != lOther$effectsBcs) {
      return false;
    }
    final l$effectsJson = effectsJson;
    final lOther$effectsJson = other.effectsJson;
    if (l$effectsJson != lOther$effectsJson) {
      return false;
    }
    final l$balanceChanges = balanceChanges;
    final lOther$balanceChanges = other.balanceChanges;
    if (l$balanceChanges != lOther$balanceChanges) {
      return false;
    }
    final l$events = events;
    final lOther$events = other.events;
    if (l$events != lOther$events) {
      return false;
    }
    final l$gasEffects = gasEffects;
    final lOther$gasEffects = other.gasEffects;
    if (l$gasEffects != lOther$gasEffects) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$checkpoint
    implements Fragment$CoreTransactionFields$effects$checkpoint {
  Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$checkpoint({
    required this.sequenceNumber,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$checkpoint.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$sequenceNumber = json['sequenceNumber'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$checkpoint(
      sequenceNumber: (l$sequenceNumber as int),
    );
  }

  final int sequenceNumber;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sequenceNumber = sequenceNumber;
    _resultData['sequenceNumber'] = l$sequenceNumber;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sequenceNumber = sequenceNumber;
    return Object.hashAll([l$sequenceNumber]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$checkpoint ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sequenceNumber = sequenceNumber;
    final lOther$sequenceNumber = other.sequenceNumber;
    if (l$sequenceNumber != lOther$sequenceNumber) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$epoch
    implements Fragment$CoreTransactionFields$effects$epoch {
  Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$epoch({
    required this.epochId,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$epoch.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$epochId = json['epochId'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$epoch(
      epochId: (l$epochId as int),
    );
  }

  final int epochId;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$epochId = epochId;
    _resultData['epochId'] = l$epochId;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$epochId = epochId;
    return Object.hashAll([l$epochId]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$epoch ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$epochId = epochId;
    final lOther$epochId = other.epochId;
    if (l$epochId != lOther$epochId) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError
    implements Fragment$CoreTransactionFields$effects$executionError {
  Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError({
    required this.message,
    this.abortCode,
    this.sourceLineNumber,
    this.instructionOffset,
    this.identifier,
    this.constant,
    this.module,
    this.function,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$abortCode = json['abortCode'];
    final l$sourceLineNumber = json['sourceLineNumber'];
    final l$instructionOffset = json['instructionOffset'];
    final l$identifier = json['identifier'];
    final l$constant = json['constant'];
    final l$module = json['module'];
    final l$function = json['function'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError(
      message: (l$message as String),
      abortCode: (l$abortCode as String?),
      sourceLineNumber: (l$sourceLineNumber as int?),
      instructionOffset: (l$instructionOffset as int?),
      identifier: (l$identifier as String?),
      constant: (l$constant as String?),
      module: l$module == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module.fromJson(
              (l$module as Map<String, dynamic>),
            ),
      function: l$function == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$function.fromJson(
              (l$function as Map<String, dynamic>),
            ),
    );
  }

  final String message;

  final String? abortCode;

  final int? sourceLineNumber;

  final int? instructionOffset;

  final String? identifier;

  final String? constant;

  final Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module?
  module;

  final Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$function?
  function;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$message = message;
    _resultData['message'] = l$message;
    final l$abortCode = abortCode;
    _resultData['abortCode'] = l$abortCode;
    final l$sourceLineNumber = sourceLineNumber;
    _resultData['sourceLineNumber'] = l$sourceLineNumber;
    final l$instructionOffset = instructionOffset;
    _resultData['instructionOffset'] = l$instructionOffset;
    final l$identifier = identifier;
    _resultData['identifier'] = l$identifier;
    final l$constant = constant;
    _resultData['constant'] = l$constant;
    final l$module = module;
    _resultData['module'] = l$module?.toJson();
    final l$function = function;
    _resultData['function'] = l$function?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$abortCode = abortCode;
    final l$sourceLineNumber = sourceLineNumber;
    final l$instructionOffset = instructionOffset;
    final l$identifier = identifier;
    final l$constant = constant;
    final l$module = module;
    final l$function = function;
    return Object.hashAll([
      l$message,
      l$abortCode,
      l$sourceLineNumber,
      l$instructionOffset,
      l$identifier,
      l$constant,
      l$module,
      l$function,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$abortCode = abortCode;
    final lOther$abortCode = other.abortCode;
    if (l$abortCode != lOther$abortCode) {
      return false;
    }
    final l$sourceLineNumber = sourceLineNumber;
    final lOther$sourceLineNumber = other.sourceLineNumber;
    if (l$sourceLineNumber != lOther$sourceLineNumber) {
      return false;
    }
    final l$instructionOffset = instructionOffset;
    final lOther$instructionOffset = other.instructionOffset;
    if (l$instructionOffset != lOther$instructionOffset) {
      return false;
    }
    final l$identifier = identifier;
    final lOther$identifier = other.identifier;
    if (l$identifier != lOther$identifier) {
      return false;
    }
    final l$constant = constant;
    final lOther$constant = other.constant;
    if (l$constant != lOther$constant) {
      return false;
    }
    final l$module = module;
    final lOther$module = other.module;
    if (l$module != lOther$module) {
      return false;
    }
    final l$function = function;
    final lOther$function = other.function;
    if (l$function != lOther$function) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module
    implements Fragment$CoreTransactionFields$effects$executionError$module {
  Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module({
    required this.name,
    this.package,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$package = json['package'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module(
      name: (l$name as String),
      package: l$package == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package.fromJson(
              (l$package as Map<String, dynamic>),
            ),
    );
  }

  final String name;

  final Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package?
  package;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$package = package;
    _resultData['package'] = l$package?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$package = package;
    return Object.hashAll([l$name, l$package]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$package = package;
    final lOther$package = other.package;
    if (l$package != lOther$package) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package
    implements
        Fragment$CoreTransactionFields$effects$executionError$module$package {
  Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package({
    required this.address,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$function
    implements Fragment$CoreTransactionFields$effects$executionError$function {
  Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$function({
    required this.name,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$function.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$function(
      name: (l$name as String),
    );
  }

  final String name;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    return Object.hashAll([l$name]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$executionError$function ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects {
  Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects({
    this.gasObject,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$gasObject = json['gasObject'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects(
      gasObject: l$gasObject == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects$gasObject.fromJson(
              (l$gasObject as Map<String, dynamic>),
            ),
    );
  }

  final Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects$gasObject?
  gasObject;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$gasObject = gasObject;
    _resultData['gasObject'] = l$gasObject?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$gasObject = gasObject;
    return Object.hashAll([l$gasObject]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$gasObject = gasObject;
    final lOther$gasObject = other.gasObject;
    if (l$gasObject != lOther$gasObject) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects$gasObject {
  Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects$gasObject({
    required this.address,
  });

  factory Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects$gasObject.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects$gasObject(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$effects$transaction$effects$gasEffects$gasObject ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$outputs {
  Query$SimulateTransaction$simulateTransaction$outputs({
    this.returnValues,
    this.mutatedReferences,
  });

  factory Query$SimulateTransaction$simulateTransaction$outputs.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$returnValues = json['returnValues'];
    final l$mutatedReferences = json['mutatedReferences'];
    return Query$SimulateTransaction$simulateTransaction$outputs(
      returnValues: (l$returnValues as List<dynamic>?)
          ?.map(
            (e) =>
                Query$SimulateTransaction$simulateTransaction$outputs$returnValues.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      mutatedReferences: (l$mutatedReferences as List<dynamic>?)
          ?.map(
            (e) =>
                Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
    );
  }

  final List<
    Query$SimulateTransaction$simulateTransaction$outputs$returnValues
  >?
  returnValues;

  final List<
    Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences
  >?
  mutatedReferences;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$returnValues = returnValues;
    _resultData['returnValues'] = l$returnValues
        ?.map((e) => e.toJson())
        .toList();
    final l$mutatedReferences = mutatedReferences;
    _resultData['mutatedReferences'] = l$mutatedReferences
        ?.map((e) => e.toJson())
        .toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$returnValues = returnValues;
    final l$mutatedReferences = mutatedReferences;
    return Object.hashAll([
      l$returnValues == null
          ? null
          : Object.hashAll(l$returnValues.map((v) => v)),
      l$mutatedReferences == null
          ? null
          : Object.hashAll(l$mutatedReferences.map((v) => v)),
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$SimulateTransaction$simulateTransaction$outputs ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$returnValues = returnValues;
    final lOther$returnValues = other.returnValues;
    if (l$returnValues != null && lOther$returnValues != null) {
      if (l$returnValues.length != lOther$returnValues.length) {
        return false;
      }
      for (int i = 0; i < l$returnValues.length; i++) {
        final l$returnValues$entry = l$returnValues[i];
        final lOther$returnValues$entry = lOther$returnValues[i];
        if (l$returnValues$entry != lOther$returnValues$entry) {
          return false;
        }
      }
    } else if (l$returnValues != lOther$returnValues) {
      return false;
    }
    final l$mutatedReferences = mutatedReferences;
    final lOther$mutatedReferences = other.mutatedReferences;
    if (l$mutatedReferences != null && lOther$mutatedReferences != null) {
      if (l$mutatedReferences.length != lOther$mutatedReferences.length) {
        return false;
      }
      for (int i = 0; i < l$mutatedReferences.length; i++) {
        final l$mutatedReferences$entry = l$mutatedReferences[i];
        final lOther$mutatedReferences$entry = lOther$mutatedReferences[i];
        if (l$mutatedReferences$entry != lOther$mutatedReferences$entry) {
          return false;
        }
      }
    } else if (l$mutatedReferences != lOther$mutatedReferences) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$outputs$returnValues {
  Query$SimulateTransaction$simulateTransaction$outputs$returnValues({
    this.value,
  });

  factory Query$SimulateTransaction$simulateTransaction$outputs$returnValues.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$value = json['value'];
    return Query$SimulateTransaction$simulateTransaction$outputs$returnValues(
      value: l$value == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$outputs$returnValues$value.fromJson(
              (l$value as Map<String, dynamic>),
            ),
    );
  }

  final Query$SimulateTransaction$simulateTransaction$outputs$returnValues$value?
  value;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$value = value;
    _resultData['value'] = l$value?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$value = value;
    return Object.hashAll([l$value]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$outputs$returnValues ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$outputs$returnValues$value {
  Query$SimulateTransaction$simulateTransaction$outputs$returnValues$value({
    this.bcs,
  });

  factory Query$SimulateTransaction$simulateTransaction$outputs$returnValues$value.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$bcs = json['bcs'];
    return Query$SimulateTransaction$simulateTransaction$outputs$returnValues$value(
      bcs: (l$bcs as String?),
    );
  }

  final String? bcs;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$bcs = bcs;
    _resultData['bcs'] = l$bcs;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$bcs = bcs;
    return Object.hashAll([l$bcs]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$outputs$returnValues$value ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$bcs = bcs;
    final lOther$bcs = other.bcs;
    if (l$bcs != lOther$bcs) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences {
  Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences({
    this.value,
  });

  factory Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$value = json['value'];
    return Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences(
      value: l$value == null
          ? null
          : Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences$value.fromJson(
              (l$value as Map<String, dynamic>),
            ),
    );
  }

  final Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences$value?
  value;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$value = value;
    _resultData['value'] = l$value?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$value = value;
    return Object.hashAll([l$value]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
      return false;
    }
    return true;
  }
}

class Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences$value {
  Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences$value({
    this.bcs,
  });

  factory Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences$value.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$bcs = json['bcs'];
    return Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences$value(
      bcs: (l$bcs as String?),
    );
  }

  final String? bcs;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$bcs = bcs;
    _resultData['bcs'] = l$bcs;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$bcs = bcs;
    return Object.hashAll([l$bcs]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$SimulateTransaction$simulateTransaction$outputs$mutatedReferences$value ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$bcs = bcs;
    final lOther$bcs = other.bcs;
    if (l$bcs != lOther$bcs) {
      return false;
    }
    return true;
  }
}

class Variables$Query$GetCoinMetadata {
  factory Variables$Query$GetCoinMetadata({required String coinType}) =>
      Variables$Query$GetCoinMetadata._({r'coinType': coinType});

  Variables$Query$GetCoinMetadata._(this._$data);

  factory Variables$Query$GetCoinMetadata.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$coinType = data['coinType'];
    result$data['coinType'] = (l$coinType as String);
    return Variables$Query$GetCoinMetadata._(result$data);
  }

  Map<String, dynamic> _$data;

  String get coinType => (_$data['coinType'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$coinType = coinType;
    result$data['coinType'] = l$coinType;
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetCoinMetadata ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$coinType = coinType;
    final lOther$coinType = other.coinType;
    if (l$coinType != lOther$coinType) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$coinType = coinType;
    return Object.hashAll([l$coinType]);
  }
}

class Query$GetCoinMetadata {
  Query$GetCoinMetadata({this.coinMetadata});

  factory Query$GetCoinMetadata.fromJson(Map<String, dynamic> json) {
    final l$coinMetadata = json['coinMetadata'];
    return Query$GetCoinMetadata(
      coinMetadata: l$coinMetadata == null
          ? null
          : Query$GetCoinMetadata$coinMetadata.fromJson(
              (l$coinMetadata as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetCoinMetadata$coinMetadata? coinMetadata;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$coinMetadata = coinMetadata;
    _resultData['coinMetadata'] = l$coinMetadata?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$coinMetadata = coinMetadata;
    return Object.hashAll([l$coinMetadata]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetCoinMetadata || runtimeType != other.runtimeType) {
      return false;
    }
    final l$coinMetadata = coinMetadata;
    final lOther$coinMetadata = other.coinMetadata;
    if (l$coinMetadata != lOther$coinMetadata) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetCoinMetadata = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetCoinMetadata'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'coinType')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'coinMetadata'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'coinType'),
                value: VariableNode(name: NameNode(value: 'coinType')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'address'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'decimals'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'name'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'symbol'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'description'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'iconUrl'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$GetCoinMetadata$coinMetadata {
  Query$GetCoinMetadata$coinMetadata({
    required this.address,
    this.decimals,
    this.name,
    this.symbol,
    this.description,
    this.iconUrl,
  });

  factory Query$GetCoinMetadata$coinMetadata.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$decimals = json['decimals'];
    final l$name = json['name'];
    final l$symbol = json['symbol'];
    final l$description = json['description'];
    final l$iconUrl = json['iconUrl'];
    return Query$GetCoinMetadata$coinMetadata(
      address: (l$address as String),
      decimals: (l$decimals as int?),
      name: (l$name as String?),
      symbol: (l$symbol as String?),
      description: (l$description as String?),
      iconUrl: (l$iconUrl as String?),
    );
  }

  final String address;

  final int? decimals;

  final String? name;

  final String? symbol;

  final String? description;

  final String? iconUrl;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$decimals = decimals;
    _resultData['decimals'] = l$decimals;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$symbol = symbol;
    _resultData['symbol'] = l$symbol;
    final l$description = description;
    _resultData['description'] = l$description;
    final l$iconUrl = iconUrl;
    _resultData['iconUrl'] = l$iconUrl;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$decimals = decimals;
    final l$name = name;
    final l$symbol = symbol;
    final l$description = description;
    final l$iconUrl = iconUrl;
    return Object.hashAll([
      l$address,
      l$decimals,
      l$name,
      l$symbol,
      l$description,
      l$iconUrl,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetCoinMetadata$coinMetadata ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$decimals = decimals;
    final lOther$decimals = other.decimals;
    if (l$decimals != lOther$decimals) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$symbol = symbol;
    final lOther$symbol = other.symbol;
    if (l$symbol != lOther$symbol) {
      return false;
    }
    final l$description = description;
    final lOther$description = other.description;
    if (l$description != lOther$description) {
      return false;
    }
    final l$iconUrl = iconUrl;
    final lOther$iconUrl = other.iconUrl;
    if (l$iconUrl != lOther$iconUrl) {
      return false;
    }
    return true;
  }
}

class Query$GetEpoch {
  Query$GetEpoch({this.epoch});

  factory Query$GetEpoch.fromJson(Map<String, dynamic> json) {
    final l$epoch = json['epoch'];
    return Query$GetEpoch(
      epoch: l$epoch == null
          ? null
          : Query$GetEpoch$epoch.fromJson((l$epoch as Map<String, dynamic>)),
    );
  }

  final Query$GetEpoch$epoch? epoch;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$epoch = epoch;
    _resultData['epoch'] = l$epoch?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$epoch = epoch;
    return Object.hashAll([l$epoch]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetEpoch || runtimeType != other.runtimeType) {
      return false;
    }
    final l$epoch = epoch;
    final lOther$epoch = other.epoch;
    if (l$epoch != lOther$epoch) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetEpoch = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetEpoch'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'epoch'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'epochId'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'referenceGasPrice'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'startTimestamp'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$GetEpoch$epoch {
  Query$GetEpoch$epoch({
    required this.epochId,
    this.referenceGasPrice,
    this.startTimestamp,
  });

  factory Query$GetEpoch$epoch.fromJson(Map<String, dynamic> json) {
    final l$epochId = json['epochId'];
    final l$referenceGasPrice = json['referenceGasPrice'];
    final l$startTimestamp = json['startTimestamp'];
    return Query$GetEpoch$epoch(
      epochId: (l$epochId as int),
      referenceGasPrice: (l$referenceGasPrice as String?),
      startTimestamp: (l$startTimestamp as String?),
    );
  }

  final int epochId;

  final String? referenceGasPrice;

  final String? startTimestamp;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$epochId = epochId;
    _resultData['epochId'] = l$epochId;
    final l$referenceGasPrice = referenceGasPrice;
    _resultData['referenceGasPrice'] = l$referenceGasPrice;
    final l$startTimestamp = startTimestamp;
    _resultData['startTimestamp'] = l$startTimestamp;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$epochId = epochId;
    final l$referenceGasPrice = referenceGasPrice;
    final l$startTimestamp = startTimestamp;
    return Object.hashAll([l$epochId, l$referenceGasPrice, l$startTimestamp]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetEpoch$epoch || runtimeType != other.runtimeType) {
      return false;
    }
    final l$epochId = epochId;
    final lOther$epochId = other.epochId;
    if (l$epochId != lOther$epochId) {
      return false;
    }
    final l$referenceGasPrice = referenceGasPrice;
    final lOther$referenceGasPrice = other.referenceGasPrice;
    if (l$referenceGasPrice != lOther$referenceGasPrice) {
      return false;
    }
    final l$startTimestamp = startTimestamp;
    final lOther$startTimestamp = other.startTimestamp;
    if (l$startTimestamp != lOther$startTimestamp) {
      return false;
    }
    return true;
  }
}

class Variables$Query$GetDynamicFields {
  factory Variables$Query$GetDynamicFields({
    required String parentId,
    int? first,
    String? after,
    bool? includeValue,
  }) => Variables$Query$GetDynamicFields._({
    r'parentId': parentId,
    if (first != null) r'first': first,
    if (after != null) r'after': after,
    if (includeValue != null) r'includeValue': includeValue,
  });

  Variables$Query$GetDynamicFields._(this._$data);

  factory Variables$Query$GetDynamicFields.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$parentId = data['parentId'];
    result$data['parentId'] = (l$parentId as String);
    if (data.containsKey('first')) {
      final l$first = data['first'];
      result$data['first'] = (l$first as int?);
    }
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    if (data.containsKey('includeValue')) {
      final l$includeValue = data['includeValue'];
      result$data['includeValue'] = (l$includeValue as bool?);
    }
    return Variables$Query$GetDynamicFields._(result$data);
  }

  Map<String, dynamic> _$data;

  String get parentId => (_$data['parentId'] as String);

  int? get first => (_$data['first'] as int?);

  String? get after => (_$data['after'] as String?);

  bool? get includeValue => (_$data['includeValue'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$parentId = parentId;
    result$data['parentId'] = l$parentId;
    if (_$data.containsKey('first')) {
      final l$first = first;
      result$data['first'] = l$first;
    }
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    if (_$data.containsKey('includeValue')) {
      final l$includeValue = includeValue;
      result$data['includeValue'] = l$includeValue;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetDynamicFields ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$parentId = parentId;
    final lOther$parentId = other.parentId;
    if (l$parentId != lOther$parentId) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (_$data.containsKey('first') != other._$data.containsKey('first')) {
      return false;
    }
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    final l$includeValue = includeValue;
    final lOther$includeValue = other.includeValue;
    if (_$data.containsKey('includeValue') !=
        other._$data.containsKey('includeValue')) {
      return false;
    }
    if (l$includeValue != lOther$includeValue) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$parentId = parentId;
    final l$first = first;
    final l$after = after;
    final l$includeValue = includeValue;
    return Object.hashAll([
      l$parentId,
      _$data.containsKey('first') ? l$first : const {},
      _$data.containsKey('after') ? l$after : const {},
      _$data.containsKey('includeValue') ? l$includeValue : const {},
    ]);
  }
}

class Query$GetDynamicFields {
  Query$GetDynamicFields({this.address});

  factory Query$GetDynamicFields.fromJson(Map<String, dynamic> json) {
    final l$address = json['address'];
    return Query$GetDynamicFields(
      address: l$address == null
          ? null
          : Query$GetDynamicFields$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetDynamicFields$address? address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDynamicFields || runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetDynamicFields = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetDynamicFields'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'parentId')),
          type: NamedTypeNode(
            name: NameNode(value: 'SuiAddress'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeValue')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'address'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'address'),
                value: VariableNode(name: NameNode(value: 'parentId')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'dynamicFields'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'first'),
                      value: VariableNode(name: NameNode(value: 'first')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'after'),
                      value: VariableNode(name: NameNode(value: 'after')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'pageInfo'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'hasNextPage'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'endCursor'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'nodes'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'address'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'name'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'type'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: SelectionSetNode(
                                      selections: [
                                        FieldNode(
                                          name: NameNode(value: 'repr'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: null,
                                        ),
                                      ],
                                    ),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'bcs'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                ],
                              ),
                            ),
                            FieldNode(
                              name: NameNode(value: 'value'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: '__typename'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                  InlineFragmentNode(
                                    typeCondition: TypeConditionNode(
                                      on: NamedTypeNode(
                                        name: NameNode(value: 'MoveObject'),
                                        isNonNull: false,
                                      ),
                                    ),
                                    directives: [],
                                    selectionSet: SelectionSetNode(
                                      selections: [
                                        FieldNode(
                                          name: NameNode(value: 'address'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: null,
                                        ),
                                        FieldNode(
                                          name: NameNode(value: 'contents'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: SelectionSetNode(
                                            selections: [
                                              FieldNode(
                                                name: NameNode(value: 'type'),
                                                alias: null,
                                                arguments: [],
                                                directives: [],
                                                selectionSet: SelectionSetNode(
                                                  selections: [
                                                    FieldNode(
                                                      name: NameNode(
                                                        value: 'repr',
                                                      ),
                                                      alias: null,
                                                      arguments: [],
                                                      directives: [],
                                                      selectionSet: null,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              FieldNode(
                                                name: NameNode(value: 'bcs'),
                                                alias: null,
                                                arguments: [],
                                                directives: [
                                                  DirectiveNode(
                                                    name: NameNode(
                                                      value: 'include',
                                                    ),
                                                    arguments: [
                                                      ArgumentNode(
                                                        name: NameNode(
                                                          value: 'if',
                                                        ),
                                                        value: VariableNode(
                                                          name: NameNode(
                                                            value:
                                                                'includeValue',
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                                selectionSet: null,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  InlineFragmentNode(
                                    typeCondition: TypeConditionNode(
                                      on: NamedTypeNode(
                                        name: NameNode(value: 'MoveValue'),
                                        isNonNull: false,
                                      ),
                                    ),
                                    directives: [],
                                    selectionSet: SelectionSetNode(
                                      selections: [
                                        FieldNode(
                                          name: NameNode(value: 'type'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: SelectionSetNode(
                                            selections: [
                                              FieldNode(
                                                name: NameNode(value: 'repr'),
                                                alias: null,
                                                arguments: [],
                                                directives: [],
                                                selectionSet: null,
                                              ),
                                            ],
                                          ),
                                        ),
                                        FieldNode(
                                          name: NameNode(value: 'bcs'),
                                          alias: null,
                                          arguments: [],
                                          directives: [
                                            DirectiveNode(
                                              name: NameNode(value: 'include'),
                                              arguments: [
                                                ArgumentNode(
                                                  name: NameNode(value: 'if'),
                                                  value: VariableNode(
                                                    name: NameNode(
                                                      value: 'includeValue',
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                          selectionSet: null,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$GetDynamicFields$address {
  Query$GetDynamicFields$address({this.dynamicFields});

  factory Query$GetDynamicFields$address.fromJson(Map<String, dynamic> json) {
    final l$dynamicFields = json['dynamicFields'];
    return Query$GetDynamicFields$address(
      dynamicFields: l$dynamicFields == null
          ? null
          : Query$GetDynamicFields$address$dynamicFields.fromJson(
              (l$dynamicFields as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetDynamicFields$address$dynamicFields? dynamicFields;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$dynamicFields = dynamicFields;
    _resultData['dynamicFields'] = l$dynamicFields?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$dynamicFields = dynamicFields;
    return Object.hashAll([l$dynamicFields]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDynamicFields$address ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$dynamicFields = dynamicFields;
    final lOther$dynamicFields = other.dynamicFields;
    if (l$dynamicFields != lOther$dynamicFields) {
      return false;
    }
    return true;
  }
}

class Query$GetDynamicFields$address$dynamicFields {
  Query$GetDynamicFields$address$dynamicFields({
    required this.pageInfo,
    required this.nodes,
  });

  factory Query$GetDynamicFields$address$dynamicFields.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Query$GetDynamicFields$address$dynamicFields(
      pageInfo: Query$GetDynamicFields$address$dynamicFields$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) => Query$GetDynamicFields$address$dynamicFields$nodes.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Query$GetDynamicFields$address$dynamicFields$pageInfo pageInfo;

  final List<Query$GetDynamicFields$address$dynamicFields$nodes> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDynamicFields$address$dynamicFields ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$GetDynamicFields$address$dynamicFields$pageInfo {
  Query$GetDynamicFields$address$dynamicFields$pageInfo({
    required this.hasNextPage,
    this.endCursor,
  });

  factory Query$GetDynamicFields$address$dynamicFields$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    final l$endCursor = json['endCursor'];
    return Query$GetDynamicFields$address$dynamicFields$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$endCursor = endCursor;
    return Object.hashAll([l$hasNextPage, l$endCursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDynamicFields$address$dynamicFields$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Query$GetDynamicFields$address$dynamicFields$nodes {
  Query$GetDynamicFields$address$dynamicFields$nodes({
    required this.address,
    this.name,
    this.value,
  });

  factory Query$GetDynamicFields$address$dynamicFields$nodes.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$name = json['name'];
    final l$value = json['value'];
    return Query$GetDynamicFields$address$dynamicFields$nodes(
      address: (l$address as String),
      name: l$name == null
          ? null
          : Query$GetDynamicFields$address$dynamicFields$nodes$name.fromJson(
              (l$name as Map<String, dynamic>),
            ),
      value: l$value == null
          ? null
          : Query$GetDynamicFields$address$dynamicFields$nodes$value.fromJson(
              (l$value as Map<String, dynamic>),
            ),
    );
  }

  final String address;

  final Query$GetDynamicFields$address$dynamicFields$nodes$name? name;

  final Query$GetDynamicFields$address$dynamicFields$nodes$value? value;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$name = name;
    _resultData['name'] = l$name?.toJson();
    final l$value = value;
    _resultData['value'] = l$value?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$name = name;
    final l$value = value;
    return Object.hashAll([l$address, l$name, l$value]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDynamicFields$address$dynamicFields$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
      return false;
    }
    return true;
  }
}

class Query$GetDynamicFields$address$dynamicFields$nodes$name {
  Query$GetDynamicFields$address$dynamicFields$nodes$name({
    this.type,
    this.bcs,
  });

  factory Query$GetDynamicFields$address$dynamicFields$nodes$name.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$type = json['type'];
    final l$bcs = json['bcs'];
    return Query$GetDynamicFields$address$dynamicFields$nodes$name(
      type: l$type == null
          ? null
          : Query$GetDynamicFields$address$dynamicFields$nodes$name$type.fromJson(
              (l$type as Map<String, dynamic>),
            ),
      bcs: (l$bcs as String?),
    );
  }

  final Query$GetDynamicFields$address$dynamicFields$nodes$name$type? type;

  final String? bcs;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$type = type;
    _resultData['type'] = l$type?.toJson();
    final l$bcs = bcs;
    _resultData['bcs'] = l$bcs;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$type = type;
    final l$bcs = bcs;
    return Object.hashAll([l$type, l$bcs]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDynamicFields$address$dynamicFields$nodes$name ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$bcs = bcs;
    final lOther$bcs = other.bcs;
    if (l$bcs != lOther$bcs) {
      return false;
    }
    return true;
  }
}

class Query$GetDynamicFields$address$dynamicFields$nodes$name$type {
  Query$GetDynamicFields$address$dynamicFields$nodes$name$type({
    required this.repr,
  });

  factory Query$GetDynamicFields$address$dynamicFields$nodes$name$type.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$repr = json['repr'];
    return Query$GetDynamicFields$address$dynamicFields$nodes$name$type(
      repr: (l$repr as String),
    );
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetDynamicFields$address$dynamicFields$nodes$name$type ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Query$GetDynamicFields$address$dynamicFields$nodes$value {
  Query$GetDynamicFields$address$dynamicFields$nodes$value({
    required this.$__typename,
  });

  factory Query$GetDynamicFields$address$dynamicFields$nodes$value.fromJson(
    Map<String, dynamic> json,
  ) {
    switch (json["__typename"] as String) {
      case "MoveObject":
        return Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject.fromJson(
          json,
        );

      case "MoveValue":
        return Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue.fromJson(
          json,
        );

      default:
        final l$$__typename = json['__typename'];
        return Query$GetDynamicFields$address$dynamicFields$nodes$value(
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDynamicFields$address$dynamicFields$nodes$value ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetDynamicFields$address$dynamicFields$nodes$value
    on Query$GetDynamicFields$address$dynamicFields$nodes$value {
  _T when<_T>({
    required _T Function(
      Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject,
    )
    moveObject,
    required _T Function(
      Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue,
    )
    moveValue,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MoveObject":
        return moveObject(
          this
              as Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject,
        );

      case "MoveValue":
        return moveValue(
          this
              as Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue,
        );

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
      Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject,
    )?
    moveObject,
    _T Function(
      Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue,
    )?
    moveValue,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MoveObject":
        if (moveObject != null) {
          return moveObject(
            this
                as Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject,
          );
        } else {
          return orElse();
        }

      case "MoveValue":
        if (moveValue != null) {
          return moveValue(
            this
                as Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue,
          );
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

class Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject
    implements Query$GetDynamicFields$address$dynamicFields$nodes$value {
  Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject({
    required this.address,
    this.contents,
    this.$__typename = 'MoveObject',
  });

  factory Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$contents = json['contents'];
    final l$$__typename = json['__typename'];
    return Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject(
      address: (l$address as String),
      contents: l$contents == null
          ? null
          : Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents.fromJson(
              (l$contents as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final String address;

  final Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents?
  contents;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$contents = contents;
    _resultData['contents'] = l$contents?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$contents = contents;
    final l$$__typename = $__typename;
    return Object.hashAll([l$address, l$contents, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$contents = contents;
    final lOther$contents = other.contents;
    if (l$contents != lOther$contents) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents {
  Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents({
    this.type,
    this.bcs,
  });

  factory Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$type = json['type'];
    final l$bcs = json['bcs'];
    return Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents(
      type: l$type == null
          ? null
          : Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents$type.fromJson(
              (l$type as Map<String, dynamic>),
            ),
      bcs: (l$bcs as String?),
    );
  }

  final Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents$type?
  type;

  final String? bcs;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$type = type;
    _resultData['type'] = l$type?.toJson();
    final l$bcs = bcs;
    _resultData['bcs'] = l$bcs;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$type = type;
    final l$bcs = bcs;
    return Object.hashAll([l$type, l$bcs]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$bcs = bcs;
    final lOther$bcs = other.bcs;
    if (l$bcs != lOther$bcs) {
      return false;
    }
    return true;
  }
}

class Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents$type {
  Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents$type({
    required this.repr,
  });

  factory Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents$type.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$repr = json['repr'];
    return Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents$type(
      repr: (l$repr as String),
    );
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject$contents$type ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue
    implements Query$GetDynamicFields$address$dynamicFields$nodes$value {
  Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue({
    this.type,
    this.bcs,
    this.$__typename = 'MoveValue',
  });

  factory Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$type = json['type'];
    final l$bcs = json['bcs'];
    final l$$__typename = json['__typename'];
    return Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue(
      type: l$type == null
          ? null
          : Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue$type.fromJson(
              (l$type as Map<String, dynamic>),
            ),
      bcs: (l$bcs as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue$type?
  type;

  final String? bcs;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$type = type;
    _resultData['type'] = l$type?.toJson();
    final l$bcs = bcs;
    _resultData['bcs'] = l$bcs;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$type = type;
    final l$bcs = bcs;
    final l$$__typename = $__typename;
    return Object.hashAll([l$type, l$bcs, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$bcs = bcs;
    final lOther$bcs = other.bcs;
    if (l$bcs != lOther$bcs) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

class Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue$type {
  Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue$type({
    required this.repr,
  });

  factory Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue$type.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$repr = json['repr'];
    return Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue$type(
      repr: (l$repr as String),
    );
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue$type ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Variables$Query$GetOwnedObjects {
  factory Variables$Query$GetOwnedObjects({
    required String address,
    String? type,
    int? first,
    String? after,
    bool? includeContent,
    bool? includePreviousTransaction,
    bool? includeObjectBcs,
    bool? includeDisplay,
  }) => Variables$Query$GetOwnedObjects._({
    r'address': address,
    if (type != null) r'type': type,
    if (first != null) r'first': first,
    if (after != null) r'after': after,
    if (includeContent != null) r'includeContent': includeContent,
    if (includePreviousTransaction != null)
      r'includePreviousTransaction': includePreviousTransaction,
    if (includeObjectBcs != null) r'includeObjectBcs': includeObjectBcs,
    if (includeDisplay != null) r'includeDisplay': includeDisplay,
  });

  Variables$Query$GetOwnedObjects._(this._$data);

  factory Variables$Query$GetOwnedObjects.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$address = data['address'];
    result$data['address'] = (l$address as String);
    if (data.containsKey('type')) {
      final l$type = data['type'];
      result$data['type'] = (l$type as String?);
    }
    if (data.containsKey('first')) {
      final l$first = data['first'];
      result$data['first'] = (l$first as int?);
    }
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    if (data.containsKey('includeContent')) {
      final l$includeContent = data['includeContent'];
      result$data['includeContent'] = (l$includeContent as bool?);
    }
    if (data.containsKey('includePreviousTransaction')) {
      final l$includePreviousTransaction = data['includePreviousTransaction'];
      result$data['includePreviousTransaction'] =
          (l$includePreviousTransaction as bool?);
    }
    if (data.containsKey('includeObjectBcs')) {
      final l$includeObjectBcs = data['includeObjectBcs'];
      result$data['includeObjectBcs'] = (l$includeObjectBcs as bool?);
    }
    if (data.containsKey('includeDisplay')) {
      final l$includeDisplay = data['includeDisplay'];
      result$data['includeDisplay'] = (l$includeDisplay as bool?);
    }
    return Variables$Query$GetOwnedObjects._(result$data);
  }

  Map<String, dynamic> _$data;

  String get address => (_$data['address'] as String);

  String? get type => (_$data['type'] as String?);

  int? get first => (_$data['first'] as int?);

  String? get after => (_$data['after'] as String?);

  bool? get includeContent => (_$data['includeContent'] as bool?);

  bool? get includePreviousTransaction =>
      (_$data['includePreviousTransaction'] as bool?);

  bool? get includeObjectBcs => (_$data['includeObjectBcs'] as bool?);

  bool? get includeDisplay => (_$data['includeDisplay'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$address = address;
    result$data['address'] = l$address;
    if (_$data.containsKey('type')) {
      final l$type = type;
      result$data['type'] = l$type;
    }
    if (_$data.containsKey('first')) {
      final l$first = first;
      result$data['first'] = l$first;
    }
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    if (_$data.containsKey('includeContent')) {
      final l$includeContent = includeContent;
      result$data['includeContent'] = l$includeContent;
    }
    if (_$data.containsKey('includePreviousTransaction')) {
      final l$includePreviousTransaction = includePreviousTransaction;
      result$data['includePreviousTransaction'] = l$includePreviousTransaction;
    }
    if (_$data.containsKey('includeObjectBcs')) {
      final l$includeObjectBcs = includeObjectBcs;
      result$data['includeObjectBcs'] = l$includeObjectBcs;
    }
    if (_$data.containsKey('includeDisplay')) {
      final l$includeDisplay = includeDisplay;
      result$data['includeDisplay'] = l$includeDisplay;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetOwnedObjects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (_$data.containsKey('type') != other._$data.containsKey('type')) {
      return false;
    }
    if (l$type != lOther$type) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (_$data.containsKey('first') != other._$data.containsKey('first')) {
      return false;
    }
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    final l$includeContent = includeContent;
    final lOther$includeContent = other.includeContent;
    if (_$data.containsKey('includeContent') !=
        other._$data.containsKey('includeContent')) {
      return false;
    }
    if (l$includeContent != lOther$includeContent) {
      return false;
    }
    final l$includePreviousTransaction = includePreviousTransaction;
    final lOther$includePreviousTransaction = other.includePreviousTransaction;
    if (_$data.containsKey('includePreviousTransaction') !=
        other._$data.containsKey('includePreviousTransaction')) {
      return false;
    }
    if (l$includePreviousTransaction != lOther$includePreviousTransaction) {
      return false;
    }
    final l$includeObjectBcs = includeObjectBcs;
    final lOther$includeObjectBcs = other.includeObjectBcs;
    if (_$data.containsKey('includeObjectBcs') !=
        other._$data.containsKey('includeObjectBcs')) {
      return false;
    }
    if (l$includeObjectBcs != lOther$includeObjectBcs) {
      return false;
    }
    final l$includeDisplay = includeDisplay;
    final lOther$includeDisplay = other.includeDisplay;
    if (_$data.containsKey('includeDisplay') !=
        other._$data.containsKey('includeDisplay')) {
      return false;
    }
    if (l$includeDisplay != lOther$includeDisplay) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$type = type;
    final l$first = first;
    final l$after = after;
    final l$includeContent = includeContent;
    final l$includePreviousTransaction = includePreviousTransaction;
    final l$includeObjectBcs = includeObjectBcs;
    final l$includeDisplay = includeDisplay;
    return Object.hashAll([
      l$address,
      _$data.containsKey('type') ? l$type : const {},
      _$data.containsKey('first') ? l$first : const {},
      _$data.containsKey('after') ? l$after : const {},
      _$data.containsKey('includeContent') ? l$includeContent : const {},
      _$data.containsKey('includePreviousTransaction')
          ? l$includePreviousTransaction
          : const {},
      _$data.containsKey('includeObjectBcs') ? l$includeObjectBcs : const {},
      _$data.containsKey('includeDisplay') ? l$includeDisplay : const {},
    ]);
  }
}

class Query$GetOwnedObjects {
  Query$GetOwnedObjects({this.address});

  factory Query$GetOwnedObjects.fromJson(Map<String, dynamic> json) {
    final l$address = json['address'];
    return Query$GetOwnedObjects(
      address: l$address == null
          ? null
          : Query$GetOwnedObjects$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetOwnedObjects$address? address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOwnedObjects || runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetOwnedObjects = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetOwnedObjects'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'address')),
          type: NamedTypeNode(
            name: NameNode(value: 'SuiAddress'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'type')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeContent')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'includePreviousTransaction'),
          ),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeObjectBcs')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeDisplay')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'address'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'address'),
                value: VariableNode(name: NameNode(value: 'address')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'objects'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'first'),
                      value: VariableNode(name: NameNode(value: 'first')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'after'),
                      value: VariableNode(name: NameNode(value: 'after')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'filter'),
                      value: ObjectValueNode(
                        fields: [
                          ObjectFieldNode(
                            name: NameNode(value: 'type'),
                            value: VariableNode(name: NameNode(value: 'type')),
                          ),
                        ],
                      ),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'pageInfo'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'hasNextPage'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'endCursor'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'nodes'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'address'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'version'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'digest'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'owner'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FragmentSpreadNode(
                                    name: NameNode(value: 'CoreOwnerFields'),
                                    directives: [],
                                  ),
                                ],
                              ),
                            ),
                            FieldNode(
                              name: NameNode(value: 'objectBcs'),
                              alias: null,
                              arguments: [],
                              directives: [
                                DirectiveNode(
                                  name: NameNode(value: 'include'),
                                  arguments: [
                                    ArgumentNode(
                                      name: NameNode(value: 'if'),
                                      value: VariableNode(
                                        name: NameNode(
                                          value: 'includeObjectBcs',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'previousTransaction'),
                              alias: null,
                              arguments: [],
                              directives: [
                                DirectiveNode(
                                  name: NameNode(value: 'include'),
                                  arguments: [
                                    ArgumentNode(
                                      name: NameNode(value: 'if'),
                                      value: VariableNode(
                                        name: NameNode(
                                          value: 'includePreviousTransaction',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'digest'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                ],
                              ),
                            ),
                            FieldNode(
                              name: NameNode(value: 'contents'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FragmentSpreadNode(
                                    name: NameNode(value: 'CoreObjectContents'),
                                    directives: [],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreOwnerFields,
    fragmentDefinitionCoreObjectContents,
  ],
);

class Query$GetOwnedObjects$address {
  Query$GetOwnedObjects$address({this.objects});

  factory Query$GetOwnedObjects$address.fromJson(Map<String, dynamic> json) {
    final l$objects = json['objects'];
    return Query$GetOwnedObjects$address(
      objects: l$objects == null
          ? null
          : Query$GetOwnedObjects$address$objects.fromJson(
              (l$objects as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetOwnedObjects$address$objects? objects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$objects = objects;
    _resultData['objects'] = l$objects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$objects = objects;
    return Object.hashAll([l$objects]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOwnedObjects$address ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$objects = objects;
    final lOther$objects = other.objects;
    if (l$objects != lOther$objects) {
      return false;
    }
    return true;
  }
}

class Query$GetOwnedObjects$address$objects {
  Query$GetOwnedObjects$address$objects({
    required this.pageInfo,
    required this.nodes,
  });

  factory Query$GetOwnedObjects$address$objects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Query$GetOwnedObjects$address$objects(
      pageInfo: Query$GetOwnedObjects$address$objects$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) => Query$GetOwnedObjects$address$objects$nodes.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Query$GetOwnedObjects$address$objects$pageInfo pageInfo;

  final List<Query$GetOwnedObjects$address$objects$nodes> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOwnedObjects$address$objects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$GetOwnedObjects$address$objects$pageInfo {
  Query$GetOwnedObjects$address$objects$pageInfo({
    required this.hasNextPage,
    this.endCursor,
  });

  factory Query$GetOwnedObjects$address$objects$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    final l$endCursor = json['endCursor'];
    return Query$GetOwnedObjects$address$objects$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$endCursor = endCursor;
    return Object.hashAll([l$hasNextPage, l$endCursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOwnedObjects$address$objects$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Query$GetOwnedObjects$address$objects$nodes {
  Query$GetOwnedObjects$address$objects$nodes({
    required this.address,
    this.version,
    this.digest,
    this.owner,
    this.objectBcs,
    this.previousTransaction,
    this.contents,
  });

  factory Query$GetOwnedObjects$address$objects$nodes.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$version = json['version'];
    final l$digest = json['digest'];
    final l$owner = json['owner'];
    final l$objectBcs = json['objectBcs'];
    final l$previousTransaction = json['previousTransaction'];
    final l$contents = json['contents'];
    return Query$GetOwnedObjects$address$objects$nodes(
      address: (l$address as String),
      version: (l$version as int?),
      digest: (l$digest as String?),
      owner: l$owner == null
          ? null
          : Fragment$CoreOwnerFields.fromJson(
              (l$owner as Map<String, dynamic>),
            ),
      objectBcs: (l$objectBcs as String?),
      previousTransaction: l$previousTransaction == null
          ? null
          : Query$GetOwnedObjects$address$objects$nodes$previousTransaction.fromJson(
              (l$previousTransaction as Map<String, dynamic>),
            ),
      contents: l$contents == null
          ? null
          : Fragment$CoreObjectContents.fromJson(
              (l$contents as Map<String, dynamic>),
            ),
    );
  }

  final String address;

  final int? version;

  final String? digest;

  final Fragment$CoreOwnerFields? owner;

  final String? objectBcs;

  final Query$GetOwnedObjects$address$objects$nodes$previousTransaction?
  previousTransaction;

  final Fragment$CoreObjectContents? contents;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$version = version;
    _resultData['version'] = l$version;
    final l$digest = digest;
    _resultData['digest'] = l$digest;
    final l$owner = owner;
    _resultData['owner'] = l$owner?.toJson();
    final l$objectBcs = objectBcs;
    _resultData['objectBcs'] = l$objectBcs;
    final l$previousTransaction = previousTransaction;
    _resultData['previousTransaction'] = l$previousTransaction?.toJson();
    final l$contents = contents;
    _resultData['contents'] = l$contents?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$version = version;
    final l$digest = digest;
    final l$owner = owner;
    final l$objectBcs = objectBcs;
    final l$previousTransaction = previousTransaction;
    final l$contents = contents;
    return Object.hashAll([
      l$address,
      l$version,
      l$digest,
      l$owner,
      l$objectBcs,
      l$previousTransaction,
      l$contents,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOwnedObjects$address$objects$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$version = version;
    final lOther$version = other.version;
    if (l$version != lOther$version) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    final l$owner = owner;
    final lOther$owner = other.owner;
    if (l$owner != lOther$owner) {
      return false;
    }
    final l$objectBcs = objectBcs;
    final lOther$objectBcs = other.objectBcs;
    if (l$objectBcs != lOther$objectBcs) {
      return false;
    }
    final l$previousTransaction = previousTransaction;
    final lOther$previousTransaction = other.previousTransaction;
    if (l$previousTransaction != lOther$previousTransaction) {
      return false;
    }
    final l$contents = contents;
    final lOther$contents = other.contents;
    if (l$contents != lOther$contents) {
      return false;
    }
    return true;
  }
}

class Query$GetOwnedObjects$address$objects$nodes$previousTransaction {
  Query$GetOwnedObjects$address$objects$nodes$previousTransaction({
    required this.digest,
  });

  factory Query$GetOwnedObjects$address$objects$nodes$previousTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$digest = json['digest'];
    return Query$GetOwnedObjects$address$objects$nodes$previousTransaction(
      digest: (l$digest as String),
    );
  }

  final String digest;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$digest = digest;
    _resultData['digest'] = l$digest;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$digest = digest;
    return Object.hashAll([l$digest]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetOwnedObjects$address$objects$nodes$previousTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    return true;
  }
}

class Variables$Query$MultiGetObjects {
  factory Variables$Query$MultiGetObjects({
    required List<Input$ObjectKey> keys,
    bool? includeContent,
    bool? includePreviousTransaction,
    bool? includeObjectBcs,
    bool? includeDisplay,
  }) => Variables$Query$MultiGetObjects._({
    r'keys': keys,
    if (includeContent != null) r'includeContent': includeContent,
    if (includePreviousTransaction != null)
      r'includePreviousTransaction': includePreviousTransaction,
    if (includeObjectBcs != null) r'includeObjectBcs': includeObjectBcs,
    if (includeDisplay != null) r'includeDisplay': includeDisplay,
  });

  Variables$Query$MultiGetObjects._(this._$data);

  factory Variables$Query$MultiGetObjects.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$keys = data['keys'];
    result$data['keys'] = (l$keys as List<dynamic>)
        .map((e) => Input$ObjectKey.fromJson((e as Map<String, dynamic>)))
        .toList();
    if (data.containsKey('includeContent')) {
      final l$includeContent = data['includeContent'];
      result$data['includeContent'] = (l$includeContent as bool?);
    }
    if (data.containsKey('includePreviousTransaction')) {
      final l$includePreviousTransaction = data['includePreviousTransaction'];
      result$data['includePreviousTransaction'] =
          (l$includePreviousTransaction as bool?);
    }
    if (data.containsKey('includeObjectBcs')) {
      final l$includeObjectBcs = data['includeObjectBcs'];
      result$data['includeObjectBcs'] = (l$includeObjectBcs as bool?);
    }
    if (data.containsKey('includeDisplay')) {
      final l$includeDisplay = data['includeDisplay'];
      result$data['includeDisplay'] = (l$includeDisplay as bool?);
    }
    return Variables$Query$MultiGetObjects._(result$data);
  }

  Map<String, dynamic> _$data;

  List<Input$ObjectKey> get keys => (_$data['keys'] as List<Input$ObjectKey>);

  bool? get includeContent => (_$data['includeContent'] as bool?);

  bool? get includePreviousTransaction =>
      (_$data['includePreviousTransaction'] as bool?);

  bool? get includeObjectBcs => (_$data['includeObjectBcs'] as bool?);

  bool? get includeDisplay => (_$data['includeDisplay'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$keys = keys;
    result$data['keys'] = l$keys.map((e) => e.toJson()).toList();
    if (_$data.containsKey('includeContent')) {
      final l$includeContent = includeContent;
      result$data['includeContent'] = l$includeContent;
    }
    if (_$data.containsKey('includePreviousTransaction')) {
      final l$includePreviousTransaction = includePreviousTransaction;
      result$data['includePreviousTransaction'] = l$includePreviousTransaction;
    }
    if (_$data.containsKey('includeObjectBcs')) {
      final l$includeObjectBcs = includeObjectBcs;
      result$data['includeObjectBcs'] = l$includeObjectBcs;
    }
    if (_$data.containsKey('includeDisplay')) {
      final l$includeDisplay = includeDisplay;
      result$data['includeDisplay'] = l$includeDisplay;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$MultiGetObjects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$keys = keys;
    final lOther$keys = other.keys;
    if (l$keys.length != lOther$keys.length) {
      return false;
    }
    for (int i = 0; i < l$keys.length; i++) {
      final l$keys$entry = l$keys[i];
      final lOther$keys$entry = lOther$keys[i];
      if (l$keys$entry != lOther$keys$entry) {
        return false;
      }
    }
    final l$includeContent = includeContent;
    final lOther$includeContent = other.includeContent;
    if (_$data.containsKey('includeContent') !=
        other._$data.containsKey('includeContent')) {
      return false;
    }
    if (l$includeContent != lOther$includeContent) {
      return false;
    }
    final l$includePreviousTransaction = includePreviousTransaction;
    final lOther$includePreviousTransaction = other.includePreviousTransaction;
    if (_$data.containsKey('includePreviousTransaction') !=
        other._$data.containsKey('includePreviousTransaction')) {
      return false;
    }
    if (l$includePreviousTransaction != lOther$includePreviousTransaction) {
      return false;
    }
    final l$includeObjectBcs = includeObjectBcs;
    final lOther$includeObjectBcs = other.includeObjectBcs;
    if (_$data.containsKey('includeObjectBcs') !=
        other._$data.containsKey('includeObjectBcs')) {
      return false;
    }
    if (l$includeObjectBcs != lOther$includeObjectBcs) {
      return false;
    }
    final l$includeDisplay = includeDisplay;
    final lOther$includeDisplay = other.includeDisplay;
    if (_$data.containsKey('includeDisplay') !=
        other._$data.containsKey('includeDisplay')) {
      return false;
    }
    if (l$includeDisplay != lOther$includeDisplay) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$keys = keys;
    final l$includeContent = includeContent;
    final l$includePreviousTransaction = includePreviousTransaction;
    final l$includeObjectBcs = includeObjectBcs;
    final l$includeDisplay = includeDisplay;
    return Object.hashAll([
      Object.hashAll(l$keys.map((v) => v)),
      _$data.containsKey('includeContent') ? l$includeContent : const {},
      _$data.containsKey('includePreviousTransaction')
          ? l$includePreviousTransaction
          : const {},
      _$data.containsKey('includeObjectBcs') ? l$includeObjectBcs : const {},
      _$data.containsKey('includeDisplay') ? l$includeDisplay : const {},
    ]);
  }
}

class Query$MultiGetObjects {
  Query$MultiGetObjects({required this.multiGetObjects});

  factory Query$MultiGetObjects.fromJson(Map<String, dynamic> json) {
    final l$multiGetObjects = json['multiGetObjects'];
    return Query$MultiGetObjects(
      multiGetObjects: (l$multiGetObjects as List<dynamic>)
          .map(
            (e) => e == null
                ? null
                : Query$MultiGetObjects$multiGetObjects.fromJson(
                    (e as Map<String, dynamic>),
                  ),
          )
          .toList(),
    );
  }

  final List<Query$MultiGetObjects$multiGetObjects?> multiGetObjects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$multiGetObjects = multiGetObjects;
    _resultData['multiGetObjects'] = l$multiGetObjects
        .map((e) => e?.toJson())
        .toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$multiGetObjects = multiGetObjects;
    return Object.hashAll([Object.hashAll(l$multiGetObjects.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$MultiGetObjects || runtimeType != other.runtimeType) {
      return false;
    }
    final l$multiGetObjects = multiGetObjects;
    final lOther$multiGetObjects = other.multiGetObjects;
    if (l$multiGetObjects.length != lOther$multiGetObjects.length) {
      return false;
    }
    for (int i = 0; i < l$multiGetObjects.length; i++) {
      final l$multiGetObjects$entry = l$multiGetObjects[i];
      final lOther$multiGetObjects$entry = lOther$multiGetObjects[i];
      if (l$multiGetObjects$entry != lOther$multiGetObjects$entry) {
        return false;
      }
    }
    return true;
  }
}

const documentNodeQueryMultiGetObjects = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'MultiGetObjects'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'keys')),
          type: ListTypeNode(
            type: NamedTypeNode(
              name: NameNode(value: 'ObjectKey'),
              isNonNull: true,
            ),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeContent')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'includePreviousTransaction'),
          ),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeObjectBcs')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeDisplay')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'multiGetObjects'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'keys'),
                value: VariableNode(name: NameNode(value: 'keys')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'address'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'version'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'digest'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'owner'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'CoreOwnerFields'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'objectBcs'),
                  alias: null,
                  arguments: [],
                  directives: [
                    DirectiveNode(
                      name: NameNode(value: 'include'),
                      arguments: [
                        ArgumentNode(
                          name: NameNode(value: 'if'),
                          value: VariableNode(
                            name: NameNode(value: 'includeObjectBcs'),
                          ),
                        ),
                      ],
                    ),
                  ],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'previousTransaction'),
                  alias: null,
                  arguments: [],
                  directives: [
                    DirectiveNode(
                      name: NameNode(value: 'include'),
                      arguments: [
                        ArgumentNode(
                          name: NameNode(value: 'if'),
                          value: VariableNode(
                            name: NameNode(value: 'includePreviousTransaction'),
                          ),
                        ),
                      ],
                    ),
                  ],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'digest'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'asMoveObject'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'contents'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'CoreObjectContents'),
                              directives: [],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'asMovePackage'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'address'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreOwnerFields,
    fragmentDefinitionCoreObjectContents,
  ],
);

class Query$MultiGetObjects$multiGetObjects {
  Query$MultiGetObjects$multiGetObjects({
    required this.address,
    this.version,
    this.digest,
    this.owner,
    this.objectBcs,
    this.previousTransaction,
    this.asMoveObject,
    this.asMovePackage,
  });

  factory Query$MultiGetObjects$multiGetObjects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$version = json['version'];
    final l$digest = json['digest'];
    final l$owner = json['owner'];
    final l$objectBcs = json['objectBcs'];
    final l$previousTransaction = json['previousTransaction'];
    final l$asMoveObject = json['asMoveObject'];
    final l$asMovePackage = json['asMovePackage'];
    return Query$MultiGetObjects$multiGetObjects(
      address: (l$address as String),
      version: (l$version as int?),
      digest: (l$digest as String?),
      owner: l$owner == null
          ? null
          : Fragment$CoreOwnerFields.fromJson(
              (l$owner as Map<String, dynamic>),
            ),
      objectBcs: (l$objectBcs as String?),
      previousTransaction: l$previousTransaction == null
          ? null
          : Query$MultiGetObjects$multiGetObjects$previousTransaction.fromJson(
              (l$previousTransaction as Map<String, dynamic>),
            ),
      asMoveObject: l$asMoveObject == null
          ? null
          : Query$MultiGetObjects$multiGetObjects$asMoveObject.fromJson(
              (l$asMoveObject as Map<String, dynamic>),
            ),
      asMovePackage: l$asMovePackage == null
          ? null
          : Query$MultiGetObjects$multiGetObjects$asMovePackage.fromJson(
              (l$asMovePackage as Map<String, dynamic>),
            ),
    );
  }

  final String address;

  final int? version;

  final String? digest;

  final Fragment$CoreOwnerFields? owner;

  final String? objectBcs;

  final Query$MultiGetObjects$multiGetObjects$previousTransaction?
  previousTransaction;

  final Query$MultiGetObjects$multiGetObjects$asMoveObject? asMoveObject;

  final Query$MultiGetObjects$multiGetObjects$asMovePackage? asMovePackage;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$version = version;
    _resultData['version'] = l$version;
    final l$digest = digest;
    _resultData['digest'] = l$digest;
    final l$owner = owner;
    _resultData['owner'] = l$owner?.toJson();
    final l$objectBcs = objectBcs;
    _resultData['objectBcs'] = l$objectBcs;
    final l$previousTransaction = previousTransaction;
    _resultData['previousTransaction'] = l$previousTransaction?.toJson();
    final l$asMoveObject = asMoveObject;
    _resultData['asMoveObject'] = l$asMoveObject?.toJson();
    final l$asMovePackage = asMovePackage;
    _resultData['asMovePackage'] = l$asMovePackage?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$version = version;
    final l$digest = digest;
    final l$owner = owner;
    final l$objectBcs = objectBcs;
    final l$previousTransaction = previousTransaction;
    final l$asMoveObject = asMoveObject;
    final l$asMovePackage = asMovePackage;
    return Object.hashAll([
      l$address,
      l$version,
      l$digest,
      l$owner,
      l$objectBcs,
      l$previousTransaction,
      l$asMoveObject,
      l$asMovePackage,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$MultiGetObjects$multiGetObjects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$version = version;
    final lOther$version = other.version;
    if (l$version != lOther$version) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    final l$owner = owner;
    final lOther$owner = other.owner;
    if (l$owner != lOther$owner) {
      return false;
    }
    final l$objectBcs = objectBcs;
    final lOther$objectBcs = other.objectBcs;
    if (l$objectBcs != lOther$objectBcs) {
      return false;
    }
    final l$previousTransaction = previousTransaction;
    final lOther$previousTransaction = other.previousTransaction;
    if (l$previousTransaction != lOther$previousTransaction) {
      return false;
    }
    final l$asMoveObject = asMoveObject;
    final lOther$asMoveObject = other.asMoveObject;
    if (l$asMoveObject != lOther$asMoveObject) {
      return false;
    }
    final l$asMovePackage = asMovePackage;
    final lOther$asMovePackage = other.asMovePackage;
    if (l$asMovePackage != lOther$asMovePackage) {
      return false;
    }
    return true;
  }
}

class Query$MultiGetObjects$multiGetObjects$previousTransaction {
  Query$MultiGetObjects$multiGetObjects$previousTransaction({
    required this.digest,
  });

  factory Query$MultiGetObjects$multiGetObjects$previousTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$digest = json['digest'];
    return Query$MultiGetObjects$multiGetObjects$previousTransaction(
      digest: (l$digest as String),
    );
  }

  final String digest;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$digest = digest;
    _resultData['digest'] = l$digest;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$digest = digest;
    return Object.hashAll([l$digest]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$MultiGetObjects$multiGetObjects$previousTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    return true;
  }
}

class Query$MultiGetObjects$multiGetObjects$asMoveObject {
  Query$MultiGetObjects$multiGetObjects$asMoveObject({this.contents});

  factory Query$MultiGetObjects$multiGetObjects$asMoveObject.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$contents = json['contents'];
    return Query$MultiGetObjects$multiGetObjects$asMoveObject(
      contents: l$contents == null
          ? null
          : Fragment$CoreObjectContents.fromJson(
              (l$contents as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$CoreObjectContents? contents;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$contents = contents;
    _resultData['contents'] = l$contents?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$contents = contents;
    return Object.hashAll([l$contents]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$MultiGetObjects$multiGetObjects$asMoveObject ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$contents = contents;
    final lOther$contents = other.contents;
    if (l$contents != lOther$contents) {
      return false;
    }
    return true;
  }
}

class Query$MultiGetObjects$multiGetObjects$asMovePackage {
  Query$MultiGetObjects$multiGetObjects$asMovePackage({required this.address});

  factory Query$MultiGetObjects$multiGetObjects$asMovePackage.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Query$MultiGetObjects$multiGetObjects$asMovePackage(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$MultiGetObjects$multiGetObjects$asMovePackage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Variables$Query$GetBalance {
  factory Variables$Query$GetBalance({
    required String address,
    required String coinType,
  }) => Variables$Query$GetBalance._({
    r'address': address,
    r'coinType': coinType,
  });

  Variables$Query$GetBalance._(this._$data);

  factory Variables$Query$GetBalance.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$address = data['address'];
    result$data['address'] = (l$address as String);
    final l$coinType = data['coinType'];
    result$data['coinType'] = (l$coinType as String);
    return Variables$Query$GetBalance._(result$data);
  }

  Map<String, dynamic> _$data;

  String get address => (_$data['address'] as String);

  String get coinType => (_$data['coinType'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$address = address;
    result$data['address'] = l$address;
    final l$coinType = coinType;
    result$data['coinType'] = l$coinType;
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetBalance ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$coinType = coinType;
    final lOther$coinType = other.coinType;
    if (l$coinType != lOther$coinType) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$coinType = coinType;
    return Object.hashAll([l$address, l$coinType]);
  }
}

class Query$GetBalance {
  Query$GetBalance({this.address});

  factory Query$GetBalance.fromJson(Map<String, dynamic> json) {
    final l$address = json['address'];
    return Query$GetBalance(
      address: l$address == null
          ? null
          : Query$GetBalance$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetBalance$address? address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetBalance || runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetBalance = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetBalance'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'address')),
          type: NamedTypeNode(
            name: NameNode(value: 'SuiAddress'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'coinType')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'address'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'address'),
                value: VariableNode(name: NameNode(value: 'address')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'balance'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'coinType'),
                      value: VariableNode(name: NameNode(value: 'coinType')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'CoreBalanceFields'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreBalanceFields,
  ],
);

class Query$GetBalance$address {
  Query$GetBalance$address({this.balance});

  factory Query$GetBalance$address.fromJson(Map<String, dynamic> json) {
    final l$balance = json['balance'];
    return Query$GetBalance$address(
      balance: l$balance == null
          ? null
          : Fragment$CoreBalanceFields.fromJson(
              (l$balance as Map<String, dynamic>),
            ),
    );
  }

  final Fragment$CoreBalanceFields? balance;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$balance = balance;
    _resultData['balance'] = l$balance?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$balance = balance;
    return Object.hashAll([l$balance]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetBalance$address ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$balance = balance;
    final lOther$balance = other.balance;
    if (l$balance != lOther$balance) {
      return false;
    }
    return true;
  }
}

class Variables$Query$GetAllBalances {
  factory Variables$Query$GetAllBalances({
    required String address,
    int? first,
    String? after,
  }) => Variables$Query$GetAllBalances._({
    r'address': address,
    if (first != null) r'first': first,
    if (after != null) r'after': after,
  });

  Variables$Query$GetAllBalances._(this._$data);

  factory Variables$Query$GetAllBalances.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$address = data['address'];
    result$data['address'] = (l$address as String);
    if (data.containsKey('first')) {
      final l$first = data['first'];
      result$data['first'] = (l$first as int?);
    }
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    return Variables$Query$GetAllBalances._(result$data);
  }

  Map<String, dynamic> _$data;

  String get address => (_$data['address'] as String);

  int? get first => (_$data['first'] as int?);

  String? get after => (_$data['after'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$address = address;
    result$data['address'] = l$address;
    if (_$data.containsKey('first')) {
      final l$first = first;
      result$data['first'] = l$first;
    }
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetAllBalances ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (_$data.containsKey('first') != other._$data.containsKey('first')) {
      return false;
    }
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$first = first;
    final l$after = after;
    return Object.hashAll([
      l$address,
      _$data.containsKey('first') ? l$first : const {},
      _$data.containsKey('after') ? l$after : const {},
    ]);
  }
}

class Query$GetAllBalances {
  Query$GetAllBalances({this.address});

  factory Query$GetAllBalances.fromJson(Map<String, dynamic> json) {
    final l$address = json['address'];
    return Query$GetAllBalances(
      address: l$address == null
          ? null
          : Query$GetAllBalances$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetAllBalances$address? address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllBalances || runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetAllBalances = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetAllBalances'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'address')),
          type: NamedTypeNode(
            name: NameNode(value: 'SuiAddress'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'address'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'address'),
                value: VariableNode(name: NameNode(value: 'address')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'balances'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'first'),
                      value: VariableNode(name: NameNode(value: 'first')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'after'),
                      value: VariableNode(name: NameNode(value: 'after')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'pageInfo'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'hasNextPage'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'endCursor'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'nodes'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'CoreBalanceFields'),
                              directives: [],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreBalanceFields,
  ],
);

class Query$GetAllBalances$address {
  Query$GetAllBalances$address({this.balances});

  factory Query$GetAllBalances$address.fromJson(Map<String, dynamic> json) {
    final l$balances = json['balances'];
    return Query$GetAllBalances$address(
      balances: l$balances == null
          ? null
          : Query$GetAllBalances$address$balances.fromJson(
              (l$balances as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetAllBalances$address$balances? balances;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$balances = balances;
    _resultData['balances'] = l$balances?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$balances = balances;
    return Object.hashAll([l$balances]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllBalances$address ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$balances = balances;
    final lOther$balances = other.balances;
    if (l$balances != lOther$balances) {
      return false;
    }
    return true;
  }
}

class Query$GetAllBalances$address$balances {
  Query$GetAllBalances$address$balances({
    required this.pageInfo,
    required this.nodes,
  });

  factory Query$GetAllBalances$address$balances.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Query$GetAllBalances$address$balances(
      pageInfo: Query$GetAllBalances$address$balances$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) => Fragment$CoreBalanceFields.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Query$GetAllBalances$address$balances$pageInfo pageInfo;

  final List<Fragment$CoreBalanceFields> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllBalances$address$balances ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$GetAllBalances$address$balances$pageInfo {
  Query$GetAllBalances$address$balances$pageInfo({
    required this.hasNextPage,
    this.endCursor,
  });

  factory Query$GetAllBalances$address$balances$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    final l$endCursor = json['endCursor'];
    return Query$GetAllBalances$address$balances$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$endCursor = endCursor;
    return Object.hashAll([l$hasNextPage, l$endCursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllBalances$address$balances$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Variables$Query$TransactionGasSummary {
  factory Variables$Query$TransactionGasSummary({required String digest}) =>
      Variables$Query$TransactionGasSummary._({r'digest': digest});

  Variables$Query$TransactionGasSummary._(this._$data);

  factory Variables$Query$TransactionGasSummary.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$digest = data['digest'];
    result$data['digest'] = (l$digest as String);
    return Variables$Query$TransactionGasSummary._(result$data);
  }

  Map<String, dynamic> _$data;

  String get digest => (_$data['digest'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$digest = digest;
    result$data['digest'] = l$digest;
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$TransactionGasSummary ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$digest = digest;
    return Object.hashAll([l$digest]);
  }
}

class Query$TransactionGasSummary {
  Query$TransactionGasSummary({this.transaction});

  factory Query$TransactionGasSummary.fromJson(Map<String, dynamic> json) {
    final l$transaction = json['transaction'];
    return Query$TransactionGasSummary(
      transaction: l$transaction == null
          ? null
          : Query$TransactionGasSummary$transaction.fromJson(
              (l$transaction as Map<String, dynamic>),
            ),
    );
  }

  final Query$TransactionGasSummary$transaction? transaction;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transaction = transaction;
    _resultData['transaction'] = l$transaction?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transaction = transaction;
    return Object.hashAll([l$transaction]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionGasSummary ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transaction = transaction;
    final lOther$transaction = other.transaction;
    if (l$transaction != lOther$transaction) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryTransactionGasSummary = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'TransactionGasSummary'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'digest')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'transaction'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'digest'),
                value: VariableNode(name: NameNode(value: 'digest')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'effects'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'gasEffects'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'gasSummary'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'computationCost'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'storageCost'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'storageRebate'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$TransactionGasSummary$transaction {
  Query$TransactionGasSummary$transaction({this.effects});

  factory Query$TransactionGasSummary$transaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$effects = json['effects'];
    return Query$TransactionGasSummary$transaction(
      effects: l$effects == null
          ? null
          : Query$TransactionGasSummary$transaction$effects.fromJson(
              (l$effects as Map<String, dynamic>),
            ),
    );
  }

  final Query$TransactionGasSummary$transaction$effects? effects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$effects = effects;
    _resultData['effects'] = l$effects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$effects = effects;
    return Object.hashAll([l$effects]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionGasSummary$transaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$effects = effects;
    final lOther$effects = other.effects;
    if (l$effects != lOther$effects) {
      return false;
    }
    return true;
  }
}

class Query$TransactionGasSummary$transaction$effects {
  Query$TransactionGasSummary$transaction$effects({this.gasEffects});

  factory Query$TransactionGasSummary$transaction$effects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$gasEffects = json['gasEffects'];
    return Query$TransactionGasSummary$transaction$effects(
      gasEffects: l$gasEffects == null
          ? null
          : Query$TransactionGasSummary$transaction$effects$gasEffects.fromJson(
              (l$gasEffects as Map<String, dynamic>),
            ),
    );
  }

  final Query$TransactionGasSummary$transaction$effects$gasEffects? gasEffects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$gasEffects = gasEffects;
    _resultData['gasEffects'] = l$gasEffects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$gasEffects = gasEffects;
    return Object.hashAll([l$gasEffects]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionGasSummary$transaction$effects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$gasEffects = gasEffects;
    final lOther$gasEffects = other.gasEffects;
    if (l$gasEffects != lOther$gasEffects) {
      return false;
    }
    return true;
  }
}

class Query$TransactionGasSummary$transaction$effects$gasEffects {
  Query$TransactionGasSummary$transaction$effects$gasEffects({this.gasSummary});

  factory Query$TransactionGasSummary$transaction$effects$gasEffects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$gasSummary = json['gasSummary'];
    return Query$TransactionGasSummary$transaction$effects$gasEffects(
      gasSummary: l$gasSummary == null
          ? null
          : Query$TransactionGasSummary$transaction$effects$gasEffects$gasSummary.fromJson(
              (l$gasSummary as Map<String, dynamic>),
            ),
    );
  }

  final Query$TransactionGasSummary$transaction$effects$gasEffects$gasSummary?
  gasSummary;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$gasSummary = gasSummary;
    _resultData['gasSummary'] = l$gasSummary?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$gasSummary = gasSummary;
    return Object.hashAll([l$gasSummary]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionGasSummary$transaction$effects$gasEffects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$gasSummary = gasSummary;
    final lOther$gasSummary = other.gasSummary;
    if (l$gasSummary != lOther$gasSummary) {
      return false;
    }
    return true;
  }
}

class Query$TransactionGasSummary$transaction$effects$gasEffects$gasSummary {
  Query$TransactionGasSummary$transaction$effects$gasEffects$gasSummary({
    this.computationCost,
    this.storageCost,
    this.storageRebate,
  });

  factory Query$TransactionGasSummary$transaction$effects$gasEffects$gasSummary.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$computationCost = json['computationCost'];
    final l$storageCost = json['storageCost'];
    final l$storageRebate = json['storageRebate'];
    return Query$TransactionGasSummary$transaction$effects$gasEffects$gasSummary(
      computationCost: (l$computationCost as int?),
      storageCost: (l$storageCost as int?),
      storageRebate: (l$storageRebate as int?),
    );
  }

  final int? computationCost;

  final int? storageCost;

  final int? storageRebate;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$computationCost = computationCost;
    _resultData['computationCost'] = l$computationCost;
    final l$storageCost = storageCost;
    _resultData['storageCost'] = l$storageCost;
    final l$storageRebate = storageRebate;
    _resultData['storageRebate'] = l$storageRebate;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$computationCost = computationCost;
    final l$storageCost = storageCost;
    final l$storageRebate = storageRebate;
    return Object.hashAll([l$computationCost, l$storageCost, l$storageRebate]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$TransactionGasSummary$transaction$effects$gasEffects$gasSummary ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$computationCost = computationCost;
    final lOther$computationCost = other.computationCost;
    if (l$computationCost != lOther$computationCost) {
      return false;
    }
    final l$storageCost = storageCost;
    final lOther$storageCost = other.storageCost;
    if (l$storageCost != lOther$storageCost) {
      return false;
    }
    final l$storageRebate = storageRebate;
    final lOther$storageRebate = other.storageRebate;
    if (l$storageRebate != lOther$storageRebate) {
      return false;
    }
    return true;
  }
}

class Variables$Query$TransactionHistoryByAddress {
  factory Variables$Query$TransactionHistoryByAddress({
    required String address,
    required int first,
    String? before,
    required bool showBalanceChanges,
    required bool showObjectChanges,
  }) => Variables$Query$TransactionHistoryByAddress._({
    r'address': address,
    r'first': first,
    if (before != null) r'before': before,
    r'showBalanceChanges': showBalanceChanges,
    r'showObjectChanges': showObjectChanges,
  });

  Variables$Query$TransactionHistoryByAddress._(this._$data);

  factory Variables$Query$TransactionHistoryByAddress.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$address = data['address'];
    result$data['address'] = (l$address as String);
    final l$first = data['first'];
    result$data['first'] = (l$first as int);
    if (data.containsKey('before')) {
      final l$before = data['before'];
      result$data['before'] = (l$before as String?);
    }
    final l$showBalanceChanges = data['showBalanceChanges'];
    result$data['showBalanceChanges'] = (l$showBalanceChanges as bool);
    final l$showObjectChanges = data['showObjectChanges'];
    result$data['showObjectChanges'] = (l$showObjectChanges as bool);
    return Variables$Query$TransactionHistoryByAddress._(result$data);
  }

  Map<String, dynamic> _$data;

  String get address => (_$data['address'] as String);

  int get first => (_$data['first'] as int);

  String? get before => (_$data['before'] as String?);

  bool get showBalanceChanges => (_$data['showBalanceChanges'] as bool);

  bool get showObjectChanges => (_$data['showObjectChanges'] as bool);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$address = address;
    result$data['address'] = l$address;
    final l$first = first;
    result$data['first'] = l$first;
    if (_$data.containsKey('before')) {
      final l$before = before;
      result$data['before'] = l$before;
    }
    final l$showBalanceChanges = showBalanceChanges;
    result$data['showBalanceChanges'] = l$showBalanceChanges;
    final l$showObjectChanges = showObjectChanges;
    result$data['showObjectChanges'] = l$showObjectChanges;
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$TransactionHistoryByAddress ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (l$first != lOther$first) {
      return false;
    }
    final l$before = before;
    final lOther$before = other.before;
    if (_$data.containsKey('before') != other._$data.containsKey('before')) {
      return false;
    }
    if (l$before != lOther$before) {
      return false;
    }
    final l$showBalanceChanges = showBalanceChanges;
    final lOther$showBalanceChanges = other.showBalanceChanges;
    if (l$showBalanceChanges != lOther$showBalanceChanges) {
      return false;
    }
    final l$showObjectChanges = showObjectChanges;
    final lOther$showObjectChanges = other.showObjectChanges;
    if (l$showObjectChanges != lOther$showObjectChanges) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$first = first;
    final l$before = before;
    final l$showBalanceChanges = showBalanceChanges;
    final l$showObjectChanges = showObjectChanges;
    return Object.hashAll([
      l$address,
      l$first,
      _$data.containsKey('before') ? l$before : const {},
      l$showBalanceChanges,
      l$showObjectChanges,
    ]);
  }
}

class Query$TransactionHistoryByAddress {
  Query$TransactionHistoryByAddress({this.transactions});

  factory Query$TransactionHistoryByAddress.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$transactions = json['transactions'];
    return Query$TransactionHistoryByAddress(
      transactions: l$transactions == null
          ? null
          : Query$TransactionHistoryByAddress$transactions.fromJson(
              (l$transactions as Map<String, dynamic>),
            ),
    );
  }

  final Query$TransactionHistoryByAddress$transactions? transactions;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transactions = transactions;
    _resultData['transactions'] = l$transactions?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transactions = transactions;
    return Object.hashAll([l$transactions]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionHistoryByAddress ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transactions = transactions;
    final lOther$transactions = other.transactions;
    if (l$transactions != lOther$transactions) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryTransactionHistoryByAddress = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'TransactionHistoryByAddress'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'address')),
          type: NamedTypeNode(
            name: NameNode(value: 'SuiAddress'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'before')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'showBalanceChanges')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'showObjectChanges')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'transactions'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'last'),
                value: VariableNode(name: NameNode(value: 'first')),
              ),
              ArgumentNode(
                name: NameNode(value: 'before'),
                value: VariableNode(name: NameNode(value: 'before')),
              ),
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: ObjectValueNode(
                  fields: [
                    ObjectFieldNode(
                      name: NameNode(value: 'affectedAddress'),
                      value: VariableNode(name: NameNode(value: 'address')),
                    ),
                  ],
                ),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'hasPreviousPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'startCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'nodes'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'TransactionHistoryFields'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionTransactionHistoryFields,
  ],
);

class Query$TransactionHistoryByAddress$transactions {
  Query$TransactionHistoryByAddress$transactions({
    required this.pageInfo,
    required this.nodes,
  });

  factory Query$TransactionHistoryByAddress$transactions.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Query$TransactionHistoryByAddress$transactions(
      pageInfo:
          Query$TransactionHistoryByAddress$transactions$pageInfo.fromJson(
            (l$pageInfo as Map<String, dynamic>),
          ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) => Fragment$TransactionHistoryFields.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Query$TransactionHistoryByAddress$transactions$pageInfo pageInfo;

  final List<Fragment$TransactionHistoryFields> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionHistoryByAddress$transactions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$TransactionHistoryByAddress$transactions$pageInfo {
  Query$TransactionHistoryByAddress$transactions$pageInfo({
    required this.hasPreviousPage,
    this.startCursor,
  });

  factory Query$TransactionHistoryByAddress$transactions$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasPreviousPage = json['hasPreviousPage'];
    final l$startCursor = json['startCursor'];
    return Query$TransactionHistoryByAddress$transactions$pageInfo(
      hasPreviousPage: (l$hasPreviousPage as bool),
      startCursor: (l$startCursor as String?),
    );
  }

  final bool hasPreviousPage;

  final String? startCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasPreviousPage = hasPreviousPage;
    _resultData['hasPreviousPage'] = l$hasPreviousPage;
    final l$startCursor = startCursor;
    _resultData['startCursor'] = l$startCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasPreviousPage = hasPreviousPage;
    final l$startCursor = startCursor;
    return Object.hashAll([l$hasPreviousPage, l$startCursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionHistoryByAddress$transactions$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasPreviousPage = hasPreviousPage;
    final lOther$hasPreviousPage = other.hasPreviousPage;
    if (l$hasPreviousPage != lOther$hasPreviousPage) {
      return false;
    }
    final l$startCursor = startCursor;
    final lOther$startCursor = other.startCursor;
    if (l$startCursor != lOther$startCursor) {
      return false;
    }
    return true;
  }
}

class Variables$Query$TransactionHistoryBySender {
  factory Variables$Query$TransactionHistoryBySender({
    required String sender,
    required int first,
    String? before,
    required bool showBalanceChanges,
    required bool showObjectChanges,
  }) => Variables$Query$TransactionHistoryBySender._({
    r'sender': sender,
    r'first': first,
    if (before != null) r'before': before,
    r'showBalanceChanges': showBalanceChanges,
    r'showObjectChanges': showObjectChanges,
  });

  Variables$Query$TransactionHistoryBySender._(this._$data);

  factory Variables$Query$TransactionHistoryBySender.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$sender = data['sender'];
    result$data['sender'] = (l$sender as String);
    final l$first = data['first'];
    result$data['first'] = (l$first as int);
    if (data.containsKey('before')) {
      final l$before = data['before'];
      result$data['before'] = (l$before as String?);
    }
    final l$showBalanceChanges = data['showBalanceChanges'];
    result$data['showBalanceChanges'] = (l$showBalanceChanges as bool);
    final l$showObjectChanges = data['showObjectChanges'];
    result$data['showObjectChanges'] = (l$showObjectChanges as bool);
    return Variables$Query$TransactionHistoryBySender._(result$data);
  }

  Map<String, dynamic> _$data;

  String get sender => (_$data['sender'] as String);

  int get first => (_$data['first'] as int);

  String? get before => (_$data['before'] as String?);

  bool get showBalanceChanges => (_$data['showBalanceChanges'] as bool);

  bool get showObjectChanges => (_$data['showObjectChanges'] as bool);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$sender = sender;
    result$data['sender'] = l$sender;
    final l$first = first;
    result$data['first'] = l$first;
    if (_$data.containsKey('before')) {
      final l$before = before;
      result$data['before'] = l$before;
    }
    final l$showBalanceChanges = showBalanceChanges;
    result$data['showBalanceChanges'] = l$showBalanceChanges;
    final l$showObjectChanges = showObjectChanges;
    result$data['showObjectChanges'] = l$showObjectChanges;
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$TransactionHistoryBySender ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sender = sender;
    final lOther$sender = other.sender;
    if (l$sender != lOther$sender) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (l$first != lOther$first) {
      return false;
    }
    final l$before = before;
    final lOther$before = other.before;
    if (_$data.containsKey('before') != other._$data.containsKey('before')) {
      return false;
    }
    if (l$before != lOther$before) {
      return false;
    }
    final l$showBalanceChanges = showBalanceChanges;
    final lOther$showBalanceChanges = other.showBalanceChanges;
    if (l$showBalanceChanges != lOther$showBalanceChanges) {
      return false;
    }
    final l$showObjectChanges = showObjectChanges;
    final lOther$showObjectChanges = other.showObjectChanges;
    if (l$showObjectChanges != lOther$showObjectChanges) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$sender = sender;
    final l$first = first;
    final l$before = before;
    final l$showBalanceChanges = showBalanceChanges;
    final l$showObjectChanges = showObjectChanges;
    return Object.hashAll([
      l$sender,
      l$first,
      _$data.containsKey('before') ? l$before : const {},
      l$showBalanceChanges,
      l$showObjectChanges,
    ]);
  }
}

class Query$TransactionHistoryBySender {
  Query$TransactionHistoryBySender({this.transactions});

  factory Query$TransactionHistoryBySender.fromJson(Map<String, dynamic> json) {
    final l$transactions = json['transactions'];
    return Query$TransactionHistoryBySender(
      transactions: l$transactions == null
          ? null
          : Query$TransactionHistoryBySender$transactions.fromJson(
              (l$transactions as Map<String, dynamic>),
            ),
    );
  }

  final Query$TransactionHistoryBySender$transactions? transactions;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transactions = transactions;
    _resultData['transactions'] = l$transactions?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transactions = transactions;
    return Object.hashAll([l$transactions]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionHistoryBySender ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transactions = transactions;
    final lOther$transactions = other.transactions;
    if (l$transactions != lOther$transactions) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryTransactionHistoryBySender = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'TransactionHistoryBySender'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'sender')),
          type: NamedTypeNode(
            name: NameNode(value: 'SuiAddress'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'before')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'showBalanceChanges')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'showObjectChanges')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'transactions'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'last'),
                value: VariableNode(name: NameNode(value: 'first')),
              ),
              ArgumentNode(
                name: NameNode(value: 'before'),
                value: VariableNode(name: NameNode(value: 'before')),
              ),
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: ObjectValueNode(
                  fields: [
                    ObjectFieldNode(
                      name: NameNode(value: 'sentAddress'),
                      value: VariableNode(name: NameNode(value: 'sender')),
                    ),
                  ],
                ),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'hasPreviousPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'startCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'nodes'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'TransactionHistoryFields'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionTransactionHistoryFields,
  ],
);

class Query$TransactionHistoryBySender$transactions {
  Query$TransactionHistoryBySender$transactions({
    required this.pageInfo,
    required this.nodes,
  });

  factory Query$TransactionHistoryBySender$transactions.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Query$TransactionHistoryBySender$transactions(
      pageInfo: Query$TransactionHistoryBySender$transactions$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) => Fragment$TransactionHistoryFields.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Query$TransactionHistoryBySender$transactions$pageInfo pageInfo;

  final List<Fragment$TransactionHistoryFields> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionHistoryBySender$transactions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$TransactionHistoryBySender$transactions$pageInfo {
  Query$TransactionHistoryBySender$transactions$pageInfo({
    required this.hasPreviousPage,
    this.startCursor,
  });

  factory Query$TransactionHistoryBySender$transactions$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasPreviousPage = json['hasPreviousPage'];
    final l$startCursor = json['startCursor'];
    return Query$TransactionHistoryBySender$transactions$pageInfo(
      hasPreviousPage: (l$hasPreviousPage as bool),
      startCursor: (l$startCursor as String?),
    );
  }

  final bool hasPreviousPage;

  final String? startCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasPreviousPage = hasPreviousPage;
    _resultData['hasPreviousPage'] = l$hasPreviousPage;
    final l$startCursor = startCursor;
    _resultData['startCursor'] = l$startCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasPreviousPage = hasPreviousPage;
    final l$startCursor = startCursor;
    return Object.hashAll([l$hasPreviousPage, l$startCursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionHistoryBySender$transactions$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasPreviousPage = hasPreviousPage;
    final lOther$hasPreviousPage = other.hasPreviousPage;
    if (l$hasPreviousPage != lOther$hasPreviousPage) {
      return false;
    }
    final l$startCursor = startCursor;
    final lOther$startCursor = other.startCursor;
    if (l$startCursor != lOther$startCursor) {
      return false;
    }
    return true;
  }
}

class Variables$Query$TransactionsByObject {
  factory Variables$Query$TransactionsByObject({
    required String object,
    required int first,
    String? after,
  }) => Variables$Query$TransactionsByObject._({
    r'object': object,
    r'first': first,
    if (after != null) r'after': after,
  });

  Variables$Query$TransactionsByObject._(this._$data);

  factory Variables$Query$TransactionsByObject.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$object = data['object'];
    result$data['object'] = (l$object as String);
    final l$first = data['first'];
    result$data['first'] = (l$first as int);
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    return Variables$Query$TransactionsByObject._(result$data);
  }

  Map<String, dynamic> _$data;

  String get object => (_$data['object'] as String);

  int get first => (_$data['first'] as int);

  String? get after => (_$data['after'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$object = object;
    result$data['object'] = l$object;
    final l$first = first;
    result$data['first'] = l$first;
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$TransactionsByObject ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$object = object;
    final lOther$object = other.object;
    if (l$object != lOther$object) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$object = object;
    final l$first = first;
    final l$after = after;
    return Object.hashAll([
      l$object,
      l$first,
      _$data.containsKey('after') ? l$after : const {},
    ]);
  }
}

class Query$TransactionsByObject {
  Query$TransactionsByObject({this.transactions});

  factory Query$TransactionsByObject.fromJson(Map<String, dynamic> json) {
    final l$transactions = json['transactions'];
    return Query$TransactionsByObject(
      transactions: l$transactions == null
          ? null
          : Query$TransactionsByObject$transactions.fromJson(
              (l$transactions as Map<String, dynamic>),
            ),
    );
  }

  final Query$TransactionsByObject$transactions? transactions;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transactions = transactions;
    _resultData['transactions'] = l$transactions?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transactions = transactions;
    return Object.hashAll([l$transactions]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionsByObject ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transactions = transactions;
    final lOther$transactions = other.transactions;
    if (l$transactions != lOther$transactions) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryTransactionsByObject = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'TransactionsByObject'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'object')),
          type: NamedTypeNode(
            name: NameNode(value: 'SuiAddress'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'transactions'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'first'),
                value: VariableNode(name: NameNode(value: 'first')),
              ),
              ArgumentNode(
                name: NameNode(value: 'after'),
                value: VariableNode(name: NameNode(value: 'after')),
              ),
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: ObjectValueNode(
                  fields: [
                    ObjectFieldNode(
                      name: NameNode(value: 'affectedObject'),
                      value: VariableNode(name: NameNode(value: 'object')),
                    ),
                  ],
                ),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'hasNextPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'endCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'nodes'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'digest'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$TransactionsByObject$transactions {
  Query$TransactionsByObject$transactions({
    required this.pageInfo,
    required this.nodes,
  });

  factory Query$TransactionsByObject$transactions.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Query$TransactionsByObject$transactions(
      pageInfo: Query$TransactionsByObject$transactions$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) => Query$TransactionsByObject$transactions$nodes.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Query$TransactionsByObject$transactions$pageInfo pageInfo;

  final List<Query$TransactionsByObject$transactions$nodes> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionsByObject$transactions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$TransactionsByObject$transactions$pageInfo {
  Query$TransactionsByObject$transactions$pageInfo({
    required this.hasNextPage,
    this.endCursor,
  });

  factory Query$TransactionsByObject$transactions$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    final l$endCursor = json['endCursor'];
    return Query$TransactionsByObject$transactions$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$endCursor = endCursor;
    return Object.hashAll([l$hasNextPage, l$endCursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionsByObject$transactions$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Query$TransactionsByObject$transactions$nodes {
  Query$TransactionsByObject$transactions$nodes({required this.digest});

  factory Query$TransactionsByObject$transactions$nodes.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$digest = json['digest'];
    return Query$TransactionsByObject$transactions$nodes(
      digest: (l$digest as String),
    );
  }

  final String digest;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$digest = digest;
    _resultData['digest'] = l$digest;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$digest = digest;
    return Object.hashAll([l$digest]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$TransactionsByObject$transactions$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$digest = digest;
    final lOther$digest = other.digest;
    if (l$digest != lOther$digest) {
      return false;
    }
    return true;
  }
}

class Variables$Query$EpochSummary {
  factory Variables$Query$EpochSummary({int? epochId}) =>
      Variables$Query$EpochSummary._({
        if (epochId != null) r'epochId': epochId,
      });

  Variables$Query$EpochSummary._(this._$data);

  factory Variables$Query$EpochSummary.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('epochId')) {
      final l$epochId = data['epochId'];
      result$data['epochId'] = (l$epochId as int?);
    }
    return Variables$Query$EpochSummary._(result$data);
  }

  Map<String, dynamic> _$data;

  int? get epochId => (_$data['epochId'] as int?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('epochId')) {
      final l$epochId = epochId;
      result$data['epochId'] = l$epochId;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$EpochSummary ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$epochId = epochId;
    final lOther$epochId = other.epochId;
    if (_$data.containsKey('epochId') != other._$data.containsKey('epochId')) {
      return false;
    }
    if (l$epochId != lOther$epochId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$epochId = epochId;
    return Object.hashAll([
      _$data.containsKey('epochId') ? l$epochId : const {},
    ]);
  }
}

class Query$EpochSummary {
  Query$EpochSummary({this.epoch});

  factory Query$EpochSummary.fromJson(Map<String, dynamic> json) {
    final l$epoch = json['epoch'];
    return Query$EpochSummary(
      epoch: l$epoch == null
          ? null
          : Query$EpochSummary$epoch.fromJson(
              (l$epoch as Map<String, dynamic>),
            ),
    );
  }

  final Query$EpochSummary$epoch? epoch;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$epoch = epoch;
    _resultData['epoch'] = l$epoch?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$epoch = epoch;
    return Object.hashAll([l$epoch]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$EpochSummary || runtimeType != other.runtimeType) {
      return false;
    }
    final l$epoch = epoch;
    final lOther$epoch = other.epoch;
    if (l$epoch != lOther$epoch) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryEpochSummary = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'EpochSummary'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'epochId')),
          type: NamedTypeNode(
            name: NameNode(value: 'UInt53'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'epoch'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'epochId'),
                value: VariableNode(name: NameNode(value: 'epochId')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'epochId'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'referenceGasPrice'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'totalTransactions'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'startTimestamp'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'endTimestamp'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$EpochSummary$epoch {
  Query$EpochSummary$epoch({
    required this.epochId,
    this.referenceGasPrice,
    this.totalTransactions,
    this.startTimestamp,
    this.endTimestamp,
  });

  factory Query$EpochSummary$epoch.fromJson(Map<String, dynamic> json) {
    final l$epochId = json['epochId'];
    final l$referenceGasPrice = json['referenceGasPrice'];
    final l$totalTransactions = json['totalTransactions'];
    final l$startTimestamp = json['startTimestamp'];
    final l$endTimestamp = json['endTimestamp'];
    return Query$EpochSummary$epoch(
      epochId: (l$epochId as int),
      referenceGasPrice: (l$referenceGasPrice as String?),
      totalTransactions: (l$totalTransactions as int?),
      startTimestamp: (l$startTimestamp as String?),
      endTimestamp: (l$endTimestamp as String?),
    );
  }

  final int epochId;

  final String? referenceGasPrice;

  final int? totalTransactions;

  final String? startTimestamp;

  final String? endTimestamp;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$epochId = epochId;
    _resultData['epochId'] = l$epochId;
    final l$referenceGasPrice = referenceGasPrice;
    _resultData['referenceGasPrice'] = l$referenceGasPrice;
    final l$totalTransactions = totalTransactions;
    _resultData['totalTransactions'] = l$totalTransactions;
    final l$startTimestamp = startTimestamp;
    _resultData['startTimestamp'] = l$startTimestamp;
    final l$endTimestamp = endTimestamp;
    _resultData['endTimestamp'] = l$endTimestamp;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$epochId = epochId;
    final l$referenceGasPrice = referenceGasPrice;
    final l$totalTransactions = totalTransactions;
    final l$startTimestamp = startTimestamp;
    final l$endTimestamp = endTimestamp;
    return Object.hashAll([
      l$epochId,
      l$referenceGasPrice,
      l$totalTransactions,
      l$startTimestamp,
      l$endTimestamp,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$EpochSummary$epoch ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$epochId = epochId;
    final lOther$epochId = other.epochId;
    if (l$epochId != lOther$epochId) {
      return false;
    }
    final l$referenceGasPrice = referenceGasPrice;
    final lOther$referenceGasPrice = other.referenceGasPrice;
    if (l$referenceGasPrice != lOther$referenceGasPrice) {
      return false;
    }
    final l$totalTransactions = totalTransactions;
    final lOther$totalTransactions = other.totalTransactions;
    if (l$totalTransactions != lOther$totalTransactions) {
      return false;
    }
    final l$startTimestamp = startTimestamp;
    final lOther$startTimestamp = other.startTimestamp;
    if (l$startTimestamp != lOther$startTimestamp) {
      return false;
    }
    final l$endTimestamp = endTimestamp;
    final lOther$endTimestamp = other.endTimestamp;
    if (l$endTimestamp != lOther$endTimestamp) {
      return false;
    }
    return true;
  }
}

class Variables$Query$ActiveValidators {
  factory Variables$Query$ActiveValidators({
    int? epochId,
    required int first,
    String? after,
  }) => Variables$Query$ActiveValidators._({
    if (epochId != null) r'epochId': epochId,
    r'first': first,
    if (after != null) r'after': after,
  });

  Variables$Query$ActiveValidators._(this._$data);

  factory Variables$Query$ActiveValidators.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('epochId')) {
      final l$epochId = data['epochId'];
      result$data['epochId'] = (l$epochId as int?);
    }
    final l$first = data['first'];
    result$data['first'] = (l$first as int);
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    return Variables$Query$ActiveValidators._(result$data);
  }

  Map<String, dynamic> _$data;

  int? get epochId => (_$data['epochId'] as int?);

  int get first => (_$data['first'] as int);

  String? get after => (_$data['after'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('epochId')) {
      final l$epochId = epochId;
      result$data['epochId'] = l$epochId;
    }
    final l$first = first;
    result$data['first'] = l$first;
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$ActiveValidators ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$epochId = epochId;
    final lOther$epochId = other.epochId;
    if (_$data.containsKey('epochId') != other._$data.containsKey('epochId')) {
      return false;
    }
    if (l$epochId != lOther$epochId) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$epochId = epochId;
    final l$first = first;
    final l$after = after;
    return Object.hashAll([
      _$data.containsKey('epochId') ? l$epochId : const {},
      l$first,
      _$data.containsKey('after') ? l$after : const {},
    ]);
  }
}

class Query$ActiveValidators {
  Query$ActiveValidators({this.epoch});

  factory Query$ActiveValidators.fromJson(Map<String, dynamic> json) {
    final l$epoch = json['epoch'];
    return Query$ActiveValidators(
      epoch: l$epoch == null
          ? null
          : Query$ActiveValidators$epoch.fromJson(
              (l$epoch as Map<String, dynamic>),
            ),
    );
  }

  final Query$ActiveValidators$epoch? epoch;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$epoch = epoch;
    _resultData['epoch'] = l$epoch?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$epoch = epoch;
    return Object.hashAll([l$epoch]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ActiveValidators || runtimeType != other.runtimeType) {
      return false;
    }
    final l$epoch = epoch;
    final lOther$epoch = other.epoch;
    if (l$epoch != lOther$epoch) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryActiveValidators = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ActiveValidators'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'epochId')),
          type: NamedTypeNode(
            name: NameNode(value: 'UInt53'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'epoch'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'epochId'),
                value: VariableNode(name: NameNode(value: 'epochId')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'validatorSet'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'activeValidators'),
                        alias: null,
                        arguments: [
                          ArgumentNode(
                            name: NameNode(value: 'first'),
                            value: VariableNode(name: NameNode(value: 'first')),
                          ),
                          ArgumentNode(
                            name: NameNode(value: 'after'),
                            value: VariableNode(name: NameNode(value: 'after')),
                          ),
                        ],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'pageInfo'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'hasNextPage'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'endCursor'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                ],
                              ),
                            ),
                            FieldNode(
                              name: NameNode(value: 'nodes'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'contents'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: SelectionSetNode(
                                      selections: [
                                        FieldNode(
                                          name: NameNode(value: 'json'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: null,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$ActiveValidators$epoch {
  Query$ActiveValidators$epoch({this.validatorSet});

  factory Query$ActiveValidators$epoch.fromJson(Map<String, dynamic> json) {
    final l$validatorSet = json['validatorSet'];
    return Query$ActiveValidators$epoch(
      validatorSet: l$validatorSet == null
          ? null
          : Query$ActiveValidators$epoch$validatorSet.fromJson(
              (l$validatorSet as Map<String, dynamic>),
            ),
    );
  }

  final Query$ActiveValidators$epoch$validatorSet? validatorSet;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$validatorSet = validatorSet;
    _resultData['validatorSet'] = l$validatorSet?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$validatorSet = validatorSet;
    return Object.hashAll([l$validatorSet]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ActiveValidators$epoch ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$validatorSet = validatorSet;
    final lOther$validatorSet = other.validatorSet;
    if (l$validatorSet != lOther$validatorSet) {
      return false;
    }
    return true;
  }
}

class Query$ActiveValidators$epoch$validatorSet {
  Query$ActiveValidators$epoch$validatorSet({this.activeValidators});

  factory Query$ActiveValidators$epoch$validatorSet.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$activeValidators = json['activeValidators'];
    return Query$ActiveValidators$epoch$validatorSet(
      activeValidators: l$activeValidators == null
          ? null
          : Query$ActiveValidators$epoch$validatorSet$activeValidators.fromJson(
              (l$activeValidators as Map<String, dynamic>),
            ),
    );
  }

  final Query$ActiveValidators$epoch$validatorSet$activeValidators?
  activeValidators;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$activeValidators = activeValidators;
    _resultData['activeValidators'] = l$activeValidators?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$activeValidators = activeValidators;
    return Object.hashAll([l$activeValidators]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ActiveValidators$epoch$validatorSet ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$activeValidators = activeValidators;
    final lOther$activeValidators = other.activeValidators;
    if (l$activeValidators != lOther$activeValidators) {
      return false;
    }
    return true;
  }
}

class Query$ActiveValidators$epoch$validatorSet$activeValidators {
  Query$ActiveValidators$epoch$validatorSet$activeValidators({
    required this.pageInfo,
    required this.nodes,
  });

  factory Query$ActiveValidators$epoch$validatorSet$activeValidators.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Query$ActiveValidators$epoch$validatorSet$activeValidators(
      pageInfo:
          Query$ActiveValidators$epoch$validatorSet$activeValidators$pageInfo.fromJson(
            (l$pageInfo as Map<String, dynamic>),
          ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) =>
                Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
    );
  }

  final Query$ActiveValidators$epoch$validatorSet$activeValidators$pageInfo
  pageInfo;

  final List<Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes>
  nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ActiveValidators$epoch$validatorSet$activeValidators ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$ActiveValidators$epoch$validatorSet$activeValidators$pageInfo {
  Query$ActiveValidators$epoch$validatorSet$activeValidators$pageInfo({
    required this.hasNextPage,
    this.endCursor,
  });

  factory Query$ActiveValidators$epoch$validatorSet$activeValidators$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    final l$endCursor = json['endCursor'];
    return Query$ActiveValidators$epoch$validatorSet$activeValidators$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$endCursor = endCursor;
    return Object.hashAll([l$hasNextPage, l$endCursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$ActiveValidators$epoch$validatorSet$activeValidators$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes {
  Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes({
    this.contents,
  });

  factory Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$contents = json['contents'];
    return Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes(
      contents: l$contents == null
          ? null
          : Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes$contents.fromJson(
              (l$contents as Map<String, dynamic>),
            ),
    );
  }

  final Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes$contents?
  contents;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$contents = contents;
    _resultData['contents'] = l$contents?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$contents = contents;
    return Object.hashAll([l$contents]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$contents = contents;
    final lOther$contents = other.contents;
    if (l$contents != lOther$contents) {
      return false;
    }
    return true;
  }
}

class Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes$contents {
  Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes$contents({
    this.json,
  });

  factory Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes$contents.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$json = json['json'];
    return Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes$contents(
      json: (l$json as Map<String, dynamic>?),
    );
  }

  final Map<String, dynamic>? json;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$json = json;
    _resultData['json'] = l$json;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$json = json;
    return Object.hashAll([l$json]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$ActiveValidators$epoch$validatorSet$activeValidators$nodes$contents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$json = json;
    final lOther$json = other.json;
    if (l$json != lOther$json) {
      return false;
    }
    return true;
  }
}

class Variables$Query$StakedSui {
  factory Variables$Query$StakedSui({
    required String owner,
    required int first,
    String? after,
  }) => Variables$Query$StakedSui._({
    r'owner': owner,
    r'first': first,
    if (after != null) r'after': after,
  });

  Variables$Query$StakedSui._(this._$data);

  factory Variables$Query$StakedSui.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$owner = data['owner'];
    result$data['owner'] = (l$owner as String);
    final l$first = data['first'];
    result$data['first'] = (l$first as int);
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    return Variables$Query$StakedSui._(result$data);
  }

  Map<String, dynamic> _$data;

  String get owner => (_$data['owner'] as String);

  int get first => (_$data['first'] as int);

  String? get after => (_$data['after'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$owner = owner;
    result$data['owner'] = l$owner;
    final l$first = first;
    result$data['first'] = l$first;
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$StakedSui ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$owner = owner;
    final lOther$owner = other.owner;
    if (l$owner != lOther$owner) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$owner = owner;
    final l$first = first;
    final l$after = after;
    return Object.hashAll([
      l$owner,
      l$first,
      _$data.containsKey('after') ? l$after : const {},
    ]);
  }
}

class Query$StakedSui {
  Query$StakedSui({this.address});

  factory Query$StakedSui.fromJson(Map<String, dynamic> json) {
    final l$address = json['address'];
    return Query$StakedSui(
      address: l$address == null
          ? null
          : Query$StakedSui$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
    );
  }

  final Query$StakedSui$address? address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$StakedSui || runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryStakedSui = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'StakedSui'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'owner')),
          type: NamedTypeNode(
            name: NameNode(value: 'SuiAddress'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'address'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'address'),
                value: VariableNode(name: NameNode(value: 'owner')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'objects'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'first'),
                      value: VariableNode(name: NameNode(value: 'first')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'after'),
                      value: VariableNode(name: NameNode(value: 'after')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'filter'),
                      value: ObjectValueNode(
                        fields: [
                          ObjectFieldNode(
                            name: NameNode(value: 'type'),
                            value: StringValueNode(
                              value: '0x3::staking_pool::StakedSui',
                              isBlock: false,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'pageInfo'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'hasNextPage'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'endCursor'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'nodes'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'address'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'contents'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'json'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$StakedSui$address {
  Query$StakedSui$address({this.objects});

  factory Query$StakedSui$address.fromJson(Map<String, dynamic> json) {
    final l$objects = json['objects'];
    return Query$StakedSui$address(
      objects: l$objects == null
          ? null
          : Query$StakedSui$address$objects.fromJson(
              (l$objects as Map<String, dynamic>),
            ),
    );
  }

  final Query$StakedSui$address$objects? objects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$objects = objects;
    _resultData['objects'] = l$objects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$objects = objects;
    return Object.hashAll([l$objects]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$StakedSui$address || runtimeType != other.runtimeType) {
      return false;
    }
    final l$objects = objects;
    final lOther$objects = other.objects;
    if (l$objects != lOther$objects) {
      return false;
    }
    return true;
  }
}

class Query$StakedSui$address$objects {
  Query$StakedSui$address$objects({
    required this.pageInfo,
    required this.nodes,
  });

  factory Query$StakedSui$address$objects.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Query$StakedSui$address$objects(
      pageInfo: Query$StakedSui$address$objects$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) => Query$StakedSui$address$objects$nodes.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Query$StakedSui$address$objects$pageInfo pageInfo;

  final List<Query$StakedSui$address$objects$nodes> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$StakedSui$address$objects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$StakedSui$address$objects$pageInfo {
  Query$StakedSui$address$objects$pageInfo({
    required this.hasNextPage,
    this.endCursor,
  });

  factory Query$StakedSui$address$objects$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    final l$endCursor = json['endCursor'];
    return Query$StakedSui$address$objects$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$endCursor = endCursor;
    return Object.hashAll([l$hasNextPage, l$endCursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$StakedSui$address$objects$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Query$StakedSui$address$objects$nodes {
  Query$StakedSui$address$objects$nodes({required this.address, this.contents});

  factory Query$StakedSui$address$objects$nodes.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$contents = json['contents'];
    return Query$StakedSui$address$objects$nodes(
      address: (l$address as String),
      contents: l$contents == null
          ? null
          : Query$StakedSui$address$objects$nodes$contents.fromJson(
              (l$contents as Map<String, dynamic>),
            ),
    );
  }

  final String address;

  final Query$StakedSui$address$objects$nodes$contents? contents;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$contents = contents;
    _resultData['contents'] = l$contents?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$contents = contents;
    return Object.hashAll([l$address, l$contents]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$StakedSui$address$objects$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$contents = contents;
    final lOther$contents = other.contents;
    if (l$contents != lOther$contents) {
      return false;
    }
    return true;
  }
}

class Query$StakedSui$address$objects$nodes$contents {
  Query$StakedSui$address$objects$nodes$contents({this.json});

  factory Query$StakedSui$address$objects$nodes$contents.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$json = json['json'];
    return Query$StakedSui$address$objects$nodes$contents(
      json: (l$json as Map<String, dynamic>?),
    );
  }

  final Map<String, dynamic>? json;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$json = json;
    _resultData['json'] = l$json;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$json = json;
    return Object.hashAll([l$json]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$StakedSui$address$objects$nodes$contents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$json = json;
    final lOther$json = other.json;
    if (l$json != lOther$json) {
      return false;
    }
    return true;
  }
}

class Variables$Query$EventsByModule {
  factory Variables$Query$EventsByModule({
    required String module,
    required int first,
    String? after,
  }) => Variables$Query$EventsByModule._({
    r'module': module,
    r'first': first,
    if (after != null) r'after': after,
  });

  Variables$Query$EventsByModule._(this._$data);

  factory Variables$Query$EventsByModule.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$module = data['module'];
    result$data['module'] = (l$module as String);
    final l$first = data['first'];
    result$data['first'] = (l$first as int);
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    return Variables$Query$EventsByModule._(result$data);
  }

  Map<String, dynamic> _$data;

  String get module => (_$data['module'] as String);

  int get first => (_$data['first'] as int);

  String? get after => (_$data['after'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$module = module;
    result$data['module'] = l$module;
    final l$first = first;
    result$data['first'] = l$first;
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$EventsByModule ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$module = module;
    final lOther$module = other.module;
    if (l$module != lOther$module) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$module = module;
    final l$first = first;
    final l$after = after;
    return Object.hashAll([
      l$module,
      l$first,
      _$data.containsKey('after') ? l$after : const {},
    ]);
  }
}

class Query$EventsByModule {
  Query$EventsByModule({this.events});

  factory Query$EventsByModule.fromJson(Map<String, dynamic> json) {
    final l$events = json['events'];
    return Query$EventsByModule(
      events: l$events == null
          ? null
          : Query$EventsByModule$events.fromJson(
              (l$events as Map<String, dynamic>),
            ),
    );
  }

  final Query$EventsByModule$events? events;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$events = events;
    _resultData['events'] = l$events?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$events = events;
    return Object.hashAll([l$events]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$EventsByModule || runtimeType != other.runtimeType) {
      return false;
    }
    final l$events = events;
    final lOther$events = other.events;
    if (l$events != lOther$events) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryEventsByModule = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'EventsByModule'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'module')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'events'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'first'),
                value: VariableNode(name: NameNode(value: 'first')),
              ),
              ArgumentNode(
                name: NameNode(value: 'after'),
                value: VariableNode(name: NameNode(value: 'after')),
              ),
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: ObjectValueNode(
                  fields: [
                    ObjectFieldNode(
                      name: NameNode(value: 'module'),
                      value: VariableNode(name: NameNode(value: 'module')),
                    ),
                  ],
                ),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'hasNextPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'endCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'nodes'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'transactionModule'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'name'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'sender'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'address'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'contents'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'type'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'repr'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                ],
                              ),
                            ),
                            FieldNode(
                              name: NameNode(value: 'json'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$EventsByModule$events {
  Query$EventsByModule$events({required this.pageInfo, required this.nodes});

  factory Query$EventsByModule$events.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$nodes = json['nodes'];
    return Query$EventsByModule$events(
      pageInfo: Query$EventsByModule$events$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) => Query$EventsByModule$events$nodes.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Query$EventsByModule$events$pageInfo pageInfo;

  final List<Query$EventsByModule$events$nodes> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$nodes = nodes;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$nodes.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$EventsByModule$events ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$EventsByModule$events$pageInfo {
  Query$EventsByModule$events$pageInfo({
    required this.hasNextPage,
    this.endCursor,
  });

  factory Query$EventsByModule$events$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    final l$endCursor = json['endCursor'];
    return Query$EventsByModule$events$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$endCursor = endCursor;
    return Object.hashAll([l$hasNextPage, l$endCursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$EventsByModule$events$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Query$EventsByModule$events$nodes {
  Query$EventsByModule$events$nodes({
    this.transactionModule,
    this.sender,
    this.contents,
  });

  factory Query$EventsByModule$events$nodes.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$transactionModule = json['transactionModule'];
    final l$sender = json['sender'];
    final l$contents = json['contents'];
    return Query$EventsByModule$events$nodes(
      transactionModule: l$transactionModule == null
          ? null
          : Query$EventsByModule$events$nodes$transactionModule.fromJson(
              (l$transactionModule as Map<String, dynamic>),
            ),
      sender: l$sender == null
          ? null
          : Query$EventsByModule$events$nodes$sender.fromJson(
              (l$sender as Map<String, dynamic>),
            ),
      contents: l$contents == null
          ? null
          : Query$EventsByModule$events$nodes$contents.fromJson(
              (l$contents as Map<String, dynamic>),
            ),
    );
  }

  final Query$EventsByModule$events$nodes$transactionModule? transactionModule;

  final Query$EventsByModule$events$nodes$sender? sender;

  final Query$EventsByModule$events$nodes$contents? contents;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transactionModule = transactionModule;
    _resultData['transactionModule'] = l$transactionModule?.toJson();
    final l$sender = sender;
    _resultData['sender'] = l$sender?.toJson();
    final l$contents = contents;
    _resultData['contents'] = l$contents?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transactionModule = transactionModule;
    final l$sender = sender;
    final l$contents = contents;
    return Object.hashAll([l$transactionModule, l$sender, l$contents]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$EventsByModule$events$nodes ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transactionModule = transactionModule;
    final lOther$transactionModule = other.transactionModule;
    if (l$transactionModule != lOther$transactionModule) {
      return false;
    }
    final l$sender = sender;
    final lOther$sender = other.sender;
    if (l$sender != lOther$sender) {
      return false;
    }
    final l$contents = contents;
    final lOther$contents = other.contents;
    if (l$contents != lOther$contents) {
      return false;
    }
    return true;
  }
}

class Query$EventsByModule$events$nodes$transactionModule {
  Query$EventsByModule$events$nodes$transactionModule({required this.name});

  factory Query$EventsByModule$events$nodes$transactionModule.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    return Query$EventsByModule$events$nodes$transactionModule(
      name: (l$name as String),
    );
  }

  final String name;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    return Object.hashAll([l$name]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$EventsByModule$events$nodes$transactionModule ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    return true;
  }
}

class Query$EventsByModule$events$nodes$sender {
  Query$EventsByModule$events$nodes$sender({required this.address});

  factory Query$EventsByModule$events$nodes$sender.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Query$EventsByModule$events$nodes$sender(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$EventsByModule$events$nodes$sender ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Query$EventsByModule$events$nodes$contents {
  Query$EventsByModule$events$nodes$contents({this.type, this.json});

  factory Query$EventsByModule$events$nodes$contents.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$type = json['type'];
    final l$json = json['json'];
    return Query$EventsByModule$events$nodes$contents(
      type: l$type == null
          ? null
          : Query$EventsByModule$events$nodes$contents$type.fromJson(
              (l$type as Map<String, dynamic>),
            ),
      json: (l$json as Map<String, dynamic>?),
    );
  }

  final Query$EventsByModule$events$nodes$contents$type? type;

  final Map<String, dynamic>? json;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$type = type;
    _resultData['type'] = l$type?.toJson();
    final l$json = json;
    _resultData['json'] = l$json;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$type = type;
    final l$json = json;
    return Object.hashAll([l$type, l$json]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$EventsByModule$events$nodes$contents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$json = json;
    final lOther$json = other.json;
    if (l$json != lOther$json) {
      return false;
    }
    return true;
  }
}

class Query$EventsByModule$events$nodes$contents$type {
  Query$EventsByModule$events$nodes$contents$type({required this.repr});

  factory Query$EventsByModule$events$nodes$contents$type.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$repr = json['repr'];
    return Query$EventsByModule$events$nodes$contents$type(
      repr: (l$repr as String),
    );
  }

  final String repr;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$repr = repr;
    _resultData['repr'] = l$repr;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$repr = repr;
    return Object.hashAll([l$repr]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$EventsByModule$events$nodes$contents$type ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repr = repr;
    final lOther$repr = other.repr;
    if (l$repr != lOther$repr) {
      return false;
    }
    return true;
  }
}

class Variables$Query$ResolveNameServiceAddress {
  factory Variables$Query$ResolveNameServiceAddress({required String name}) =>
      Variables$Query$ResolveNameServiceAddress._({r'name': name});

  Variables$Query$ResolveNameServiceAddress._(this._$data);

  factory Variables$Query$ResolveNameServiceAddress.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    return Variables$Query$ResolveNameServiceAddress._(result$data);
  }

  Map<String, dynamic> _$data;

  String get name => (_$data['name'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$name = name;
    result$data['name'] = l$name;
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$ResolveNameServiceAddress ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$name = name;
    return Object.hashAll([l$name]);
  }
}

class Query$ResolveNameServiceAddress {
  Query$ResolveNameServiceAddress({this.address});

  factory Query$ResolveNameServiceAddress.fromJson(Map<String, dynamic> json) {
    final l$address = json['address'];
    return Query$ResolveNameServiceAddress(
      address: l$address == null
          ? null
          : Query$ResolveNameServiceAddress$address.fromJson(
              (l$address as Map<String, dynamic>),
            ),
    );
  }

  final Query$ResolveNameServiceAddress$address? address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ResolveNameServiceAddress ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryResolveNameServiceAddress = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ResolveNameServiceAddress'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'name')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'address'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'name'),
                value: VariableNode(name: NameNode(value: 'name')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'address'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$ResolveNameServiceAddress$address {
  Query$ResolveNameServiceAddress$address({required this.address});

  factory Query$ResolveNameServiceAddress$address.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Query$ResolveNameServiceAddress$address(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ResolveNameServiceAddress$address ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Query$GetProtocolConfig {
  Query$GetProtocolConfig({this.protocolConfigs});

  factory Query$GetProtocolConfig.fromJson(Map<String, dynamic> json) {
    final l$protocolConfigs = json['protocolConfigs'];
    return Query$GetProtocolConfig(
      protocolConfigs: l$protocolConfigs == null
          ? null
          : Query$GetProtocolConfig$protocolConfigs.fromJson(
              (l$protocolConfigs as Map<String, dynamic>),
            ),
    );
  }

  final Query$GetProtocolConfig$protocolConfigs? protocolConfigs;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$protocolConfigs = protocolConfigs;
    _resultData['protocolConfigs'] = l$protocolConfigs?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$protocolConfigs = protocolConfigs;
    return Object.hashAll([l$protocolConfigs]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetProtocolConfig || runtimeType != other.runtimeType) {
      return false;
    }
    final l$protocolConfigs = protocolConfigs;
    final lOther$protocolConfigs = other.protocolConfigs;
    if (l$protocolConfigs != lOther$protocolConfigs) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryGetProtocolConfig = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetProtocolConfig'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'protocolConfigs'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'protocolVersion'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'configs'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'key'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'value'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'featureFlags'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'key'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'value'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$GetProtocolConfig$protocolConfigs {
  Query$GetProtocolConfig$protocolConfigs({
    required this.protocolVersion,
    required this.configs,
    required this.featureFlags,
  });

  factory Query$GetProtocolConfig$protocolConfigs.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$protocolVersion = json['protocolVersion'];
    final l$configs = json['configs'];
    final l$featureFlags = json['featureFlags'];
    return Query$GetProtocolConfig$protocolConfigs(
      protocolVersion: (l$protocolVersion as int),
      configs: (l$configs as List<dynamic>)
          .map(
            (e) => Query$GetProtocolConfig$protocolConfigs$configs.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      featureFlags: (l$featureFlags as List<dynamic>)
          .map(
            (e) =>
                Query$GetProtocolConfig$protocolConfigs$featureFlags.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
    );
  }

  final int protocolVersion;

  final List<Query$GetProtocolConfig$protocolConfigs$configs> configs;

  final List<Query$GetProtocolConfig$protocolConfigs$featureFlags> featureFlags;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$protocolVersion = protocolVersion;
    _resultData['protocolVersion'] = l$protocolVersion;
    final l$configs = configs;
    _resultData['configs'] = l$configs.map((e) => e.toJson()).toList();
    final l$featureFlags = featureFlags;
    _resultData['featureFlags'] = l$featureFlags
        .map((e) => e.toJson())
        .toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$protocolVersion = protocolVersion;
    final l$configs = configs;
    final l$featureFlags = featureFlags;
    return Object.hashAll([
      l$protocolVersion,
      Object.hashAll(l$configs.map((v) => v)),
      Object.hashAll(l$featureFlags.map((v) => v)),
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetProtocolConfig$protocolConfigs ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$protocolVersion = protocolVersion;
    final lOther$protocolVersion = other.protocolVersion;
    if (l$protocolVersion != lOther$protocolVersion) {
      return false;
    }
    final l$configs = configs;
    final lOther$configs = other.configs;
    if (l$configs.length != lOther$configs.length) {
      return false;
    }
    for (int i = 0; i < l$configs.length; i++) {
      final l$configs$entry = l$configs[i];
      final lOther$configs$entry = lOther$configs[i];
      if (l$configs$entry != lOther$configs$entry) {
        return false;
      }
    }
    final l$featureFlags = featureFlags;
    final lOther$featureFlags = other.featureFlags;
    if (l$featureFlags.length != lOther$featureFlags.length) {
      return false;
    }
    for (int i = 0; i < l$featureFlags.length; i++) {
      final l$featureFlags$entry = l$featureFlags[i];
      final lOther$featureFlags$entry = lOther$featureFlags[i];
      if (l$featureFlags$entry != lOther$featureFlags$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$GetProtocolConfig$protocolConfigs$configs {
  Query$GetProtocolConfig$protocolConfigs$configs({
    required this.key,
    this.value,
  });

  factory Query$GetProtocolConfig$protocolConfigs$configs.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$key = json['key'];
    final l$value = json['value'];
    return Query$GetProtocolConfig$protocolConfigs$configs(
      key: (l$key as String),
      value: (l$value as String?),
    );
  }

  final String key;

  final String? value;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$key = key;
    _resultData['key'] = l$key;
    final l$value = value;
    _resultData['value'] = l$value;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    return Object.hashAll([l$key, l$value]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetProtocolConfig$protocolConfigs$configs ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
      return false;
    }
    return true;
  }
}

class Query$GetProtocolConfig$protocolConfigs$featureFlags {
  Query$GetProtocolConfig$protocolConfigs$featureFlags({
    required this.key,
    required this.value,
  });

  factory Query$GetProtocolConfig$protocolConfigs$featureFlags.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$key = json['key'];
    final l$value = json['value'];
    return Query$GetProtocolConfig$protocolConfigs$featureFlags(
      key: (l$key as String),
      value: (l$value as bool),
    );
  }

  final String key;

  final bool value;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$key = key;
    _resultData['key'] = l$key;
    final l$value = value;
    _resultData['value'] = l$value;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    return Object.hashAll([l$key, l$value]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetProtocolConfig$protocolConfigs$featureFlags ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
      return false;
    }
    return true;
  }
}

class Variables$Query$ListTransactions {
  factory Variables$Query$ListTransactions({
    Input$TransactionFilter? filter,
    int? first,
    String? after,
    int? last,
    String? before,
    bool? includeEffects,
    bool? includeEvents,
    bool? includeBalanceChanges,
    bool? includeEffectsJson,
    bool? includeBcs,
    bool? includeTransaction,
  }) => Variables$Query$ListTransactions._({
    if (filter != null) r'filter': filter,
    if (first != null) r'first': first,
    if (after != null) r'after': after,
    if (last != null) r'last': last,
    if (before != null) r'before': before,
    if (includeEffects != null) r'includeEffects': includeEffects,
    if (includeEvents != null) r'includeEvents': includeEvents,
    if (includeBalanceChanges != null)
      r'includeBalanceChanges': includeBalanceChanges,
    if (includeEffectsJson != null) r'includeEffectsJson': includeEffectsJson,
    if (includeBcs != null) r'includeBcs': includeBcs,
    if (includeTransaction != null) r'includeTransaction': includeTransaction,
  });

  Variables$Query$ListTransactions._(this._$data);

  factory Variables$Query$ListTransactions.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$TransactionFilter.fromJson(
              (l$filter as Map<String, dynamic>),
            );
    }
    if (data.containsKey('first')) {
      final l$first = data['first'];
      result$data['first'] = (l$first as int?);
    }
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    if (data.containsKey('last')) {
      final l$last = data['last'];
      result$data['last'] = (l$last as int?);
    }
    if (data.containsKey('before')) {
      final l$before = data['before'];
      result$data['before'] = (l$before as String?);
    }
    if (data.containsKey('includeEffects')) {
      final l$includeEffects = data['includeEffects'];
      result$data['includeEffects'] = (l$includeEffects as bool?);
    }
    if (data.containsKey('includeEvents')) {
      final l$includeEvents = data['includeEvents'];
      result$data['includeEvents'] = (l$includeEvents as bool?);
    }
    if (data.containsKey('includeBalanceChanges')) {
      final l$includeBalanceChanges = data['includeBalanceChanges'];
      result$data['includeBalanceChanges'] = (l$includeBalanceChanges as bool?);
    }
    if (data.containsKey('includeEffectsJson')) {
      final l$includeEffectsJson = data['includeEffectsJson'];
      result$data['includeEffectsJson'] = (l$includeEffectsJson as bool?);
    }
    if (data.containsKey('includeBcs')) {
      final l$includeBcs = data['includeBcs'];
      result$data['includeBcs'] = (l$includeBcs as bool?);
    }
    if (data.containsKey('includeTransaction')) {
      final l$includeTransaction = data['includeTransaction'];
      result$data['includeTransaction'] = (l$includeTransaction as bool?);
    }
    return Variables$Query$ListTransactions._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$TransactionFilter? get filter =>
      (_$data['filter'] as Input$TransactionFilter?);

  int? get first => (_$data['first'] as int?);

  String? get after => (_$data['after'] as String?);

  int? get last => (_$data['last'] as int?);

  String? get before => (_$data['before'] as String?);

  bool? get includeEffects => (_$data['includeEffects'] as bool?);

  bool? get includeEvents => (_$data['includeEvents'] as bool?);

  bool? get includeBalanceChanges => (_$data['includeBalanceChanges'] as bool?);

  bool? get includeEffectsJson => (_$data['includeEffectsJson'] as bool?);

  bool? get includeBcs => (_$data['includeBcs'] as bool?);

  bool? get includeTransaction => (_$data['includeTransaction'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    if (_$data.containsKey('first')) {
      final l$first = first;
      result$data['first'] = l$first;
    }
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    if (_$data.containsKey('last')) {
      final l$last = last;
      result$data['last'] = l$last;
    }
    if (_$data.containsKey('before')) {
      final l$before = before;
      result$data['before'] = l$before;
    }
    if (_$data.containsKey('includeEffects')) {
      final l$includeEffects = includeEffects;
      result$data['includeEffects'] = l$includeEffects;
    }
    if (_$data.containsKey('includeEvents')) {
      final l$includeEvents = includeEvents;
      result$data['includeEvents'] = l$includeEvents;
    }
    if (_$data.containsKey('includeBalanceChanges')) {
      final l$includeBalanceChanges = includeBalanceChanges;
      result$data['includeBalanceChanges'] = l$includeBalanceChanges;
    }
    if (_$data.containsKey('includeEffectsJson')) {
      final l$includeEffectsJson = includeEffectsJson;
      result$data['includeEffectsJson'] = l$includeEffectsJson;
    }
    if (_$data.containsKey('includeBcs')) {
      final l$includeBcs = includeBcs;
      result$data['includeBcs'] = l$includeBcs;
    }
    if (_$data.containsKey('includeTransaction')) {
      final l$includeTransaction = includeTransaction;
      result$data['includeTransaction'] = l$includeTransaction;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$ListTransactions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (_$data.containsKey('first') != other._$data.containsKey('first')) {
      return false;
    }
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    final l$last = last;
    final lOther$last = other.last;
    if (_$data.containsKey('last') != other._$data.containsKey('last')) {
      return false;
    }
    if (l$last != lOther$last) {
      return false;
    }
    final l$before = before;
    final lOther$before = other.before;
    if (_$data.containsKey('before') != other._$data.containsKey('before')) {
      return false;
    }
    if (l$before != lOther$before) {
      return false;
    }
    final l$includeEffects = includeEffects;
    final lOther$includeEffects = other.includeEffects;
    if (_$data.containsKey('includeEffects') !=
        other._$data.containsKey('includeEffects')) {
      return false;
    }
    if (l$includeEffects != lOther$includeEffects) {
      return false;
    }
    final l$includeEvents = includeEvents;
    final lOther$includeEvents = other.includeEvents;
    if (_$data.containsKey('includeEvents') !=
        other._$data.containsKey('includeEvents')) {
      return false;
    }
    if (l$includeEvents != lOther$includeEvents) {
      return false;
    }
    final l$includeBalanceChanges = includeBalanceChanges;
    final lOther$includeBalanceChanges = other.includeBalanceChanges;
    if (_$data.containsKey('includeBalanceChanges') !=
        other._$data.containsKey('includeBalanceChanges')) {
      return false;
    }
    if (l$includeBalanceChanges != lOther$includeBalanceChanges) {
      return false;
    }
    final l$includeEffectsJson = includeEffectsJson;
    final lOther$includeEffectsJson = other.includeEffectsJson;
    if (_$data.containsKey('includeEffectsJson') !=
        other._$data.containsKey('includeEffectsJson')) {
      return false;
    }
    if (l$includeEffectsJson != lOther$includeEffectsJson) {
      return false;
    }
    final l$includeBcs = includeBcs;
    final lOther$includeBcs = other.includeBcs;
    if (_$data.containsKey('includeBcs') !=
        other._$data.containsKey('includeBcs')) {
      return false;
    }
    if (l$includeBcs != lOther$includeBcs) {
      return false;
    }
    final l$includeTransaction = includeTransaction;
    final lOther$includeTransaction = other.includeTransaction;
    if (_$data.containsKey('includeTransaction') !=
        other._$data.containsKey('includeTransaction')) {
      return false;
    }
    if (l$includeTransaction != lOther$includeTransaction) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    final l$first = first;
    final l$after = after;
    final l$last = last;
    final l$before = before;
    final l$includeEffects = includeEffects;
    final l$includeEvents = includeEvents;
    final l$includeBalanceChanges = includeBalanceChanges;
    final l$includeEffectsJson = includeEffectsJson;
    final l$includeBcs = includeBcs;
    final l$includeTransaction = includeTransaction;
    return Object.hashAll([
      _$data.containsKey('filter') ? l$filter : const {},
      _$data.containsKey('first') ? l$first : const {},
      _$data.containsKey('after') ? l$after : const {},
      _$data.containsKey('last') ? l$last : const {},
      _$data.containsKey('before') ? l$before : const {},
      _$data.containsKey('includeEffects') ? l$includeEffects : const {},
      _$data.containsKey('includeEvents') ? l$includeEvents : const {},
      _$data.containsKey('includeBalanceChanges')
          ? l$includeBalanceChanges
          : const {},
      _$data.containsKey('includeEffectsJson')
          ? l$includeEffectsJson
          : const {},
      _$data.containsKey('includeBcs') ? l$includeBcs : const {},
      _$data.containsKey('includeTransaction')
          ? l$includeTransaction
          : const {},
    ]);
  }
}

class Query$ListTransactions {
  Query$ListTransactions({this.transactions});

  factory Query$ListTransactions.fromJson(Map<String, dynamic> json) {
    final l$transactions = json['transactions'];
    return Query$ListTransactions(
      transactions: l$transactions == null
          ? null
          : Query$ListTransactions$transactions.fromJson(
              (l$transactions as Map<String, dynamic>),
            ),
    );
  }

  final Query$ListTransactions$transactions? transactions;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transactions = transactions;
    _resultData['transactions'] = l$transactions?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transactions = transactions;
    return Object.hashAll([l$transactions]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListTransactions || runtimeType != other.runtimeType) {
      return false;
    }
    final l$transactions = transactions;
    final lOther$transactions = other.transactions;
    if (l$transactions != lOther$transactions) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryListTransactions = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ListTransactions'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'TransactionFilter'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'last')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'before')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEffects')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEvents')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'includeBalanceChanges'),
          ),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEffectsJson')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeBcs')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeTransaction')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'transactions'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
              ArgumentNode(
                name: NameNode(value: 'first'),
                value: VariableNode(name: NameNode(value: 'first')),
              ),
              ArgumentNode(
                name: NameNode(value: 'after'),
                value: VariableNode(name: NameNode(value: 'after')),
              ),
              ArgumentNode(
                name: NameNode(value: 'last'),
                value: VariableNode(name: NameNode(value: 'last')),
              ),
              ArgumentNode(
                name: NameNode(value: 'before'),
                value: VariableNode(name: NameNode(value: 'before')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'hasNextPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'hasPreviousPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'startCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'endCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'edges'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'cursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'nodes'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'CoreTransactionFields'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreTransactionFields,
    fragmentDefinitionCoreBalanceChangePage,
    fragmentDefinitionCoreEventPage,
  ],
);

class Query$ListTransactions$transactions {
  Query$ListTransactions$transactions({
    required this.pageInfo,
    required this.edges,
    required this.nodes,
  });

  factory Query$ListTransactions$transactions.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$edges = json['edges'];
    final l$nodes = json['nodes'];
    return Query$ListTransactions$transactions(
      pageInfo: Query$ListTransactions$transactions$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      edges: (l$edges as List<dynamic>)
          .map(
            (e) => Query$ListTransactions$transactions$edges.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) => Fragment$CoreTransactionFields.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Query$ListTransactions$transactions$pageInfo pageInfo;

  final List<Query$ListTransactions$transactions$edges> edges;

  final List<Fragment$CoreTransactionFields> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$edges = edges;
    _resultData['edges'] = l$edges.map((e) => e.toJson()).toList();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$edges = edges;
    final l$nodes = nodes;
    return Object.hashAll([
      l$pageInfo,
      Object.hashAll(l$edges.map((v) => v)),
      Object.hashAll(l$nodes.map((v) => v)),
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListTransactions$transactions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$edges = edges;
    final lOther$edges = other.edges;
    if (l$edges.length != lOther$edges.length) {
      return false;
    }
    for (int i = 0; i < l$edges.length; i++) {
      final l$edges$entry = l$edges[i];
      final lOther$edges$entry = lOther$edges[i];
      if (l$edges$entry != lOther$edges$entry) {
        return false;
      }
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$ListTransactions$transactions$pageInfo {
  Query$ListTransactions$transactions$pageInfo({
    required this.hasNextPage,
    required this.hasPreviousPage,
    this.startCursor,
    this.endCursor,
  });

  factory Query$ListTransactions$transactions$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    final l$hasPreviousPage = json['hasPreviousPage'];
    final l$startCursor = json['startCursor'];
    final l$endCursor = json['endCursor'];
    return Query$ListTransactions$transactions$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      hasPreviousPage: (l$hasPreviousPage as bool),
      startCursor: (l$startCursor as String?),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final bool hasPreviousPage;

  final String? startCursor;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    _resultData['hasPreviousPage'] = l$hasPreviousPage;
    final l$startCursor = startCursor;
    _resultData['startCursor'] = l$startCursor;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    final l$startCursor = startCursor;
    final l$endCursor = endCursor;
    return Object.hashAll([
      l$hasNextPage,
      l$hasPreviousPage,
      l$startCursor,
      l$endCursor,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListTransactions$transactions$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$hasPreviousPage = hasPreviousPage;
    final lOther$hasPreviousPage = other.hasPreviousPage;
    if (l$hasPreviousPage != lOther$hasPreviousPage) {
      return false;
    }
    final l$startCursor = startCursor;
    final lOther$startCursor = other.startCursor;
    if (l$startCursor != lOther$startCursor) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Query$ListTransactions$transactions$edges {
  Query$ListTransactions$transactions$edges({required this.cursor});

  factory Query$ListTransactions$transactions$edges.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$cursor = json['cursor'];
    return Query$ListTransactions$transactions$edges(
      cursor: (l$cursor as String),
    );
  }

  final String cursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cursor = cursor;
    _resultData['cursor'] = l$cursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cursor = cursor;
    return Object.hashAll([l$cursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListTransactions$transactions$edges ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cursor = cursor;
    final lOther$cursor = other.cursor;
    if (l$cursor != lOther$cursor) {
      return false;
    }
    return true;
  }
}

class Variables$Query$ListEvents {
  factory Variables$Query$ListEvents({
    Input$EventFilter? filter,
    int? first,
    String? after,
    int? last,
    String? before,
  }) => Variables$Query$ListEvents._({
    if (filter != null) r'filter': filter,
    if (first != null) r'first': first,
    if (after != null) r'after': after,
    if (last != null) r'last': last,
    if (before != null) r'before': before,
  });

  Variables$Query$ListEvents._(this._$data);

  factory Variables$Query$ListEvents.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$EventFilter.fromJson((l$filter as Map<String, dynamic>));
    }
    if (data.containsKey('first')) {
      final l$first = data['first'];
      result$data['first'] = (l$first as int?);
    }
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    if (data.containsKey('last')) {
      final l$last = data['last'];
      result$data['last'] = (l$last as int?);
    }
    if (data.containsKey('before')) {
      final l$before = data['before'];
      result$data['before'] = (l$before as String?);
    }
    return Variables$Query$ListEvents._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$EventFilter? get filter => (_$data['filter'] as Input$EventFilter?);

  int? get first => (_$data['first'] as int?);

  String? get after => (_$data['after'] as String?);

  int? get last => (_$data['last'] as int?);

  String? get before => (_$data['before'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    if (_$data.containsKey('first')) {
      final l$first = first;
      result$data['first'] = l$first;
    }
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    if (_$data.containsKey('last')) {
      final l$last = last;
      result$data['last'] = l$last;
    }
    if (_$data.containsKey('before')) {
      final l$before = before;
      result$data['before'] = l$before;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$ListEvents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (_$data.containsKey('first') != other._$data.containsKey('first')) {
      return false;
    }
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    final l$last = last;
    final lOther$last = other.last;
    if (_$data.containsKey('last') != other._$data.containsKey('last')) {
      return false;
    }
    if (l$last != lOther$last) {
      return false;
    }
    final l$before = before;
    final lOther$before = other.before;
    if (_$data.containsKey('before') != other._$data.containsKey('before')) {
      return false;
    }
    if (l$before != lOther$before) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    final l$first = first;
    final l$after = after;
    final l$last = last;
    final l$before = before;
    return Object.hashAll([
      _$data.containsKey('filter') ? l$filter : const {},
      _$data.containsKey('first') ? l$first : const {},
      _$data.containsKey('after') ? l$after : const {},
      _$data.containsKey('last') ? l$last : const {},
      _$data.containsKey('before') ? l$before : const {},
    ]);
  }
}

class Query$ListEvents {
  Query$ListEvents({this.events});

  factory Query$ListEvents.fromJson(Map<String, dynamic> json) {
    final l$events = json['events'];
    return Query$ListEvents(
      events: l$events == null
          ? null
          : Query$ListEvents$events.fromJson(
              (l$events as Map<String, dynamic>),
            ),
    );
  }

  final Query$ListEvents$events? events;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$events = events;
    _resultData['events'] = l$events?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$events = events;
    return Object.hashAll([l$events]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListEvents || runtimeType != other.runtimeType) {
      return false;
    }
    final l$events = events;
    final lOther$events = other.events;
    if (l$events != lOther$events) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryListEvents = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ListEvents'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'EventFilter'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'last')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'before')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'events'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
              ArgumentNode(
                name: NameNode(value: 'first'),
                value: VariableNode(name: NameNode(value: 'first')),
              ),
              ArgumentNode(
                name: NameNode(value: 'after'),
                value: VariableNode(name: NameNode(value: 'after')),
              ),
              ArgumentNode(
                name: NameNode(value: 'last'),
                value: VariableNode(name: NameNode(value: 'last')),
              ),
              ArgumentNode(
                name: NameNode(value: 'before'),
                value: VariableNode(name: NameNode(value: 'before')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'hasNextPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'hasPreviousPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'startCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'endCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'edges'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'cursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'nodes'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'CoreListedEvent'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreListedEvent,
  ],
);

class Query$ListEvents$events {
  Query$ListEvents$events({
    required this.pageInfo,
    required this.edges,
    required this.nodes,
  });

  factory Query$ListEvents$events.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$edges = json['edges'];
    final l$nodes = json['nodes'];
    return Query$ListEvents$events(
      pageInfo: Query$ListEvents$events$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      edges: (l$edges as List<dynamic>)
          .map(
            (e) => Query$ListEvents$events$edges.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      nodes: (l$nodes as List<dynamic>)
          .map(
            (e) =>
                Fragment$CoreListedEvent.fromJson((e as Map<String, dynamic>)),
          )
          .toList(),
    );
  }

  final Query$ListEvents$events$pageInfo pageInfo;

  final List<Query$ListEvents$events$edges> edges;

  final List<Fragment$CoreListedEvent> nodes;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$edges = edges;
    _resultData['edges'] = l$edges.map((e) => e.toJson()).toList();
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$edges = edges;
    final l$nodes = nodes;
    return Object.hashAll([
      l$pageInfo,
      Object.hashAll(l$edges.map((v) => v)),
      Object.hashAll(l$nodes.map((v) => v)),
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListEvents$events || runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$edges = edges;
    final lOther$edges = other.edges;
    if (l$edges.length != lOther$edges.length) {
      return false;
    }
    for (int i = 0; i < l$edges.length; i++) {
      final l$edges$entry = l$edges[i];
      final lOther$edges$entry = lOther$edges[i];
      if (l$edges$entry != lOther$edges$entry) {
        return false;
      }
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$ListEvents$events$pageInfo {
  Query$ListEvents$events$pageInfo({
    required this.hasNextPage,
    required this.hasPreviousPage,
    this.startCursor,
    this.endCursor,
  });

  factory Query$ListEvents$events$pageInfo.fromJson(Map<String, dynamic> json) {
    final l$hasNextPage = json['hasNextPage'];
    final l$hasPreviousPage = json['hasPreviousPage'];
    final l$startCursor = json['startCursor'];
    final l$endCursor = json['endCursor'];
    return Query$ListEvents$events$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      hasPreviousPage: (l$hasPreviousPage as bool),
      startCursor: (l$startCursor as String?),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final bool hasPreviousPage;

  final String? startCursor;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    _resultData['hasPreviousPage'] = l$hasPreviousPage;
    final l$startCursor = startCursor;
    _resultData['startCursor'] = l$startCursor;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    final l$startCursor = startCursor;
    final l$endCursor = endCursor;
    return Object.hashAll([
      l$hasNextPage,
      l$hasPreviousPage,
      l$startCursor,
      l$endCursor,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListEvents$events$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$hasPreviousPage = hasPreviousPage;
    final lOther$hasPreviousPage = other.hasPreviousPage;
    if (l$hasPreviousPage != lOther$hasPreviousPage) {
      return false;
    }
    final l$startCursor = startCursor;
    final lOther$startCursor = other.startCursor;
    if (l$startCursor != lOther$startCursor) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Query$ListEvents$events$edges {
  Query$ListEvents$events$edges({required this.cursor});

  factory Query$ListEvents$events$edges.fromJson(Map<String, dynamic> json) {
    final l$cursor = json['cursor'];
    return Query$ListEvents$events$edges(cursor: (l$cursor as String));
  }

  final String cursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cursor = cursor;
    _resultData['cursor'] = l$cursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cursor = cursor;
    return Object.hashAll([l$cursor]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListEvents$events$edges ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cursor = cursor;
    final lOther$cursor = other.cursor;
    if (l$cursor != lOther$cursor) {
      return false;
    }
    return true;
  }
}

class Variables$Query$ResolveTransaction {
  factory Variables$Query$ResolveTransaction({
    required Map<String, dynamic> transaction,
    bool? doGasSelection,
    bool? checksEnabled,
  }) => Variables$Query$ResolveTransaction._({
    r'transaction': transaction,
    if (doGasSelection != null) r'doGasSelection': doGasSelection,
    if (checksEnabled != null) r'checksEnabled': checksEnabled,
  });

  Variables$Query$ResolveTransaction._(this._$data);

  factory Variables$Query$ResolveTransaction.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$transaction = data['transaction'];
    result$data['transaction'] = (l$transaction as Map<String, dynamic>);
    if (data.containsKey('doGasSelection')) {
      final l$doGasSelection = data['doGasSelection'];
      result$data['doGasSelection'] = (l$doGasSelection as bool?);
    }
    if (data.containsKey('checksEnabled')) {
      final l$checksEnabled = data['checksEnabled'];
      result$data['checksEnabled'] = (l$checksEnabled as bool?);
    }
    return Variables$Query$ResolveTransaction._(result$data);
  }

  Map<String, dynamic> _$data;

  Map<String, dynamic> get transaction =>
      (_$data['transaction'] as Map<String, dynamic>);

  bool? get doGasSelection => (_$data['doGasSelection'] as bool?);

  bool? get checksEnabled => (_$data['checksEnabled'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$transaction = transaction;
    result$data['transaction'] = l$transaction;
    if (_$data.containsKey('doGasSelection')) {
      final l$doGasSelection = doGasSelection;
      result$data['doGasSelection'] = l$doGasSelection;
    }
    if (_$data.containsKey('checksEnabled')) {
      final l$checksEnabled = checksEnabled;
      result$data['checksEnabled'] = l$checksEnabled;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$ResolveTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transaction = transaction;
    final lOther$transaction = other.transaction;
    if (l$transaction != lOther$transaction) {
      return false;
    }
    final l$doGasSelection = doGasSelection;
    final lOther$doGasSelection = other.doGasSelection;
    if (_$data.containsKey('doGasSelection') !=
        other._$data.containsKey('doGasSelection')) {
      return false;
    }
    if (l$doGasSelection != lOther$doGasSelection) {
      return false;
    }
    final l$checksEnabled = checksEnabled;
    final lOther$checksEnabled = other.checksEnabled;
    if (_$data.containsKey('checksEnabled') !=
        other._$data.containsKey('checksEnabled')) {
      return false;
    }
    if (l$checksEnabled != lOther$checksEnabled) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$transaction = transaction;
    final l$doGasSelection = doGasSelection;
    final l$checksEnabled = checksEnabled;
    return Object.hashAll([
      l$transaction,
      _$data.containsKey('doGasSelection') ? l$doGasSelection : const {},
      _$data.containsKey('checksEnabled') ? l$checksEnabled : const {},
    ]);
  }
}

class Query$ResolveTransaction {
  Query$ResolveTransaction({required this.simulateTransaction});

  factory Query$ResolveTransaction.fromJson(Map<String, dynamic> json) {
    final l$simulateTransaction = json['simulateTransaction'];
    return Query$ResolveTransaction(
      simulateTransaction:
          Query$ResolveTransaction$simulateTransaction.fromJson(
            (l$simulateTransaction as Map<String, dynamic>),
          ),
    );
  }

  final Query$ResolveTransaction$simulateTransaction simulateTransaction;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$simulateTransaction = simulateTransaction;
    _resultData['simulateTransaction'] = l$simulateTransaction.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$simulateTransaction = simulateTransaction;
    return Object.hashAll([l$simulateTransaction]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ResolveTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$simulateTransaction = simulateTransaction;
    final lOther$simulateTransaction = other.simulateTransaction;
    if (l$simulateTransaction != lOther$simulateTransaction) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryResolveTransaction = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ResolveTransaction'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'transaction')),
          type: NamedTypeNode(name: NameNode(value: 'JSON'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'doGasSelection')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: true)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'checksEnabled')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: true)),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'simulateTransaction'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'transaction'),
                value: VariableNode(name: NameNode(value: 'transaction')),
              ),
              ArgumentNode(
                name: NameNode(value: 'doGasSelection'),
                value: VariableNode(name: NameNode(value: 'doGasSelection')),
              ),
              ArgumentNode(
                name: NameNode(value: 'checksEnabled'),
                value: VariableNode(name: NameNode(value: 'checksEnabled')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'effects'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'transaction'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'transactionBcs'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'effects'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'epoch'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: SelectionSetNode(
                                      selections: [
                                        FieldNode(
                                          name: NameNode(value: 'epochId'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: null,
                                        ),
                                      ],
                                    ),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'status'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'executionError'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: SelectionSetNode(
                                      selections: [
                                        FieldNode(
                                          name: NameNode(value: 'message'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: null,
                                        ),
                                        FieldNode(
                                          name: NameNode(value: 'abortCode'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: null,
                                        ),
                                        FieldNode(
                                          name: NameNode(value: 'identifier'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: null,
                                        ),
                                        FieldNode(
                                          name: NameNode(value: 'constant'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: null,
                                        ),
                                        FieldNode(
                                          name: NameNode(
                                            value: 'sourceLineNumber',
                                          ),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: null,
                                        ),
                                        FieldNode(
                                          name: NameNode(
                                            value: 'instructionOffset',
                                          ),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: null,
                                        ),
                                        FieldNode(
                                          name: NameNode(value: 'module'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: SelectionSetNode(
                                            selections: [
                                              FieldNode(
                                                name: NameNode(value: 'name'),
                                                alias: null,
                                                arguments: [],
                                                directives: [],
                                                selectionSet: null,
                                              ),
                                              FieldNode(
                                                name: NameNode(
                                                  value: 'package',
                                                ),
                                                alias: null,
                                                arguments: [],
                                                directives: [],
                                                selectionSet: SelectionSetNode(
                                                  selections: [
                                                    FieldNode(
                                                      name: NameNode(
                                                        value: 'address',
                                                      ),
                                                      alias: null,
                                                      arguments: [],
                                                      directives: [],
                                                      selectionSet: null,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        FieldNode(
                                          name: NameNode(value: 'function'),
                                          alias: null,
                                          arguments: [],
                                          directives: [],
                                          selectionSet: SelectionSetNode(
                                            selections: [
                                              FieldNode(
                                                name: NameNode(value: 'name'),
                                                alias: null,
                                                arguments: [],
                                                directives: [],
                                                selectionSet: null,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$ResolveTransaction$simulateTransaction {
  Query$ResolveTransaction$simulateTransaction({this.effects});

  factory Query$ResolveTransaction$simulateTransaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$effects = json['effects'];
    return Query$ResolveTransaction$simulateTransaction(
      effects: l$effects == null
          ? null
          : Query$ResolveTransaction$simulateTransaction$effects.fromJson(
              (l$effects as Map<String, dynamic>),
            ),
    );
  }

  final Query$ResolveTransaction$simulateTransaction$effects? effects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$effects = effects;
    _resultData['effects'] = l$effects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$effects = effects;
    return Object.hashAll([l$effects]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ResolveTransaction$simulateTransaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$effects = effects;
    final lOther$effects = other.effects;
    if (l$effects != lOther$effects) {
      return false;
    }
    return true;
  }
}

class Query$ResolveTransaction$simulateTransaction$effects {
  Query$ResolveTransaction$simulateTransaction$effects({this.transaction});

  factory Query$ResolveTransaction$simulateTransaction$effects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$transaction = json['transaction'];
    return Query$ResolveTransaction$simulateTransaction$effects(
      transaction: l$transaction == null
          ? null
          : Query$ResolveTransaction$simulateTransaction$effects$transaction.fromJson(
              (l$transaction as Map<String, dynamic>),
            ),
    );
  }

  final Query$ResolveTransaction$simulateTransaction$effects$transaction?
  transaction;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transaction = transaction;
    _resultData['transaction'] = l$transaction?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transaction = transaction;
    return Object.hashAll([l$transaction]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ResolveTransaction$simulateTransaction$effects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transaction = transaction;
    final lOther$transaction = other.transaction;
    if (l$transaction != lOther$transaction) {
      return false;
    }
    return true;
  }
}

class Query$ResolveTransaction$simulateTransaction$effects$transaction {
  Query$ResolveTransaction$simulateTransaction$effects$transaction({
    this.transactionBcs,
    this.effects,
  });

  factory Query$ResolveTransaction$simulateTransaction$effects$transaction.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$transactionBcs = json['transactionBcs'];
    final l$effects = json['effects'];
    return Query$ResolveTransaction$simulateTransaction$effects$transaction(
      transactionBcs: (l$transactionBcs as String?),
      effects: l$effects == null
          ? null
          : Query$ResolveTransaction$simulateTransaction$effects$transaction$effects.fromJson(
              (l$effects as Map<String, dynamic>),
            ),
    );
  }

  final String? transactionBcs;

  final Query$ResolveTransaction$simulateTransaction$effects$transaction$effects?
  effects;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transactionBcs = transactionBcs;
    _resultData['transactionBcs'] = l$transactionBcs;
    final l$effects = effects;
    _resultData['effects'] = l$effects?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transactionBcs = transactionBcs;
    final l$effects = effects;
    return Object.hashAll([l$transactionBcs, l$effects]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$ResolveTransaction$simulateTransaction$effects$transaction ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transactionBcs = transactionBcs;
    final lOther$transactionBcs = other.transactionBcs;
    if (l$transactionBcs != lOther$transactionBcs) {
      return false;
    }
    final l$effects = effects;
    final lOther$effects = other.effects;
    if (l$effects != lOther$effects) {
      return false;
    }
    return true;
  }
}

class Query$ResolveTransaction$simulateTransaction$effects$transaction$effects {
  Query$ResolveTransaction$simulateTransaction$effects$transaction$effects({
    this.epoch,
    this.status,
    this.executionError,
  });

  factory Query$ResolveTransaction$simulateTransaction$effects$transaction$effects.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$epoch = json['epoch'];
    final l$status = json['status'];
    final l$executionError = json['executionError'];
    return Query$ResolveTransaction$simulateTransaction$effects$transaction$effects(
      epoch: l$epoch == null
          ? null
          : Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$epoch.fromJson(
              (l$epoch as Map<String, dynamic>),
            ),
      status: l$status == null
          ? null
          : fromJson$Enum$ExecutionStatus((l$status as String)),
      executionError: l$executionError == null
          ? null
          : Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError.fromJson(
              (l$executionError as Map<String, dynamic>),
            ),
    );
  }

  final Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$epoch?
  epoch;

  final Enum$ExecutionStatus? status;

  final Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError?
  executionError;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$epoch = epoch;
    _resultData['epoch'] = l$epoch?.toJson();
    final l$status = status;
    _resultData['status'] = l$status == null
        ? null
        : toJson$Enum$ExecutionStatus(l$status);
    final l$executionError = executionError;
    _resultData['executionError'] = l$executionError?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$epoch = epoch;
    final l$status = status;
    final l$executionError = executionError;
    return Object.hashAll([l$epoch, l$status, l$executionError]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$ResolveTransaction$simulateTransaction$effects$transaction$effects ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$epoch = epoch;
    final lOther$epoch = other.epoch;
    if (l$epoch != lOther$epoch) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$executionError = executionError;
    final lOther$executionError = other.executionError;
    if (l$executionError != lOther$executionError) {
      return false;
    }
    return true;
  }
}

class Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$epoch {
  Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$epoch({
    required this.epochId,
  });

  factory Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$epoch.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$epochId = json['epochId'];
    return Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$epoch(
      epochId: (l$epochId as int),
    );
  }

  final int epochId;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$epochId = epochId;
    _resultData['epochId'] = l$epochId;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$epochId = epochId;
    return Object.hashAll([l$epochId]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$epoch ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$epochId = epochId;
    final lOther$epochId = other.epochId;
    if (l$epochId != lOther$epochId) {
      return false;
    }
    return true;
  }
}

class Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError {
  Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError({
    required this.message,
    this.abortCode,
    this.identifier,
    this.constant,
    this.sourceLineNumber,
    this.instructionOffset,
    this.module,
    this.function,
  });

  factory Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$abortCode = json['abortCode'];
    final l$identifier = json['identifier'];
    final l$constant = json['constant'];
    final l$sourceLineNumber = json['sourceLineNumber'];
    final l$instructionOffset = json['instructionOffset'];
    final l$module = json['module'];
    final l$function = json['function'];
    return Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError(
      message: (l$message as String),
      abortCode: (l$abortCode as String?),
      identifier: (l$identifier as String?),
      constant: (l$constant as String?),
      sourceLineNumber: (l$sourceLineNumber as int?),
      instructionOffset: (l$instructionOffset as int?),
      module: l$module == null
          ? null
          : Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module.fromJson(
              (l$module as Map<String, dynamic>),
            ),
      function: l$function == null
          ? null
          : Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$function.fromJson(
              (l$function as Map<String, dynamic>),
            ),
    );
  }

  final String message;

  final String? abortCode;

  final String? identifier;

  final String? constant;

  final int? sourceLineNumber;

  final int? instructionOffset;

  final Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module?
  module;

  final Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$function?
  function;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$message = message;
    _resultData['message'] = l$message;
    final l$abortCode = abortCode;
    _resultData['abortCode'] = l$abortCode;
    final l$identifier = identifier;
    _resultData['identifier'] = l$identifier;
    final l$constant = constant;
    _resultData['constant'] = l$constant;
    final l$sourceLineNumber = sourceLineNumber;
    _resultData['sourceLineNumber'] = l$sourceLineNumber;
    final l$instructionOffset = instructionOffset;
    _resultData['instructionOffset'] = l$instructionOffset;
    final l$module = module;
    _resultData['module'] = l$module?.toJson();
    final l$function = function;
    _resultData['function'] = l$function?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$abortCode = abortCode;
    final l$identifier = identifier;
    final l$constant = constant;
    final l$sourceLineNumber = sourceLineNumber;
    final l$instructionOffset = instructionOffset;
    final l$module = module;
    final l$function = function;
    return Object.hashAll([
      l$message,
      l$abortCode,
      l$identifier,
      l$constant,
      l$sourceLineNumber,
      l$instructionOffset,
      l$module,
      l$function,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$abortCode = abortCode;
    final lOther$abortCode = other.abortCode;
    if (l$abortCode != lOther$abortCode) {
      return false;
    }
    final l$identifier = identifier;
    final lOther$identifier = other.identifier;
    if (l$identifier != lOther$identifier) {
      return false;
    }
    final l$constant = constant;
    final lOther$constant = other.constant;
    if (l$constant != lOther$constant) {
      return false;
    }
    final l$sourceLineNumber = sourceLineNumber;
    final lOther$sourceLineNumber = other.sourceLineNumber;
    if (l$sourceLineNumber != lOther$sourceLineNumber) {
      return false;
    }
    final l$instructionOffset = instructionOffset;
    final lOther$instructionOffset = other.instructionOffset;
    if (l$instructionOffset != lOther$instructionOffset) {
      return false;
    }
    final l$module = module;
    final lOther$module = other.module;
    if (l$module != lOther$module) {
      return false;
    }
    final l$function = function;
    final lOther$function = other.function;
    if (l$function != lOther$function) {
      return false;
    }
    return true;
  }
}

class Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module {
  Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module({
    required this.name,
    this.package,
  });

  factory Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$package = json['package'];
    return Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module(
      name: (l$name as String),
      package: l$package == null
          ? null
          : Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package.fromJson(
              (l$package as Map<String, dynamic>),
            ),
    );
  }

  final String name;

  final Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package?
  package;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$package = package;
    _resultData['package'] = l$package?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$package = package;
    return Object.hashAll([l$name, l$package]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$package = package;
    final lOther$package = other.package;
    if (l$package != lOther$package) {
      return false;
    }
    return true;
  }
}

class Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package {
  Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package({
    required this.address,
  });

  factory Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    return Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package(
      address: (l$address as String),
    );
  }

  final String address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    return Object.hashAll([l$address]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$module$package ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

class Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$function {
  Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$function({
    required this.name,
  });

  factory Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$function.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    return Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$function(
      name: (l$name as String),
    );
  }

  final String name;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    return Object.hashAll([l$name]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$ResolveTransaction$simulateTransaction$effects$transaction$effects$executionError$function ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    return true;
  }
}

class Variables$Query$ListCheckpoints {
  factory Variables$Query$ListCheckpoints({
    Input$CheckpointFilter? filter,
    int? first,
    String? after,
    int? last,
    String? before,
  }) => Variables$Query$ListCheckpoints._({
    if (filter != null) r'filter': filter,
    if (first != null) r'first': first,
    if (after != null) r'after': after,
    if (last != null) r'last': last,
    if (before != null) r'before': before,
  });

  Variables$Query$ListCheckpoints._(this._$data);

  factory Variables$Query$ListCheckpoints.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$CheckpointFilter.fromJson((l$filter as Map<String, dynamic>));
    }
    if (data.containsKey('first')) {
      final l$first = data['first'];
      result$data['first'] = (l$first as int?);
    }
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    if (data.containsKey('last')) {
      final l$last = data['last'];
      result$data['last'] = (l$last as int?);
    }
    if (data.containsKey('before')) {
      final l$before = data['before'];
      result$data['before'] = (l$before as String?);
    }
    return Variables$Query$ListCheckpoints._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CheckpointFilter? get filter =>
      (_$data['filter'] as Input$CheckpointFilter?);

  int? get first => (_$data['first'] as int?);

  String? get after => (_$data['after'] as String?);

  int? get last => (_$data['last'] as int?);

  String? get before => (_$data['before'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    if (_$data.containsKey('first')) {
      final l$first = first;
      result$data['first'] = l$first;
    }
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    if (_$data.containsKey('last')) {
      final l$last = last;
      result$data['last'] = l$last;
    }
    if (_$data.containsKey('before')) {
      final l$before = before;
      result$data['before'] = l$before;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$ListCheckpoints ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (_$data.containsKey('first') != other._$data.containsKey('first')) {
      return false;
    }
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    final l$last = last;
    final lOther$last = other.last;
    if (_$data.containsKey('last') != other._$data.containsKey('last')) {
      return false;
    }
    if (l$last != lOther$last) {
      return false;
    }
    final l$before = before;
    final lOther$before = other.before;
    if (_$data.containsKey('before') != other._$data.containsKey('before')) {
      return false;
    }
    if (l$before != lOther$before) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    final l$first = first;
    final l$after = after;
    final l$last = last;
    final l$before = before;
    return Object.hashAll([
      _$data.containsKey('filter') ? l$filter : const {},
      _$data.containsKey('first') ? l$first : const {},
      _$data.containsKey('after') ? l$after : const {},
      _$data.containsKey('last') ? l$last : const {},
      _$data.containsKey('before') ? l$before : const {},
    ]);
  }
}

class Query$ListCheckpoints {
  Query$ListCheckpoints({this.checkpoints});

  factory Query$ListCheckpoints.fromJson(Map<String, dynamic> json) {
    final l$checkpoints = json['checkpoints'];
    return Query$ListCheckpoints(
      checkpoints: l$checkpoints == null
          ? null
          : Query$ListCheckpoints$checkpoints.fromJson(
              (l$checkpoints as Map<String, dynamic>),
            ),
    );
  }

  final Query$ListCheckpoints$checkpoints? checkpoints;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$checkpoints = checkpoints;
    _resultData['checkpoints'] = l$checkpoints?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$checkpoints = checkpoints;
    return Object.hashAll([l$checkpoints]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListCheckpoints || runtimeType != other.runtimeType) {
      return false;
    }
    final l$checkpoints = checkpoints;
    final lOther$checkpoints = other.checkpoints;
    if (l$checkpoints != lOther$checkpoints) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryListCheckpoints = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ListCheckpoints'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'CheckpointFilter'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'last')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'before')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'checkpoints'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
              ArgumentNode(
                name: NameNode(value: 'first'),
                value: VariableNode(name: NameNode(value: 'first')),
              ),
              ArgumentNode(
                name: NameNode(value: 'after'),
                value: VariableNode(name: NameNode(value: 'after')),
              ),
              ArgumentNode(
                name: NameNode(value: 'last'),
                value: VariableNode(name: NameNode(value: 'last')),
              ),
              ArgumentNode(
                name: NameNode(value: 'before'),
                value: VariableNode(name: NameNode(value: 'before')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'hasNextPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'hasPreviousPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'startCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'endCursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'edges'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'cursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'node'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'CoreCheckpointFields'),
                              directives: [],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreCheckpointFields,
  ],
);

class Query$ListCheckpoints$checkpoints {
  Query$ListCheckpoints$checkpoints({
    required this.pageInfo,
    required this.edges,
  });

  factory Query$ListCheckpoints$checkpoints.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$edges = json['edges'];
    return Query$ListCheckpoints$checkpoints(
      pageInfo: Query$ListCheckpoints$checkpoints$pageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      edges: (l$edges as List<dynamic>)
          .map(
            (e) => Query$ListCheckpoints$checkpoints$edges.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Query$ListCheckpoints$checkpoints$pageInfo pageInfo;

  final List<Query$ListCheckpoints$checkpoints$edges> edges;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$edges = edges;
    _resultData['edges'] = l$edges.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$edges = edges;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$edges.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListCheckpoints$checkpoints ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$edges = edges;
    final lOther$edges = other.edges;
    if (l$edges.length != lOther$edges.length) {
      return false;
    }
    for (int i = 0; i < l$edges.length; i++) {
      final l$edges$entry = l$edges[i];
      final lOther$edges$entry = lOther$edges[i];
      if (l$edges$entry != lOther$edges$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$ListCheckpoints$checkpoints$pageInfo {
  Query$ListCheckpoints$checkpoints$pageInfo({
    required this.hasNextPage,
    required this.hasPreviousPage,
    this.startCursor,
    this.endCursor,
  });

  factory Query$ListCheckpoints$checkpoints$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$hasNextPage = json['hasNextPage'];
    final l$hasPreviousPage = json['hasPreviousPage'];
    final l$startCursor = json['startCursor'];
    final l$endCursor = json['endCursor'];
    return Query$ListCheckpoints$checkpoints$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      hasPreviousPage: (l$hasPreviousPage as bool),
      startCursor: (l$startCursor as String?),
      endCursor: (l$endCursor as String?),
    );
  }

  final bool hasNextPage;

  final bool hasPreviousPage;

  final String? startCursor;

  final String? endCursor;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    _resultData['hasPreviousPage'] = l$hasPreviousPage;
    final l$startCursor = startCursor;
    _resultData['startCursor'] = l$startCursor;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    final l$startCursor = startCursor;
    final l$endCursor = endCursor;
    return Object.hashAll([
      l$hasNextPage,
      l$hasPreviousPage,
      l$startCursor,
      l$endCursor,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListCheckpoints$checkpoints$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$hasPreviousPage = hasPreviousPage;
    final lOther$hasPreviousPage = other.hasPreviousPage;
    if (l$hasPreviousPage != lOther$hasPreviousPage) {
      return false;
    }
    final l$startCursor = startCursor;
    final lOther$startCursor = other.startCursor;
    if (l$startCursor != lOther$startCursor) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    return true;
  }
}

class Query$ListCheckpoints$checkpoints$edges {
  Query$ListCheckpoints$checkpoints$edges({
    required this.cursor,
    required this.node,
  });

  factory Query$ListCheckpoints$checkpoints$edges.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$cursor = json['cursor'];
    final l$node = json['node'];
    return Query$ListCheckpoints$checkpoints$edges(
      cursor: (l$cursor as String),
      node: Fragment$CoreCheckpointFields.fromJson(
        (l$node as Map<String, dynamic>),
      ),
    );
  }

  final String cursor;

  final Fragment$CoreCheckpointFields node;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cursor = cursor;
    _resultData['cursor'] = l$cursor;
    final l$node = node;
    _resultData['node'] = l$node.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cursor = cursor;
    final l$node = node;
    return Object.hashAll([l$cursor, l$node]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListCheckpoints$checkpoints$edges ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cursor = cursor;
    final lOther$cursor = other.cursor;
    if (l$cursor != lOther$cursor) {
      return false;
    }
    final l$node = node;
    final lOther$node = other.node;
    if (l$node != lOther$node) {
      return false;
    }
    return true;
  }
}

class Variables$Query$VerifySignature {
  factory Variables$Query$VerifySignature({
    required String message,
    required String signature,
    required Enum$IntentScope intentScope,
    required String author,
    bool? checkAddressAliases,
  }) => Variables$Query$VerifySignature._({
    r'message': message,
    r'signature': signature,
    r'intentScope': intentScope,
    r'author': author,
    if (checkAddressAliases != null)
      r'checkAddressAliases': checkAddressAliases,
  });

  Variables$Query$VerifySignature._(this._$data);

  factory Variables$Query$VerifySignature.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$message = data['message'];
    result$data['message'] = (l$message as String);
    final l$signature = data['signature'];
    result$data['signature'] = (l$signature as String);
    final l$intentScope = data['intentScope'];
    result$data['intentScope'] = fromJson$Enum$IntentScope(
      (l$intentScope as String),
    );
    final l$author = data['author'];
    result$data['author'] = (l$author as String);
    if (data.containsKey('checkAddressAliases')) {
      final l$checkAddressAliases = data['checkAddressAliases'];
      result$data['checkAddressAliases'] = (l$checkAddressAliases as bool?);
    }
    return Variables$Query$VerifySignature._(result$data);
  }

  Map<String, dynamic> _$data;

  String get message => (_$data['message'] as String);

  String get signature => (_$data['signature'] as String);

  Enum$IntentScope get intentScope =>
      (_$data['intentScope'] as Enum$IntentScope);

  String get author => (_$data['author'] as String);

  bool? get checkAddressAliases => (_$data['checkAddressAliases'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$message = message;
    result$data['message'] = l$message;
    final l$signature = signature;
    result$data['signature'] = l$signature;
    final l$intentScope = intentScope;
    result$data['intentScope'] = toJson$Enum$IntentScope(l$intentScope);
    final l$author = author;
    result$data['author'] = l$author;
    if (_$data.containsKey('checkAddressAliases')) {
      final l$checkAddressAliases = checkAddressAliases;
      result$data['checkAddressAliases'] = l$checkAddressAliases;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$VerifySignature ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$signature = signature;
    final lOther$signature = other.signature;
    if (l$signature != lOther$signature) {
      return false;
    }
    final l$intentScope = intentScope;
    final lOther$intentScope = other.intentScope;
    if (l$intentScope != lOther$intentScope) {
      return false;
    }
    final l$author = author;
    final lOther$author = other.author;
    if (l$author != lOther$author) {
      return false;
    }
    final l$checkAddressAliases = checkAddressAliases;
    final lOther$checkAddressAliases = other.checkAddressAliases;
    if (_$data.containsKey('checkAddressAliases') !=
        other._$data.containsKey('checkAddressAliases')) {
      return false;
    }
    if (l$checkAddressAliases != lOther$checkAddressAliases) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$signature = signature;
    final l$intentScope = intentScope;
    final l$author = author;
    final l$checkAddressAliases = checkAddressAliases;
    return Object.hashAll([
      l$message,
      l$signature,
      l$intentScope,
      l$author,
      _$data.containsKey('checkAddressAliases')
          ? l$checkAddressAliases
          : const {},
    ]);
  }
}

class Query$VerifySignature {
  Query$VerifySignature({this.verifySignature});

  factory Query$VerifySignature.fromJson(Map<String, dynamic> json) {
    final l$verifySignature = json['verifySignature'];
    return Query$VerifySignature(
      verifySignature: l$verifySignature == null
          ? null
          : Query$VerifySignature$verifySignature.fromJson(
              (l$verifySignature as Map<String, dynamic>),
            ),
    );
  }

  final Query$VerifySignature$verifySignature? verifySignature;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$verifySignature = verifySignature;
    _resultData['verifySignature'] = l$verifySignature?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$verifySignature = verifySignature;
    return Object.hashAll([l$verifySignature]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$VerifySignature || runtimeType != other.runtimeType) {
      return false;
    }
    final l$verifySignature = verifySignature;
    final lOther$verifySignature = other.verifySignature;
    if (l$verifySignature != lOther$verifySignature) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryVerifySignature = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'VerifySignature'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'message')),
          type: NamedTypeNode(name: NameNode(value: 'Base64'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'signature')),
          type: NamedTypeNode(name: NameNode(value: 'Base64'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'intentScope')),
          type: NamedTypeNode(
            name: NameNode(value: 'IntentScope'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'author')),
          type: NamedTypeNode(
            name: NameNode(value: 'SuiAddress'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'checkAddressAliases')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'verifySignature'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'message'),
                value: VariableNode(name: NameNode(value: 'message')),
              ),
              ArgumentNode(
                name: NameNode(value: 'signature'),
                value: VariableNode(name: NameNode(value: 'signature')),
              ),
              ArgumentNode(
                name: NameNode(value: 'intentScope'),
                value: VariableNode(name: NameNode(value: 'intentScope')),
              ),
              ArgumentNode(
                name: NameNode(value: 'author'),
                value: VariableNode(name: NameNode(value: 'author')),
              ),
              ArgumentNode(
                name: NameNode(value: 'checkAddressAliases'),
                value: VariableNode(
                  name: NameNode(value: 'checkAddressAliases'),
                ),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'success'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$VerifySignature$verifySignature {
  Query$VerifySignature$verifySignature({this.success});

  factory Query$VerifySignature$verifySignature.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    return Query$VerifySignature$verifySignature(success: (l$success as bool?));
  }

  final bool? success;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$success = success;
    _resultData['success'] = l$success;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    return Object.hashAll([l$success]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$VerifySignature$verifySignature ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$success = success;
    final lOther$success = other.success;
    if (l$success != lOther$success) {
      return false;
    }
    return true;
  }
}

class Query$LedgerStreamState {
  Query$LedgerStreamState({required this.chainIdentifier, this.checkpoint});

  factory Query$LedgerStreamState.fromJson(Map<String, dynamic> json) {
    final l$chainIdentifier = json['chainIdentifier'];
    final l$checkpoint = json['checkpoint'];
    return Query$LedgerStreamState(
      chainIdentifier: (l$chainIdentifier as String),
      checkpoint: l$checkpoint == null
          ? null
          : Query$LedgerStreamState$checkpoint.fromJson(
              (l$checkpoint as Map<String, dynamic>),
            ),
    );
  }

  final String chainIdentifier;

  final Query$LedgerStreamState$checkpoint? checkpoint;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$chainIdentifier = chainIdentifier;
    _resultData['chainIdentifier'] = l$chainIdentifier;
    final l$checkpoint = checkpoint;
    _resultData['checkpoint'] = l$checkpoint?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$chainIdentifier = chainIdentifier;
    final l$checkpoint = checkpoint;
    return Object.hashAll([l$chainIdentifier, l$checkpoint]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$LedgerStreamState || runtimeType != other.runtimeType) {
      return false;
    }
    final l$chainIdentifier = chainIdentifier;
    final lOther$chainIdentifier = other.chainIdentifier;
    if (l$chainIdentifier != lOther$chainIdentifier) {
      return false;
    }
    final l$checkpoint = checkpoint;
    final lOther$checkpoint = other.checkpoint;
    if (l$checkpoint != lOther$checkpoint) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryLedgerStreamState = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'LedgerStreamState'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'chainIdentifier'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'checkpoint'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'sequenceNumber'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);

class Query$LedgerStreamState$checkpoint {
  Query$LedgerStreamState$checkpoint({required this.sequenceNumber});

  factory Query$LedgerStreamState$checkpoint.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$sequenceNumber = json['sequenceNumber'];
    return Query$LedgerStreamState$checkpoint(
      sequenceNumber: (l$sequenceNumber as int),
    );
  }

  final int sequenceNumber;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sequenceNumber = sequenceNumber;
    _resultData['sequenceNumber'] = l$sequenceNumber;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sequenceNumber = sequenceNumber;
    return Object.hashAll([l$sequenceNumber]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$LedgerStreamState$checkpoint ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sequenceNumber = sequenceNumber;
    final lOther$sequenceNumber = other.sequenceNumber;
    if (l$sequenceNumber != lOther$sequenceNumber) {
      return false;
    }
    return true;
  }
}

class Variables$Query$ScanCheckpoints {
  factory Variables$Query$ScanCheckpoints({
    Input$CheckpointFilter? filter,
    int? first,
    String? after,
    int? last,
    String? before,
  }) => Variables$Query$ScanCheckpoints._({
    if (filter != null) r'filter': filter,
    if (first != null) r'first': first,
    if (after != null) r'after': after,
    if (last != null) r'last': last,
    if (before != null) r'before': before,
  });

  Variables$Query$ScanCheckpoints._(this._$data);

  factory Variables$Query$ScanCheckpoints.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$CheckpointFilter.fromJson((l$filter as Map<String, dynamic>));
    }
    if (data.containsKey('first')) {
      final l$first = data['first'];
      result$data['first'] = (l$first as int?);
    }
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    if (data.containsKey('last')) {
      final l$last = data['last'];
      result$data['last'] = (l$last as int?);
    }
    if (data.containsKey('before')) {
      final l$before = data['before'];
      result$data['before'] = (l$before as String?);
    }
    return Variables$Query$ScanCheckpoints._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CheckpointFilter? get filter =>
      (_$data['filter'] as Input$CheckpointFilter?);

  int? get first => (_$data['first'] as int?);

  String? get after => (_$data['after'] as String?);

  int? get last => (_$data['last'] as int?);

  String? get before => (_$data['before'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    if (_$data.containsKey('first')) {
      final l$first = first;
      result$data['first'] = l$first;
    }
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    if (_$data.containsKey('last')) {
      final l$last = last;
      result$data['last'] = l$last;
    }
    if (_$data.containsKey('before')) {
      final l$before = before;
      result$data['before'] = l$before;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$ScanCheckpoints ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (_$data.containsKey('first') != other._$data.containsKey('first')) {
      return false;
    }
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    final l$last = last;
    final lOther$last = other.last;
    if (_$data.containsKey('last') != other._$data.containsKey('last')) {
      return false;
    }
    if (l$last != lOther$last) {
      return false;
    }
    final l$before = before;
    final lOther$before = other.before;
    if (_$data.containsKey('before') != other._$data.containsKey('before')) {
      return false;
    }
    if (l$before != lOther$before) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    final l$first = first;
    final l$after = after;
    final l$last = last;
    final l$before = before;
    return Object.hashAll([
      _$data.containsKey('filter') ? l$filter : const {},
      _$data.containsKey('first') ? l$first : const {},
      _$data.containsKey('after') ? l$after : const {},
      _$data.containsKey('last') ? l$last : const {},
      _$data.containsKey('before') ? l$before : const {},
    ]);
  }
}

class Query$ScanCheckpoints {
  Query$ScanCheckpoints({this.checkpoint, this.checkpoints});

  factory Query$ScanCheckpoints.fromJson(Map<String, dynamic> json) {
    final l$checkpoint = json['checkpoint'];
    final l$checkpoints = json['checkpoints'];
    return Query$ScanCheckpoints(
      checkpoint: l$checkpoint == null
          ? null
          : Query$ScanCheckpoints$checkpoint.fromJson(
              (l$checkpoint as Map<String, dynamic>),
            ),
      checkpoints: l$checkpoints == null
          ? null
          : Query$ScanCheckpoints$checkpoints.fromJson(
              (l$checkpoints as Map<String, dynamic>),
            ),
    );
  }

  final Query$ScanCheckpoints$checkpoint? checkpoint;

  final Query$ScanCheckpoints$checkpoints? checkpoints;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$checkpoint = checkpoint;
    _resultData['checkpoint'] = l$checkpoint?.toJson();
    final l$checkpoints = checkpoints;
    _resultData['checkpoints'] = l$checkpoints?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$checkpoint = checkpoint;
    final l$checkpoints = checkpoints;
    return Object.hashAll([l$checkpoint, l$checkpoints]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanCheckpoints || runtimeType != other.runtimeType) {
      return false;
    }
    final l$checkpoint = checkpoint;
    final lOther$checkpoint = other.checkpoint;
    if (l$checkpoint != lOther$checkpoint) {
      return false;
    }
    final l$checkpoints = checkpoints;
    final lOther$checkpoints = other.checkpoints;
    if (l$checkpoints != lOther$checkpoints) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryScanCheckpoints = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ScanCheckpoints'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'CheckpointFilter'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'last')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'before')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'checkpoint'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'sequenceNumber'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: 'checkpoints'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
              ArgumentNode(
                name: NameNode(value: 'first'),
                value: VariableNode(name: NameNode(value: 'first')),
              ),
              ArgumentNode(
                name: NameNode(value: 'after'),
                value: VariableNode(name: NameNode(value: 'after')),
              ),
              ArgumentNode(
                name: NameNode(value: 'last'),
                value: VariableNode(name: NameNode(value: 'last')),
              ),
              ArgumentNode(
                name: NameNode(value: 'before'),
                value: VariableNode(name: NameNode(value: 'before')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'StreamPageInfo'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'edges'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'cursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'node'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'CoreCheckpointFields'),
                              directives: [],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionStreamPageInfo,
    fragmentDefinitionCoreCheckpointFields,
  ],
);

class Query$ScanCheckpoints$checkpoint {
  Query$ScanCheckpoints$checkpoint({required this.sequenceNumber});

  factory Query$ScanCheckpoints$checkpoint.fromJson(Map<String, dynamic> json) {
    final l$sequenceNumber = json['sequenceNumber'];
    return Query$ScanCheckpoints$checkpoint(
      sequenceNumber: (l$sequenceNumber as int),
    );
  }

  final int sequenceNumber;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sequenceNumber = sequenceNumber;
    _resultData['sequenceNumber'] = l$sequenceNumber;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sequenceNumber = sequenceNumber;
    return Object.hashAll([l$sequenceNumber]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanCheckpoints$checkpoint ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sequenceNumber = sequenceNumber;
    final lOther$sequenceNumber = other.sequenceNumber;
    if (l$sequenceNumber != lOther$sequenceNumber) {
      return false;
    }
    return true;
  }
}

class Query$ScanCheckpoints$checkpoints {
  Query$ScanCheckpoints$checkpoints({
    required this.pageInfo,
    required this.edges,
  });

  factory Query$ScanCheckpoints$checkpoints.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$edges = json['edges'];
    return Query$ScanCheckpoints$checkpoints(
      pageInfo: Fragment$StreamPageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      edges: (l$edges as List<dynamic>)
          .map(
            (e) => Query$ScanCheckpoints$checkpoints$edges.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Fragment$StreamPageInfo pageInfo;

  final List<Query$ScanCheckpoints$checkpoints$edges> edges;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$edges = edges;
    _resultData['edges'] = l$edges.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$edges = edges;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$edges.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanCheckpoints$checkpoints ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$edges = edges;
    final lOther$edges = other.edges;
    if (l$edges.length != lOther$edges.length) {
      return false;
    }
    for (int i = 0; i < l$edges.length; i++) {
      final l$edges$entry = l$edges[i];
      final lOther$edges$entry = lOther$edges[i];
      if (l$edges$entry != lOther$edges$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$ScanCheckpoints$checkpoints$edges {
  Query$ScanCheckpoints$checkpoints$edges({
    required this.cursor,
    required this.node,
  });

  factory Query$ScanCheckpoints$checkpoints$edges.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$cursor = json['cursor'];
    final l$node = json['node'];
    return Query$ScanCheckpoints$checkpoints$edges(
      cursor: (l$cursor as String),
      node: Fragment$CoreCheckpointFields.fromJson(
        (l$node as Map<String, dynamic>),
      ),
    );
  }

  final String cursor;

  final Fragment$CoreCheckpointFields node;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cursor = cursor;
    _resultData['cursor'] = l$cursor;
    final l$node = node;
    _resultData['node'] = l$node.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cursor = cursor;
    final l$node = node;
    return Object.hashAll([l$cursor, l$node]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanCheckpoints$checkpoints$edges ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cursor = cursor;
    final lOther$cursor = other.cursor;
    if (l$cursor != lOther$cursor) {
      return false;
    }
    final l$node = node;
    final lOther$node = other.node;
    if (l$node != lOther$node) {
      return false;
    }
    return true;
  }
}

class Variables$Query$ScanTransactions {
  factory Variables$Query$ScanTransactions({
    Input$TransactionFilter? filter,
    int? first,
    String? after,
    int? last,
    String? before,
    bool? includeEffects,
    bool? includeEvents,
    bool? includeBalanceChanges,
    bool? includeEffectsJson,
    bool? includeBcs,
    bool? includeTransaction,
  }) => Variables$Query$ScanTransactions._({
    if (filter != null) r'filter': filter,
    if (first != null) r'first': first,
    if (after != null) r'after': after,
    if (last != null) r'last': last,
    if (before != null) r'before': before,
    if (includeEffects != null) r'includeEffects': includeEffects,
    if (includeEvents != null) r'includeEvents': includeEvents,
    if (includeBalanceChanges != null)
      r'includeBalanceChanges': includeBalanceChanges,
    if (includeEffectsJson != null) r'includeEffectsJson': includeEffectsJson,
    if (includeBcs != null) r'includeBcs': includeBcs,
    if (includeTransaction != null) r'includeTransaction': includeTransaction,
  });

  Variables$Query$ScanTransactions._(this._$data);

  factory Variables$Query$ScanTransactions.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$TransactionFilter.fromJson(
              (l$filter as Map<String, dynamic>),
            );
    }
    if (data.containsKey('first')) {
      final l$first = data['first'];
      result$data['first'] = (l$first as int?);
    }
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    if (data.containsKey('last')) {
      final l$last = data['last'];
      result$data['last'] = (l$last as int?);
    }
    if (data.containsKey('before')) {
      final l$before = data['before'];
      result$data['before'] = (l$before as String?);
    }
    if (data.containsKey('includeEffects')) {
      final l$includeEffects = data['includeEffects'];
      result$data['includeEffects'] = (l$includeEffects as bool?);
    }
    if (data.containsKey('includeEvents')) {
      final l$includeEvents = data['includeEvents'];
      result$data['includeEvents'] = (l$includeEvents as bool?);
    }
    if (data.containsKey('includeBalanceChanges')) {
      final l$includeBalanceChanges = data['includeBalanceChanges'];
      result$data['includeBalanceChanges'] = (l$includeBalanceChanges as bool?);
    }
    if (data.containsKey('includeEffectsJson')) {
      final l$includeEffectsJson = data['includeEffectsJson'];
      result$data['includeEffectsJson'] = (l$includeEffectsJson as bool?);
    }
    if (data.containsKey('includeBcs')) {
      final l$includeBcs = data['includeBcs'];
      result$data['includeBcs'] = (l$includeBcs as bool?);
    }
    if (data.containsKey('includeTransaction')) {
      final l$includeTransaction = data['includeTransaction'];
      result$data['includeTransaction'] = (l$includeTransaction as bool?);
    }
    return Variables$Query$ScanTransactions._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$TransactionFilter? get filter =>
      (_$data['filter'] as Input$TransactionFilter?);

  int? get first => (_$data['first'] as int?);

  String? get after => (_$data['after'] as String?);

  int? get last => (_$data['last'] as int?);

  String? get before => (_$data['before'] as String?);

  bool? get includeEffects => (_$data['includeEffects'] as bool?);

  bool? get includeEvents => (_$data['includeEvents'] as bool?);

  bool? get includeBalanceChanges => (_$data['includeBalanceChanges'] as bool?);

  bool? get includeEffectsJson => (_$data['includeEffectsJson'] as bool?);

  bool? get includeBcs => (_$data['includeBcs'] as bool?);

  bool? get includeTransaction => (_$data['includeTransaction'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    if (_$data.containsKey('first')) {
      final l$first = first;
      result$data['first'] = l$first;
    }
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    if (_$data.containsKey('last')) {
      final l$last = last;
      result$data['last'] = l$last;
    }
    if (_$data.containsKey('before')) {
      final l$before = before;
      result$data['before'] = l$before;
    }
    if (_$data.containsKey('includeEffects')) {
      final l$includeEffects = includeEffects;
      result$data['includeEffects'] = l$includeEffects;
    }
    if (_$data.containsKey('includeEvents')) {
      final l$includeEvents = includeEvents;
      result$data['includeEvents'] = l$includeEvents;
    }
    if (_$data.containsKey('includeBalanceChanges')) {
      final l$includeBalanceChanges = includeBalanceChanges;
      result$data['includeBalanceChanges'] = l$includeBalanceChanges;
    }
    if (_$data.containsKey('includeEffectsJson')) {
      final l$includeEffectsJson = includeEffectsJson;
      result$data['includeEffectsJson'] = l$includeEffectsJson;
    }
    if (_$data.containsKey('includeBcs')) {
      final l$includeBcs = includeBcs;
      result$data['includeBcs'] = l$includeBcs;
    }
    if (_$data.containsKey('includeTransaction')) {
      final l$includeTransaction = includeTransaction;
      result$data['includeTransaction'] = l$includeTransaction;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$ScanTransactions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (_$data.containsKey('first') != other._$data.containsKey('first')) {
      return false;
    }
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    final l$last = last;
    final lOther$last = other.last;
    if (_$data.containsKey('last') != other._$data.containsKey('last')) {
      return false;
    }
    if (l$last != lOther$last) {
      return false;
    }
    final l$before = before;
    final lOther$before = other.before;
    if (_$data.containsKey('before') != other._$data.containsKey('before')) {
      return false;
    }
    if (l$before != lOther$before) {
      return false;
    }
    final l$includeEffects = includeEffects;
    final lOther$includeEffects = other.includeEffects;
    if (_$data.containsKey('includeEffects') !=
        other._$data.containsKey('includeEffects')) {
      return false;
    }
    if (l$includeEffects != lOther$includeEffects) {
      return false;
    }
    final l$includeEvents = includeEvents;
    final lOther$includeEvents = other.includeEvents;
    if (_$data.containsKey('includeEvents') !=
        other._$data.containsKey('includeEvents')) {
      return false;
    }
    if (l$includeEvents != lOther$includeEvents) {
      return false;
    }
    final l$includeBalanceChanges = includeBalanceChanges;
    final lOther$includeBalanceChanges = other.includeBalanceChanges;
    if (_$data.containsKey('includeBalanceChanges') !=
        other._$data.containsKey('includeBalanceChanges')) {
      return false;
    }
    if (l$includeBalanceChanges != lOther$includeBalanceChanges) {
      return false;
    }
    final l$includeEffectsJson = includeEffectsJson;
    final lOther$includeEffectsJson = other.includeEffectsJson;
    if (_$data.containsKey('includeEffectsJson') !=
        other._$data.containsKey('includeEffectsJson')) {
      return false;
    }
    if (l$includeEffectsJson != lOther$includeEffectsJson) {
      return false;
    }
    final l$includeBcs = includeBcs;
    final lOther$includeBcs = other.includeBcs;
    if (_$data.containsKey('includeBcs') !=
        other._$data.containsKey('includeBcs')) {
      return false;
    }
    if (l$includeBcs != lOther$includeBcs) {
      return false;
    }
    final l$includeTransaction = includeTransaction;
    final lOther$includeTransaction = other.includeTransaction;
    if (_$data.containsKey('includeTransaction') !=
        other._$data.containsKey('includeTransaction')) {
      return false;
    }
    if (l$includeTransaction != lOther$includeTransaction) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    final l$first = first;
    final l$after = after;
    final l$last = last;
    final l$before = before;
    final l$includeEffects = includeEffects;
    final l$includeEvents = includeEvents;
    final l$includeBalanceChanges = includeBalanceChanges;
    final l$includeEffectsJson = includeEffectsJson;
    final l$includeBcs = includeBcs;
    final l$includeTransaction = includeTransaction;
    return Object.hashAll([
      _$data.containsKey('filter') ? l$filter : const {},
      _$data.containsKey('first') ? l$first : const {},
      _$data.containsKey('after') ? l$after : const {},
      _$data.containsKey('last') ? l$last : const {},
      _$data.containsKey('before') ? l$before : const {},
      _$data.containsKey('includeEffects') ? l$includeEffects : const {},
      _$data.containsKey('includeEvents') ? l$includeEvents : const {},
      _$data.containsKey('includeBalanceChanges')
          ? l$includeBalanceChanges
          : const {},
      _$data.containsKey('includeEffectsJson')
          ? l$includeEffectsJson
          : const {},
      _$data.containsKey('includeBcs') ? l$includeBcs : const {},
      _$data.containsKey('includeTransaction')
          ? l$includeTransaction
          : const {},
    ]);
  }
}

class Query$ScanTransactions {
  Query$ScanTransactions({this.checkpoint, this.transactions});

  factory Query$ScanTransactions.fromJson(Map<String, dynamic> json) {
    final l$checkpoint = json['checkpoint'];
    final l$transactions = json['transactions'];
    return Query$ScanTransactions(
      checkpoint: l$checkpoint == null
          ? null
          : Query$ScanTransactions$checkpoint.fromJson(
              (l$checkpoint as Map<String, dynamic>),
            ),
      transactions: l$transactions == null
          ? null
          : Query$ScanTransactions$transactions.fromJson(
              (l$transactions as Map<String, dynamic>),
            ),
    );
  }

  final Query$ScanTransactions$checkpoint? checkpoint;

  final Query$ScanTransactions$transactions? transactions;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$checkpoint = checkpoint;
    _resultData['checkpoint'] = l$checkpoint?.toJson();
    final l$transactions = transactions;
    _resultData['transactions'] = l$transactions?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$checkpoint = checkpoint;
    final l$transactions = transactions;
    return Object.hashAll([l$checkpoint, l$transactions]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanTransactions || runtimeType != other.runtimeType) {
      return false;
    }
    final l$checkpoint = checkpoint;
    final lOther$checkpoint = other.checkpoint;
    if (l$checkpoint != lOther$checkpoint) {
      return false;
    }
    final l$transactions = transactions;
    final lOther$transactions = other.transactions;
    if (l$transactions != lOther$transactions) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryScanTransactions = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ScanTransactions'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'TransactionFilter'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'last')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'before')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEffects')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEvents')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'includeBalanceChanges'),
          ),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEffectsJson')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeBcs')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeTransaction')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'checkpoint'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'sequenceNumber'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: 'transactions'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
              ArgumentNode(
                name: NameNode(value: 'first'),
                value: VariableNode(name: NameNode(value: 'first')),
              ),
              ArgumentNode(
                name: NameNode(value: 'after'),
                value: VariableNode(name: NameNode(value: 'after')),
              ),
              ArgumentNode(
                name: NameNode(value: 'last'),
                value: VariableNode(name: NameNode(value: 'last')),
              ),
              ArgumentNode(
                name: NameNode(value: 'before'),
                value: VariableNode(name: NameNode(value: 'before')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'StreamPageInfo'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'edges'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'cursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'node'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'CoreTransactionFields'),
                              directives: [],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionStreamPageInfo,
    fragmentDefinitionCoreTransactionFields,
    fragmentDefinitionCoreBalanceChangePage,
    fragmentDefinitionCoreEventPage,
  ],
);

class Query$ScanTransactions$checkpoint {
  Query$ScanTransactions$checkpoint({required this.sequenceNumber});

  factory Query$ScanTransactions$checkpoint.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$sequenceNumber = json['sequenceNumber'];
    return Query$ScanTransactions$checkpoint(
      sequenceNumber: (l$sequenceNumber as int),
    );
  }

  final int sequenceNumber;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sequenceNumber = sequenceNumber;
    _resultData['sequenceNumber'] = l$sequenceNumber;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sequenceNumber = sequenceNumber;
    return Object.hashAll([l$sequenceNumber]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanTransactions$checkpoint ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sequenceNumber = sequenceNumber;
    final lOther$sequenceNumber = other.sequenceNumber;
    if (l$sequenceNumber != lOther$sequenceNumber) {
      return false;
    }
    return true;
  }
}

class Query$ScanTransactions$transactions {
  Query$ScanTransactions$transactions({
    required this.pageInfo,
    required this.edges,
  });

  factory Query$ScanTransactions$transactions.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$pageInfo = json['pageInfo'];
    final l$edges = json['edges'];
    return Query$ScanTransactions$transactions(
      pageInfo: Fragment$StreamPageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      edges: (l$edges as List<dynamic>)
          .map(
            (e) => Query$ScanTransactions$transactions$edges.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Fragment$StreamPageInfo pageInfo;

  final List<Query$ScanTransactions$transactions$edges> edges;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$edges = edges;
    _resultData['edges'] = l$edges.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$edges = edges;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$edges.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanTransactions$transactions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$edges = edges;
    final lOther$edges = other.edges;
    if (l$edges.length != lOther$edges.length) {
      return false;
    }
    for (int i = 0; i < l$edges.length; i++) {
      final l$edges$entry = l$edges[i];
      final lOther$edges$entry = lOther$edges[i];
      if (l$edges$entry != lOther$edges$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$ScanTransactions$transactions$edges {
  Query$ScanTransactions$transactions$edges({
    required this.cursor,
    required this.node,
  });

  factory Query$ScanTransactions$transactions$edges.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$cursor = json['cursor'];
    final l$node = json['node'];
    return Query$ScanTransactions$transactions$edges(
      cursor: (l$cursor as String),
      node: Fragment$CoreTransactionFields.fromJson(
        (l$node as Map<String, dynamic>),
      ),
    );
  }

  final String cursor;

  final Fragment$CoreTransactionFields node;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cursor = cursor;
    _resultData['cursor'] = l$cursor;
    final l$node = node;
    _resultData['node'] = l$node.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cursor = cursor;
    final l$node = node;
    return Object.hashAll([l$cursor, l$node]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanTransactions$transactions$edges ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cursor = cursor;
    final lOther$cursor = other.cursor;
    if (l$cursor != lOther$cursor) {
      return false;
    }
    final l$node = node;
    final lOther$node = other.node;
    if (l$node != lOther$node) {
      return false;
    }
    return true;
  }
}

class Variables$Query$ScanEvents {
  factory Variables$Query$ScanEvents({
    Input$EventFilter? filter,
    int? first,
    String? after,
    int? last,
    String? before,
  }) => Variables$Query$ScanEvents._({
    if (filter != null) r'filter': filter,
    if (first != null) r'first': first,
    if (after != null) r'after': after,
    if (last != null) r'last': last,
    if (before != null) r'before': before,
  });

  Variables$Query$ScanEvents._(this._$data);

  factory Variables$Query$ScanEvents.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$EventFilter.fromJson((l$filter as Map<String, dynamic>));
    }
    if (data.containsKey('first')) {
      final l$first = data['first'];
      result$data['first'] = (l$first as int?);
    }
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    if (data.containsKey('last')) {
      final l$last = data['last'];
      result$data['last'] = (l$last as int?);
    }
    if (data.containsKey('before')) {
      final l$before = data['before'];
      result$data['before'] = (l$before as String?);
    }
    return Variables$Query$ScanEvents._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$EventFilter? get filter => (_$data['filter'] as Input$EventFilter?);

  int? get first => (_$data['first'] as int?);

  String? get after => (_$data['after'] as String?);

  int? get last => (_$data['last'] as int?);

  String? get before => (_$data['before'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    if (_$data.containsKey('first')) {
      final l$first = first;
      result$data['first'] = l$first;
    }
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    if (_$data.containsKey('last')) {
      final l$last = last;
      result$data['last'] = l$last;
    }
    if (_$data.containsKey('before')) {
      final l$before = before;
      result$data['before'] = l$before;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$ScanEvents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    final l$first = first;
    final lOther$first = other.first;
    if (_$data.containsKey('first') != other._$data.containsKey('first')) {
      return false;
    }
    if (l$first != lOther$first) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    final l$last = last;
    final lOther$last = other.last;
    if (_$data.containsKey('last') != other._$data.containsKey('last')) {
      return false;
    }
    if (l$last != lOther$last) {
      return false;
    }
    final l$before = before;
    final lOther$before = other.before;
    if (_$data.containsKey('before') != other._$data.containsKey('before')) {
      return false;
    }
    if (l$before != lOther$before) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    final l$first = first;
    final l$after = after;
    final l$last = last;
    final l$before = before;
    return Object.hashAll([
      _$data.containsKey('filter') ? l$filter : const {},
      _$data.containsKey('first') ? l$first : const {},
      _$data.containsKey('after') ? l$after : const {},
      _$data.containsKey('last') ? l$last : const {},
      _$data.containsKey('before') ? l$before : const {},
    ]);
  }
}

class Query$ScanEvents {
  Query$ScanEvents({this.checkpoint, this.events});

  factory Query$ScanEvents.fromJson(Map<String, dynamic> json) {
    final l$checkpoint = json['checkpoint'];
    final l$events = json['events'];
    return Query$ScanEvents(
      checkpoint: l$checkpoint == null
          ? null
          : Query$ScanEvents$checkpoint.fromJson(
              (l$checkpoint as Map<String, dynamic>),
            ),
      events: l$events == null
          ? null
          : Query$ScanEvents$events.fromJson(
              (l$events as Map<String, dynamic>),
            ),
    );
  }

  final Query$ScanEvents$checkpoint? checkpoint;

  final Query$ScanEvents$events? events;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$checkpoint = checkpoint;
    _resultData['checkpoint'] = l$checkpoint?.toJson();
    final l$events = events;
    _resultData['events'] = l$events?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$checkpoint = checkpoint;
    final l$events = events;
    return Object.hashAll([l$checkpoint, l$events]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanEvents || runtimeType != other.runtimeType) {
      return false;
    }
    final l$checkpoint = checkpoint;
    final lOther$checkpoint = other.checkpoint;
    if (l$checkpoint != lOther$checkpoint) {
      return false;
    }
    final l$events = events;
    final lOther$events = other.events;
    if (l$events != lOther$events) {
      return false;
    }
    return true;
  }
}

const documentNodeQueryScanEvents = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ScanEvents'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'EventFilter'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'first')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'last')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'before')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'checkpoint'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'sequenceNumber'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: 'events'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
              ArgumentNode(
                name: NameNode(value: 'first'),
                value: VariableNode(name: NameNode(value: 'first')),
              ),
              ArgumentNode(
                name: NameNode(value: 'after'),
                value: VariableNode(name: NameNode(value: 'after')),
              ),
              ArgumentNode(
                name: NameNode(value: 'last'),
                value: VariableNode(name: NameNode(value: 'last')),
              ),
              ArgumentNode(
                name: NameNode(value: 'before'),
                value: VariableNode(name: NameNode(value: 'before')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'StreamPageInfo'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'edges'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'cursor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'node'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'CoreListedEvent'),
                              directives: [],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionStreamPageInfo,
    fragmentDefinitionCoreListedEvent,
  ],
);

class Query$ScanEvents$checkpoint {
  Query$ScanEvents$checkpoint({required this.sequenceNumber});

  factory Query$ScanEvents$checkpoint.fromJson(Map<String, dynamic> json) {
    final l$sequenceNumber = json['sequenceNumber'];
    return Query$ScanEvents$checkpoint(
      sequenceNumber: (l$sequenceNumber as int),
    );
  }

  final int sequenceNumber;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sequenceNumber = sequenceNumber;
    _resultData['sequenceNumber'] = l$sequenceNumber;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sequenceNumber = sequenceNumber;
    return Object.hashAll([l$sequenceNumber]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanEvents$checkpoint ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sequenceNumber = sequenceNumber;
    final lOther$sequenceNumber = other.sequenceNumber;
    if (l$sequenceNumber != lOther$sequenceNumber) {
      return false;
    }
    return true;
  }
}

class Query$ScanEvents$events {
  Query$ScanEvents$events({required this.pageInfo, required this.edges});

  factory Query$ScanEvents$events.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$edges = json['edges'];
    return Query$ScanEvents$events(
      pageInfo: Fragment$StreamPageInfo.fromJson(
        (l$pageInfo as Map<String, dynamic>),
      ),
      edges: (l$edges as List<dynamic>)
          .map(
            (e) => Query$ScanEvents$events$edges.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
    );
  }

  final Fragment$StreamPageInfo pageInfo;

  final List<Query$ScanEvents$events$edges> edges;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$edges = edges;
    _resultData['edges'] = l$edges.map((e) => e.toJson()).toList();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$edges = edges;
    return Object.hashAll([l$pageInfo, Object.hashAll(l$edges.map((v) => v))]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanEvents$events || runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$edges = edges;
    final lOther$edges = other.edges;
    if (l$edges.length != lOther$edges.length) {
      return false;
    }
    for (int i = 0; i < l$edges.length; i++) {
      final l$edges$entry = l$edges[i];
      final lOther$edges$entry = lOther$edges[i];
      if (l$edges$entry != lOther$edges$entry) {
        return false;
      }
    }
    return true;
  }
}

class Query$ScanEvents$events$edges {
  Query$ScanEvents$events$edges({required this.cursor, required this.node});

  factory Query$ScanEvents$events$edges.fromJson(Map<String, dynamic> json) {
    final l$cursor = json['cursor'];
    final l$node = json['node'];
    return Query$ScanEvents$events$edges(
      cursor: (l$cursor as String),
      node: Fragment$CoreListedEvent.fromJson((l$node as Map<String, dynamic>)),
    );
  }

  final String cursor;

  final Fragment$CoreListedEvent node;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cursor = cursor;
    _resultData['cursor'] = l$cursor;
    final l$node = node;
    _resultData['node'] = l$node.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cursor = cursor;
    final l$node = node;
    return Object.hashAll([l$cursor, l$node]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ScanEvents$events$edges ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cursor = cursor;
    final lOther$cursor = other.cursor;
    if (l$cursor != lOther$cursor) {
      return false;
    }
    final l$node = node;
    final lOther$node = other.node;
    if (l$node != lOther$node) {
      return false;
    }
    return true;
  }
}

class Variables$Subscription$SubscribeCheckpoints {
  factory Variables$Subscription$SubscribeCheckpoints({
    String? after,
    int? afterCheckpoint,
  }) => Variables$Subscription$SubscribeCheckpoints._({
    if (after != null) r'after': after,
    if (afterCheckpoint != null) r'afterCheckpoint': afterCheckpoint,
  });

  Variables$Subscription$SubscribeCheckpoints._(this._$data);

  factory Variables$Subscription$SubscribeCheckpoints.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    if (data.containsKey('afterCheckpoint')) {
      final l$afterCheckpoint = data['afterCheckpoint'];
      result$data['afterCheckpoint'] = (l$afterCheckpoint as int?);
    }
    return Variables$Subscription$SubscribeCheckpoints._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get after => (_$data['after'] as String?);

  int? get afterCheckpoint => (_$data['afterCheckpoint'] as int?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    if (_$data.containsKey('afterCheckpoint')) {
      final l$afterCheckpoint = afterCheckpoint;
      result$data['afterCheckpoint'] = l$afterCheckpoint;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Subscription$SubscribeCheckpoints ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    final l$afterCheckpoint = afterCheckpoint;
    final lOther$afterCheckpoint = other.afterCheckpoint;
    if (_$data.containsKey('afterCheckpoint') !=
        other._$data.containsKey('afterCheckpoint')) {
      return false;
    }
    if (l$afterCheckpoint != lOther$afterCheckpoint) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$after = after;
    final l$afterCheckpoint = afterCheckpoint;
    return Object.hashAll([
      _$data.containsKey('after') ? l$after : const {},
      _$data.containsKey('afterCheckpoint') ? l$afterCheckpoint : const {},
    ]);
  }
}

class Subscription$SubscribeCheckpoints {
  Subscription$SubscribeCheckpoints({required this.checkpoints});

  factory Subscription$SubscribeCheckpoints.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$checkpoints = json['checkpoints'];
    return Subscription$SubscribeCheckpoints(
      checkpoints: Subscription$SubscribeCheckpoints$checkpoints.fromJson(
        (l$checkpoints as Map<String, dynamic>),
      ),
    );
  }

  final Subscription$SubscribeCheckpoints$checkpoints checkpoints;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$checkpoints = checkpoints;
    _resultData['checkpoints'] = l$checkpoints.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$checkpoints = checkpoints;
    return Object.hashAll([l$checkpoints]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$SubscribeCheckpoints ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$checkpoints = checkpoints;
    final lOther$checkpoints = other.checkpoints;
    if (l$checkpoints != lOther$checkpoints) {
      return false;
    }
    return true;
  }
}

const documentNodeSubscriptionSubscribeCheckpoints = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.subscription,
      name: NameNode(value: 'SubscribeCheckpoints'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'afterCheckpoint')),
          type: NamedTypeNode(
            name: NameNode(value: 'UInt53'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'checkpoints'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'after'),
                value: VariableNode(name: NameNode(value: 'after')),
              ),
              ArgumentNode(
                name: NameNode(value: 'afterCheckpoint'),
                value: VariableNode(name: NameNode(value: 'afterCheckpoint')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'cursor'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'node'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'CoreCheckpointFields'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreCheckpointFields,
  ],
);

class Subscription$SubscribeCheckpoints$checkpoints {
  Subscription$SubscribeCheckpoints$checkpoints({
    required this.cursor,
    required this.node,
  });

  factory Subscription$SubscribeCheckpoints$checkpoints.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$cursor = json['cursor'];
    final l$node = json['node'];
    return Subscription$SubscribeCheckpoints$checkpoints(
      cursor: (l$cursor as String),
      node: Fragment$CoreCheckpointFields.fromJson(
        (l$node as Map<String, dynamic>),
      ),
    );
  }

  final String cursor;

  final Fragment$CoreCheckpointFields node;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cursor = cursor;
    _resultData['cursor'] = l$cursor;
    final l$node = node;
    _resultData['node'] = l$node.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cursor = cursor;
    final l$node = node;
    return Object.hashAll([l$cursor, l$node]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$SubscribeCheckpoints$checkpoints ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cursor = cursor;
    final lOther$cursor = other.cursor;
    if (l$cursor != lOther$cursor) {
      return false;
    }
    final l$node = node;
    final lOther$node = other.node;
    if (l$node != lOther$node) {
      return false;
    }
    return true;
  }
}

class Variables$Subscription$SubscribeTransactions {
  factory Variables$Subscription$SubscribeTransactions({
    Input$TransactionFilter? filter,
    String? after,
    bool? includeEffects,
    bool? includeEvents,
    bool? includeBalanceChanges,
    bool? includeEffectsJson,
    bool? includeBcs,
    bool? includeTransaction,
  }) => Variables$Subscription$SubscribeTransactions._({
    if (filter != null) r'filter': filter,
    if (after != null) r'after': after,
    if (includeEffects != null) r'includeEffects': includeEffects,
    if (includeEvents != null) r'includeEvents': includeEvents,
    if (includeBalanceChanges != null)
      r'includeBalanceChanges': includeBalanceChanges,
    if (includeEffectsJson != null) r'includeEffectsJson': includeEffectsJson,
    if (includeBcs != null) r'includeBcs': includeBcs,
    if (includeTransaction != null) r'includeTransaction': includeTransaction,
  });

  Variables$Subscription$SubscribeTransactions._(this._$data);

  factory Variables$Subscription$SubscribeTransactions.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$TransactionFilter.fromJson(
              (l$filter as Map<String, dynamic>),
            );
    }
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    if (data.containsKey('includeEffects')) {
      final l$includeEffects = data['includeEffects'];
      result$data['includeEffects'] = (l$includeEffects as bool?);
    }
    if (data.containsKey('includeEvents')) {
      final l$includeEvents = data['includeEvents'];
      result$data['includeEvents'] = (l$includeEvents as bool?);
    }
    if (data.containsKey('includeBalanceChanges')) {
      final l$includeBalanceChanges = data['includeBalanceChanges'];
      result$data['includeBalanceChanges'] = (l$includeBalanceChanges as bool?);
    }
    if (data.containsKey('includeEffectsJson')) {
      final l$includeEffectsJson = data['includeEffectsJson'];
      result$data['includeEffectsJson'] = (l$includeEffectsJson as bool?);
    }
    if (data.containsKey('includeBcs')) {
      final l$includeBcs = data['includeBcs'];
      result$data['includeBcs'] = (l$includeBcs as bool?);
    }
    if (data.containsKey('includeTransaction')) {
      final l$includeTransaction = data['includeTransaction'];
      result$data['includeTransaction'] = (l$includeTransaction as bool?);
    }
    return Variables$Subscription$SubscribeTransactions._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$TransactionFilter? get filter =>
      (_$data['filter'] as Input$TransactionFilter?);

  String? get after => (_$data['after'] as String?);

  bool? get includeEffects => (_$data['includeEffects'] as bool?);

  bool? get includeEvents => (_$data['includeEvents'] as bool?);

  bool? get includeBalanceChanges => (_$data['includeBalanceChanges'] as bool?);

  bool? get includeEffectsJson => (_$data['includeEffectsJson'] as bool?);

  bool? get includeBcs => (_$data['includeBcs'] as bool?);

  bool? get includeTransaction => (_$data['includeTransaction'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    if (_$data.containsKey('includeEffects')) {
      final l$includeEffects = includeEffects;
      result$data['includeEffects'] = l$includeEffects;
    }
    if (_$data.containsKey('includeEvents')) {
      final l$includeEvents = includeEvents;
      result$data['includeEvents'] = l$includeEvents;
    }
    if (_$data.containsKey('includeBalanceChanges')) {
      final l$includeBalanceChanges = includeBalanceChanges;
      result$data['includeBalanceChanges'] = l$includeBalanceChanges;
    }
    if (_$data.containsKey('includeEffectsJson')) {
      final l$includeEffectsJson = includeEffectsJson;
      result$data['includeEffectsJson'] = l$includeEffectsJson;
    }
    if (_$data.containsKey('includeBcs')) {
      final l$includeBcs = includeBcs;
      result$data['includeBcs'] = l$includeBcs;
    }
    if (_$data.containsKey('includeTransaction')) {
      final l$includeTransaction = includeTransaction;
      result$data['includeTransaction'] = l$includeTransaction;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Subscription$SubscribeTransactions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    final l$includeEffects = includeEffects;
    final lOther$includeEffects = other.includeEffects;
    if (_$data.containsKey('includeEffects') !=
        other._$data.containsKey('includeEffects')) {
      return false;
    }
    if (l$includeEffects != lOther$includeEffects) {
      return false;
    }
    final l$includeEvents = includeEvents;
    final lOther$includeEvents = other.includeEvents;
    if (_$data.containsKey('includeEvents') !=
        other._$data.containsKey('includeEvents')) {
      return false;
    }
    if (l$includeEvents != lOther$includeEvents) {
      return false;
    }
    final l$includeBalanceChanges = includeBalanceChanges;
    final lOther$includeBalanceChanges = other.includeBalanceChanges;
    if (_$data.containsKey('includeBalanceChanges') !=
        other._$data.containsKey('includeBalanceChanges')) {
      return false;
    }
    if (l$includeBalanceChanges != lOther$includeBalanceChanges) {
      return false;
    }
    final l$includeEffectsJson = includeEffectsJson;
    final lOther$includeEffectsJson = other.includeEffectsJson;
    if (_$data.containsKey('includeEffectsJson') !=
        other._$data.containsKey('includeEffectsJson')) {
      return false;
    }
    if (l$includeEffectsJson != lOther$includeEffectsJson) {
      return false;
    }
    final l$includeBcs = includeBcs;
    final lOther$includeBcs = other.includeBcs;
    if (_$data.containsKey('includeBcs') !=
        other._$data.containsKey('includeBcs')) {
      return false;
    }
    if (l$includeBcs != lOther$includeBcs) {
      return false;
    }
    final l$includeTransaction = includeTransaction;
    final lOther$includeTransaction = other.includeTransaction;
    if (_$data.containsKey('includeTransaction') !=
        other._$data.containsKey('includeTransaction')) {
      return false;
    }
    if (l$includeTransaction != lOther$includeTransaction) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    final l$after = after;
    final l$includeEffects = includeEffects;
    final l$includeEvents = includeEvents;
    final l$includeBalanceChanges = includeBalanceChanges;
    final l$includeEffectsJson = includeEffectsJson;
    final l$includeBcs = includeBcs;
    final l$includeTransaction = includeTransaction;
    return Object.hashAll([
      _$data.containsKey('filter') ? l$filter : const {},
      _$data.containsKey('after') ? l$after : const {},
      _$data.containsKey('includeEffects') ? l$includeEffects : const {},
      _$data.containsKey('includeEvents') ? l$includeEvents : const {},
      _$data.containsKey('includeBalanceChanges')
          ? l$includeBalanceChanges
          : const {},
      _$data.containsKey('includeEffectsJson')
          ? l$includeEffectsJson
          : const {},
      _$data.containsKey('includeBcs') ? l$includeBcs : const {},
      _$data.containsKey('includeTransaction')
          ? l$includeTransaction
          : const {},
    ]);
  }
}

class Subscription$SubscribeTransactions {
  Subscription$SubscribeTransactions({required this.transactions});

  factory Subscription$SubscribeTransactions.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$transactions = json['transactions'];
    return Subscription$SubscribeTransactions(
      transactions: Subscription$SubscribeTransactions$transactions.fromJson(
        (l$transactions as Map<String, dynamic>),
      ),
    );
  }

  final Subscription$SubscribeTransactions$transactions transactions;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$transactions = transactions;
    _resultData['transactions'] = l$transactions.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$transactions = transactions;
    return Object.hashAll([l$transactions]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$SubscribeTransactions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$transactions = transactions;
    final lOther$transactions = other.transactions;
    if (l$transactions != lOther$transactions) {
      return false;
    }
    return true;
  }
}

const documentNodeSubscriptionSubscribeTransactions = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.subscription,
      name: NameNode(value: 'SubscribeTransactions'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'TransactionFilter'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEffects')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEvents')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'includeBalanceChanges'),
          ),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeEffectsJson')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeBcs')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeTransaction')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: BooleanValueNode(value: false)),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'transactions'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
              ArgumentNode(
                name: NameNode(value: 'after'),
                value: VariableNode(name: NameNode(value: 'after')),
              ),
              ArgumentNode(
                name: NameNode(value: 'progress'),
                value: BooleanValueNode(value: true),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'cursor'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'node'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'CoreTransactionFields'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreTransactionFields,
    fragmentDefinitionCoreBalanceChangePage,
    fragmentDefinitionCoreEventPage,
  ],
);

class Subscription$SubscribeTransactions$transactions {
  Subscription$SubscribeTransactions$transactions({
    required this.cursor,
    this.node,
  });

  factory Subscription$SubscribeTransactions$transactions.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$cursor = json['cursor'];
    final l$node = json['node'];
    return Subscription$SubscribeTransactions$transactions(
      cursor: (l$cursor as String),
      node: l$node == null
          ? null
          : Fragment$CoreTransactionFields.fromJson(
              (l$node as Map<String, dynamic>),
            ),
    );
  }

  final String cursor;

  final Fragment$CoreTransactionFields? node;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cursor = cursor;
    _resultData['cursor'] = l$cursor;
    final l$node = node;
    _resultData['node'] = l$node?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cursor = cursor;
    final l$node = node;
    return Object.hashAll([l$cursor, l$node]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$SubscribeTransactions$transactions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cursor = cursor;
    final lOther$cursor = other.cursor;
    if (l$cursor != lOther$cursor) {
      return false;
    }
    final l$node = node;
    final lOther$node = other.node;
    if (l$node != lOther$node) {
      return false;
    }
    return true;
  }
}

class Variables$Subscription$SubscribeEvents {
  factory Variables$Subscription$SubscribeEvents({
    Input$EventFilter? filter,
    String? after,
  }) => Variables$Subscription$SubscribeEvents._({
    if (filter != null) r'filter': filter,
    if (after != null) r'after': after,
  });

  Variables$Subscription$SubscribeEvents._(this._$data);

  factory Variables$Subscription$SubscribeEvents.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$EventFilter.fromJson((l$filter as Map<String, dynamic>));
    }
    if (data.containsKey('after')) {
      final l$after = data['after'];
      result$data['after'] = (l$after as String?);
    }
    return Variables$Subscription$SubscribeEvents._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$EventFilter? get filter => (_$data['filter'] as Input$EventFilter?);

  String? get after => (_$data['after'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    if (_$data.containsKey('after')) {
      final l$after = after;
      result$data['after'] = l$after;
    }
    return result$data;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Subscription$SubscribeEvents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    final l$after = after;
    final lOther$after = other.after;
    if (_$data.containsKey('after') != other._$data.containsKey('after')) {
      return false;
    }
    if (l$after != lOther$after) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    final l$after = after;
    return Object.hashAll([
      _$data.containsKey('filter') ? l$filter : const {},
      _$data.containsKey('after') ? l$after : const {},
    ]);
  }
}

class Subscription$SubscribeEvents {
  Subscription$SubscribeEvents({required this.events});

  factory Subscription$SubscribeEvents.fromJson(Map<String, dynamic> json) {
    final l$events = json['events'];
    return Subscription$SubscribeEvents(
      events: Subscription$SubscribeEvents$events.fromJson(
        (l$events as Map<String, dynamic>),
      ),
    );
  }

  final Subscription$SubscribeEvents$events events;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$events = events;
    _resultData['events'] = l$events.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$events = events;
    return Object.hashAll([l$events]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$SubscribeEvents ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$events = events;
    final lOther$events = other.events;
    if (l$events != lOther$events) {
      return false;
    }
    return true;
  }
}

const documentNodeSubscriptionSubscribeEvents = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.subscription,
      name: NameNode(value: 'SubscribeEvents'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'EventFilter'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'after')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'events'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
              ArgumentNode(
                name: NameNode(value: 'after'),
                value: VariableNode(name: NameNode(value: 'after')),
              ),
              ArgumentNode(
                name: NameNode(value: 'progress'),
                value: BooleanValueNode(value: true),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'cursor'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'node'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'CoreListedEvent'),
                        directives: [],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    fragmentDefinitionCoreListedEvent,
  ],
);

class Subscription$SubscribeEvents$events {
  Subscription$SubscribeEvents$events({required this.cursor, this.node});

  factory Subscription$SubscribeEvents$events.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$cursor = json['cursor'];
    final l$node = json['node'];
    return Subscription$SubscribeEvents$events(
      cursor: (l$cursor as String),
      node: l$node == null
          ? null
          : Fragment$CoreListedEvent.fromJson((l$node as Map<String, dynamic>)),
    );
  }

  final String cursor;

  final Fragment$CoreListedEvent? node;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cursor = cursor;
    _resultData['cursor'] = l$cursor;
    final l$node = node;
    _resultData['node'] = l$node?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cursor = cursor;
    final l$node = node;
    return Object.hashAll([l$cursor, l$node]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$SubscribeEvents$events ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cursor = cursor;
    final lOther$cursor = other.cursor;
    if (l$cursor != lOther$cursor) {
      return false;
    }
    final l$node = node;
    final lOther$node = other.node;
    if (l$node != lOther$node) {
      return false;
    }
    return true;
  }
}
