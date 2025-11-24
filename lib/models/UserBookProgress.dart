/*
* Copyright 2021 Amazon.com, Inc. or its affiliates. All Rights Reserved.
*
* Licensed under the Apache License, Version 2.0 (the "License").
* You may not use this file except in compliance with the License.
* A copy of the License is located at
*
*  http://aws.amazon.com/apache2.0
*
* or in the "license" file accompanying this file. This file is distributed
* on an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either
* express or implied. See the License for the specific language governing
* permissions and limitations under the License.
*/

// NOTE: This file is generated and may not follow lint rules defined in your app
// Generated files can be excluded from analysis in analysis_options.yaml
// For more info, see: https://dart.dev/guides/language/analysis-options#excluding-code-from-analysis

// ignore_for_file: public_member_api_docs, annotate_overrides, dead_code, dead_codepublic_member_api_docs, depend_on_referenced_packages, file_names, library_private_types_in_public_api, no_leading_underscores_for_library_prefixes, no_leading_underscores_for_local_identifiers, non_constant_identifier_names, null_check_on_nullable_type_parameter, override_on_non_overriding_member, prefer_adjacent_string_concatenation, prefer_const_constructors, prefer_if_null_operators, prefer_interpolation_to_compose_strings, slash_for_doc_comments, sort_child_properties_last, unnecessary_const, unnecessary_constructor_name, unnecessary_late, unnecessary_new, unnecessary_null_aware_assignments, unnecessary_nullable_for_final_variable_declarations, unnecessary_string_interpolations, use_build_context_synchronously

import 'ModelProvider.dart';
import 'package:amplify_core/amplify_core.dart' as amplify_core;

/** This is an auto generated class representing the UserBookProgress type in your schema. */
class UserBookProgress extends amplify_core.Model {
  static const classType = const _UserBookProgressModelType();
  final String? _userId;
  final String? _bookId;
  final User? _user;
  final int? _lastSlideNumber;
  final amplify_core.TemporalDateTime? _updatedAt;
  final bool? _isSaved;
  final bool? _isFinished;
  final amplify_core.TemporalDateTime? _createdAt;

  @override
  getInstanceType() => classType;

  @Deprecated(
      '[getId] is being deprecated in favor of custom primary key feature. Use getter [modelIdentifier] to get model identifier.')
  @override
  String getId() => modelIdentifier.serializeAsString();

  UserBookProgressModelIdentifier get modelIdentifier {
    try {
      return UserBookProgressModelIdentifier(
          userId: _userId!, bookId: _bookId!);
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  String get userId {
    try {
      return _userId!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  String get bookId {
    try {
      return _bookId!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  User? get user {
    return _user;
  }

  int get lastSlideNumber {
    try {
      return _lastSlideNumber!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  amplify_core.TemporalDateTime get updatedAt {
    try {
      return _updatedAt!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  bool? get isSaved {
    return _isSaved;
  }

  bool? get isFinished {
    return _isFinished;
  }

  amplify_core.TemporalDateTime? get createdAt {
    return _createdAt;
  }

  const UserBookProgress._internal(
      {required userId,
      required bookId,
      user,
      required lastSlideNumber,
      required updatedAt,
      isSaved,
      isFinished,
      createdAt})
      : _userId = userId,
        _bookId = bookId,
        _user = user,
        _lastSlideNumber = lastSlideNumber,
        _updatedAt = updatedAt,
        _isSaved = isSaved,
        _isFinished = isFinished,
        _createdAt = createdAt;

  factory UserBookProgress(
      {required String userId,
      required String bookId,
      User? user,
      required int lastSlideNumber,
      required amplify_core.TemporalDateTime updatedAt,
      bool? isSaved,
      bool? isFinished}) {
    return UserBookProgress._internal(
        userId: userId,
        bookId: bookId,
        user: user,
        lastSlideNumber: lastSlideNumber,
        updatedAt: updatedAt,
        isSaved: isSaved,
        isFinished: isFinished);
  }

  bool equals(Object other) {
    return this == other;
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserBookProgress &&
        _userId == other._userId &&
        _bookId == other._bookId &&
        _user == other._user &&
        _lastSlideNumber == other._lastSlideNumber &&
        _updatedAt == other._updatedAt &&
        _isSaved == other._isSaved &&
        _isFinished == other._isFinished;
  }

  @override
  int get hashCode => toString().hashCode;

  @override
  String toString() {
    var buffer = new StringBuffer();

    buffer.write("UserBookProgress {");
    buffer.write("userId=" + "$_userId" + ", ");
    buffer.write("bookId=" + "$_bookId" + ", ");
    buffer.write("user=" + (_user != null ? _user.toString() : "null") + ", ");
    buffer.write("lastSlideNumber=" +
        (_lastSlideNumber != null ? _lastSlideNumber.toString() : "null") +
        ", ");
    buffer.write("updatedAt=" +
        (_updatedAt != null ? _updatedAt.format() : "null") +
        ", ");
    buffer.write(
        "isSaved=" + (_isSaved != null ? _isSaved.toString() : "null") + ", ");
    buffer.write("isFinished=" +
        (_isFinished != null ? _isFinished.toString() : "null") +
        ", ");
    buffer.write(
        "createdAt=" + (_createdAt != null ? _createdAt.format() : "null"));
    buffer.write("}");

    return buffer.toString();
  }

  UserBookProgress copyWith(
      {User? user,
      int? lastSlideNumber,
      amplify_core.TemporalDateTime? updatedAt,
      bool? isSaved,
      bool? isFinished}) {
    return UserBookProgress._internal(
        userId: userId,
        bookId: bookId,
        user: user ?? this.user,
        lastSlideNumber: lastSlideNumber ?? this.lastSlideNumber,
        updatedAt: updatedAt ?? this.updatedAt,
        isSaved: isSaved ?? this.isSaved,
        isFinished: isFinished ?? this.isFinished);
  }

  UserBookProgress copyWithModelFieldValues(
      {ModelFieldValue<User?>? user,
      ModelFieldValue<int>? lastSlideNumber,
      ModelFieldValue<amplify_core.TemporalDateTime>? updatedAt,
      ModelFieldValue<bool?>? isSaved,
      ModelFieldValue<bool?>? isFinished}) {
    return UserBookProgress._internal(
        userId: userId,
        bookId: bookId,
        user: user == null ? this.user : user.value,
        lastSlideNumber: lastSlideNumber == null
            ? this.lastSlideNumber
            : lastSlideNumber.value,
        updatedAt: updatedAt == null ? this.updatedAt : updatedAt.value,
        isSaved: isSaved == null ? this.isSaved : isSaved.value,
        isFinished: isFinished == null ? this.isFinished : isFinished.value);
  }

  UserBookProgress.fromJson(Map<String, dynamic> json)
      : _userId = json['userId'],
        _bookId = json['bookId'],
        _user = json['user'] != null
            ? json['user']['serializedData'] != null
                ? User.fromJson(new Map<String, dynamic>.from(
                    json['user']['serializedData']))
                : User.fromJson(new Map<String, dynamic>.from(json['user']))
            : null,
        _lastSlideNumber = (json['lastSlideNumber'] as num?)?.toInt(),
        _updatedAt = json['updatedAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['updatedAt'])
            : null,
        _isSaved = json['isSaved'],
        _isFinished = json['isFinished'],
        _createdAt = json['createdAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['createdAt'])
            : null;

  Map<String, dynamic> toJson() => {
        'userId': _userId,
        'bookId': _bookId,
        'user': _user?.toJson(),
        'lastSlideNumber': _lastSlideNumber,
        'updatedAt': _updatedAt?.format(),
        'isSaved': _isSaved,
        'isFinished': _isFinished,
        'createdAt': _createdAt?.format()
      };

  Map<String, Object?> toMap() => {
        'userId': _userId,
        'bookId': _bookId,
        'user': _user,
        'lastSlideNumber': _lastSlideNumber,
        'updatedAt': _updatedAt,
        'isSaved': _isSaved,
        'isFinished': _isFinished,
        'createdAt': _createdAt
      };

  static final amplify_core
      .QueryModelIdentifier<UserBookProgressModelIdentifier> MODEL_IDENTIFIER =
      amplify_core.QueryModelIdentifier<UserBookProgressModelIdentifier>();
  static final USERID = amplify_core.QueryField(fieldName: "userId");
  static final BOOKID = amplify_core.QueryField(fieldName: "bookId");
  static final USER = amplify_core.QueryField(
      fieldName: "user",
      fieldType: amplify_core.ModelFieldType(
          amplify_core.ModelFieldTypeEnum.model,
          ofModelName: 'User'));
  static final LASTSLIDENUMBER =
      amplify_core.QueryField(fieldName: "lastSlideNumber");
  static final UPDATEDAT = amplify_core.QueryField(fieldName: "updatedAt");
  static final ISSAVED = amplify_core.QueryField(fieldName: "isSaved");
  static final ISFINISHED = amplify_core.QueryField(fieldName: "isFinished");
  static var schema = amplify_core.Model.defineSchema(
      define: (amplify_core.ModelSchemaDefinition modelSchemaDefinition) {
    modelSchemaDefinition.name = "UserBookProgress";
    modelSchemaDefinition.pluralName = "UserBookProgresses";

    modelSchemaDefinition.authRules = [
      amplify_core.AuthRule(
          authStrategy: amplify_core.AuthStrategy.OWNER,
          ownerField: "userId",
          identityClaim: "cognito:username",
          provider: amplify_core.AuthRuleProvider.USERPOOLS,
          operations: const [
            amplify_core.ModelOperation.CREATE,
            amplify_core.ModelOperation.READ,
            amplify_core.ModelOperation.UPDATE,
            amplify_core.ModelOperation.DELETE
          ])
    ];

    modelSchemaDefinition.indexes = [
      amplify_core.ModelIndex(fields: const ["userId", "bookId"], name: null),
      amplify_core.ModelIndex(
          fields: const ["userId", "updatedAt"], name: "byUser")
    ];

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: UserBookProgress.USERID,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: UserBookProgress.BOOKID,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.belongsTo(
        key: UserBookProgress.USER,
        isRequired: false,
        targetNames: ['userId'],
        ofModelName: 'User'));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: UserBookProgress.LASTSLIDENUMBER,
        isRequired: true,
        ofType:
            amplify_core.ModelFieldType(amplify_core.ModelFieldTypeEnum.int)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: UserBookProgress.UPDATEDAT,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.dateTime)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: UserBookProgress.ISSAVED,
        isRequired: false,
        ofType:
            amplify_core.ModelFieldType(amplify_core.ModelFieldTypeEnum.bool)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: UserBookProgress.ISFINISHED,
        isRequired: false,
        ofType:
            amplify_core.ModelFieldType(amplify_core.ModelFieldTypeEnum.bool)));

    modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.nonQueryField(
            fieldName: 'createdAt',
            isRequired: false,
            isReadOnly: true,
            ofType: amplify_core.ModelFieldType(
                amplify_core.ModelFieldTypeEnum.dateTime)));
  });
}

class _UserBookProgressModelType
    extends amplify_core.ModelType<UserBookProgress> {
  const _UserBookProgressModelType();

  @override
  UserBookProgress fromJson(Map<String, dynamic> jsonData) {
    return UserBookProgress.fromJson(jsonData);
  }

  @override
  String modelName() {
    return 'UserBookProgress';
  }
}

/**
 * This is an auto generated class representing the model identifier
 * of [UserBookProgress] in your schema.
 */
class UserBookProgressModelIdentifier
    implements amplify_core.ModelIdentifier<UserBookProgress> {
  final String userId;
  final String bookId;

  /**
   * Create an instance of UserBookProgressModelIdentifier using [userId] the primary key.
   * And [bookId] the sort key.
   */
  const UserBookProgressModelIdentifier(
      {required this.userId, required this.bookId});

  @override
  Map<String, dynamic> serializeAsMap() =>
      (<String, dynamic>{'userId': userId, 'bookId': bookId});

  @override
  List<Map<String, dynamic>> serializeAsList() => serializeAsMap()
      .entries
      .map((entry) => (<String, dynamic>{entry.key: entry.value}))
      .toList();

  @override
  String serializeAsString() => serializeAsMap().values.join('#');

  @override
  String toString() =>
      'UserBookProgressModelIdentifier(userId: $userId, bookId: $bookId)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is UserBookProgressModelIdentifier &&
        userId == other.userId &&
        bookId == other.bookId;
  }

  @override
  int get hashCode => userId.hashCode ^ bookId.hashCode;
}
