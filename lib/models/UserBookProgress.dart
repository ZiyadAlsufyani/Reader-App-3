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
  final String id;
  final User? _user;
  final String? _bookId;
  final int? _lastSlideNumber;
  final amplify_core.TemporalDateTime? _updatedAt;
  final amplify_core.TemporalDateTime? _createdAt;

  @override
  getInstanceType() => classType;

  @Deprecated(
      '[getId] is being deprecated in favor of custom primary key feature. Use getter [modelIdentifier] to get model identifier.')
  @override
  String getId() => id;

  UserBookProgressModelIdentifier get modelIdentifier {
    return UserBookProgressModelIdentifier(id: id);
  }

  User? get user {
    return _user;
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

  amplify_core.TemporalDateTime? get createdAt {
    return _createdAt;
  }

  const UserBookProgress._internal(
      {required this.id,
      user,
      required bookId,
      required lastSlideNumber,
      required updatedAt,
      createdAt})
      : _user = user,
        _bookId = bookId,
        _lastSlideNumber = lastSlideNumber,
        _updatedAt = updatedAt,
        _createdAt = createdAt;

  factory UserBookProgress(
      {String? id,
      User? user,
      required String bookId,
      required int lastSlideNumber,
      required amplify_core.TemporalDateTime updatedAt}) {
    return UserBookProgress._internal(
        id: id == null ? amplify_core.UUID.getUUID() : id,
        user: user,
        bookId: bookId,
        lastSlideNumber: lastSlideNumber,
        updatedAt: updatedAt);
  }

  bool equals(Object other) {
    return this == other;
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserBookProgress &&
        id == other.id &&
        _user == other._user &&
        _bookId == other._bookId &&
        _lastSlideNumber == other._lastSlideNumber &&
        _updatedAt == other._updatedAt;
  }

  @override
  int get hashCode => toString().hashCode;

  @override
  String toString() {
    var buffer = new StringBuffer();

    buffer.write("UserBookProgress {");
    buffer.write("id=" + "$id" + ", ");
    buffer.write("user=" + (_user != null ? _user.toString() : "null") + ", ");
    buffer.write("bookId=" + "$_bookId" + ", ");
    buffer.write("lastSlideNumber=" +
        (_lastSlideNumber != null ? _lastSlideNumber.toString() : "null") +
        ", ");
    buffer.write("updatedAt=" +
        (_updatedAt != null ? _updatedAt.format() : "null") +
        ", ");
    buffer.write(
        "createdAt=" + (_createdAt != null ? _createdAt.format() : "null"));
    buffer.write("}");

    return buffer.toString();
  }

  UserBookProgress copyWith(
      {User? user,
      String? bookId,
      int? lastSlideNumber,
      amplify_core.TemporalDateTime? updatedAt}) {
    return UserBookProgress._internal(
        id: id,
        user: user ?? this.user,
        bookId: bookId ?? this.bookId,
        lastSlideNumber: lastSlideNumber ?? this.lastSlideNumber,
        updatedAt: updatedAt ?? this.updatedAt);
  }

  UserBookProgress copyWithModelFieldValues(
      {ModelFieldValue<User?>? user,
      ModelFieldValue<String>? bookId,
      ModelFieldValue<int>? lastSlideNumber,
      ModelFieldValue<amplify_core.TemporalDateTime>? updatedAt}) {
    return UserBookProgress._internal(
        id: id,
        user: user == null ? this.user : user.value,
        bookId: bookId == null ? this.bookId : bookId.value,
        lastSlideNumber: lastSlideNumber == null
            ? this.lastSlideNumber
            : lastSlideNumber.value,
        updatedAt: updatedAt == null ? this.updatedAt : updatedAt.value);
  }

  UserBookProgress.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        _user = json['user'] != null
            ? json['user']['serializedData'] != null
                ? User.fromJson(new Map<String, dynamic>.from(
                    json['user']['serializedData']))
                : User.fromJson(new Map<String, dynamic>.from(json['user']))
            : null,
        _bookId = json['bookId'],
        _lastSlideNumber = (json['lastSlideNumber'] as num?)?.toInt(),
        _updatedAt = json['updatedAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['updatedAt'])
            : null,
        _createdAt = json['createdAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['createdAt'])
            : null;

  Map<String, dynamic> toJson() => {
        'id': id,
        'user': _user?.toJson(),
        'bookId': _bookId,
        'lastSlideNumber': _lastSlideNumber,
        'updatedAt': _updatedAt?.format(),
        'createdAt': _createdAt?.format()
      };

  Map<String, Object?> toMap() => {
        'id': id,
        'user': _user,
        'bookId': _bookId,
        'lastSlideNumber': _lastSlideNumber,
        'updatedAt': _updatedAt,
        'createdAt': _createdAt
      };

  static final amplify_core
      .QueryModelIdentifier<UserBookProgressModelIdentifier> MODEL_IDENTIFIER =
      amplify_core.QueryModelIdentifier<UserBookProgressModelIdentifier>();
  static final ID = amplify_core.QueryField(fieldName: "id");
  static final USER = amplify_core.QueryField(
      fieldName: "user",
      fieldType: amplify_core.ModelFieldType(
          amplify_core.ModelFieldTypeEnum.model,
          ofModelName: 'User'));
  static final BOOKID = amplify_core.QueryField(fieldName: "bookId");
  static final LASTSLIDENUMBER =
      amplify_core.QueryField(fieldName: "lastSlideNumber");
  static final UPDATEDAT = amplify_core.QueryField(fieldName: "updatedAt");
  static var schema = amplify_core.Model.defineSchema(
      define: (amplify_core.ModelSchemaDefinition modelSchemaDefinition) {
    modelSchemaDefinition.name = "UserBookProgress";
    modelSchemaDefinition.pluralName = "UserBookProgresses";

    modelSchemaDefinition.authRules = [
      amplify_core.AuthRule(
          authStrategy: amplify_core.AuthStrategy.OWNER,
          ownerField: "userId",
          identityClaim: "sub",
          provider: amplify_core.AuthRuleProvider.USERPOOLS,
          operations: const [
            amplify_core.ModelOperation.CREATE,
            amplify_core.ModelOperation.READ,
            amplify_core.ModelOperation.UPDATE,
            amplify_core.ModelOperation.DELETE
          ])
    ];

    modelSchemaDefinition.indexes = [
      amplify_core.ModelIndex(fields: const ["userId"], name: "byUser")
    ];

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.id());

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.belongsTo(
        key: UserBookProgress.USER,
        isRequired: false,
        targetNames: ['userId'],
        ofModelName: 'User'));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: UserBookProgress.BOOKID,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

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
  final String id;

  /** Create an instance of UserBookProgressModelIdentifier using [id] the primary key. */
  const UserBookProgressModelIdentifier({required this.id});

  @override
  Map<String, dynamic> serializeAsMap() => (<String, dynamic>{'id': id});

  @override
  List<Map<String, dynamic>> serializeAsList() => serializeAsMap()
      .entries
      .map((entry) => (<String, dynamic>{entry.key: entry.value}))
      .toList();

  @override
  String serializeAsString() => serializeAsMap().values.join('#');

  @override
  String toString() => 'UserBookProgressModelIdentifier(id: $id)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is UserBookProgressModelIdentifier && id == other.id;
  }

  @override
  int get hashCode => id.hashCode;
}
