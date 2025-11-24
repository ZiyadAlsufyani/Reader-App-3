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

/** This is an auto generated class representing the Badge type in your schema. */
class Badge extends amplify_core.Model {
  static const classType = const _BadgeModelType();
  final String id;
  final User? _user;
  final String? _name;
  final String? _iconUrl;
  final amplify_core.TemporalDateTime? _earnedAt;
  final amplify_core.TemporalDateTime? _createdAt;
  final amplify_core.TemporalDateTime? _updatedAt;

  @override
  getInstanceType() => classType;

  @Deprecated(
      '[getId] is being deprecated in favor of custom primary key feature. Use getter [modelIdentifier] to get model identifier.')
  @override
  String getId() => id;

  BadgeModelIdentifier get modelIdentifier {
    return BadgeModelIdentifier(id: id);
  }

  User? get user {
    return _user;
  }

  String get name {
    try {
      return _name!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  String? get iconUrl {
    return _iconUrl;
  }

  amplify_core.TemporalDateTime get earnedAt {
    try {
      return _earnedAt!;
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

  amplify_core.TemporalDateTime? get updatedAt {
    return _updatedAt;
  }

  const Badge._internal(
      {required this.id,
      user,
      required name,
      iconUrl,
      required earnedAt,
      createdAt,
      updatedAt})
      : _user = user,
        _name = name,
        _iconUrl = iconUrl,
        _earnedAt = earnedAt,
        _createdAt = createdAt,
        _updatedAt = updatedAt;

  factory Badge(
      {String? id,
      User? user,
      required String name,
      String? iconUrl,
      required amplify_core.TemporalDateTime earnedAt}) {
    return Badge._internal(
        id: id == null ? amplify_core.UUID.getUUID() : id,
        user: user,
        name: name,
        iconUrl: iconUrl,
        earnedAt: earnedAt);
  }

  bool equals(Object other) {
    return this == other;
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Badge &&
        id == other.id &&
        _user == other._user &&
        _name == other._name &&
        _iconUrl == other._iconUrl &&
        _earnedAt == other._earnedAt;
  }

  @override
  int get hashCode => toString().hashCode;

  @override
  String toString() {
    var buffer = new StringBuffer();

    buffer.write("Badge {");
    buffer.write("id=" + "$id" + ", ");
    buffer.write("user=" + (_user != null ? _user.toString() : "null") + ", ");
    buffer.write("name=" + "$_name" + ", ");
    buffer.write("iconUrl=" + "$_iconUrl" + ", ");
    buffer.write(
        "earnedAt=" + (_earnedAt != null ? _earnedAt.format() : "null") + ", ");
    buffer.write("createdAt=" +
        (_createdAt != null ? _createdAt.format() : "null") +
        ", ");
    buffer.write(
        "updatedAt=" + (_updatedAt != null ? _updatedAt.format() : "null"));
    buffer.write("}");

    return buffer.toString();
  }

  Badge copyWith(
      {User? user,
      String? name,
      String? iconUrl,
      amplify_core.TemporalDateTime? earnedAt}) {
    return Badge._internal(
        id: id,
        user: user ?? this.user,
        name: name ?? this.name,
        iconUrl: iconUrl ?? this.iconUrl,
        earnedAt: earnedAt ?? this.earnedAt);
  }

  Badge copyWithModelFieldValues(
      {ModelFieldValue<User?>? user,
      ModelFieldValue<String>? name,
      ModelFieldValue<String?>? iconUrl,
      ModelFieldValue<amplify_core.TemporalDateTime>? earnedAt}) {
    return Badge._internal(
        id: id,
        user: user == null ? this.user : user.value,
        name: name == null ? this.name : name.value,
        iconUrl: iconUrl == null ? this.iconUrl : iconUrl.value,
        earnedAt: earnedAt == null ? this.earnedAt : earnedAt.value);
  }

  Badge.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        _user = json['user'] != null
            ? json['user']['serializedData'] != null
                ? User.fromJson(new Map<String, dynamic>.from(
                    json['user']['serializedData']))
                : User.fromJson(new Map<String, dynamic>.from(json['user']))
            : null,
        _name = json['name'],
        _iconUrl = json['iconUrl'],
        _earnedAt = json['earnedAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['earnedAt'])
            : null,
        _createdAt = json['createdAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['createdAt'])
            : null,
        _updatedAt = json['updatedAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['updatedAt'])
            : null;

  Map<String, dynamic> toJson() => {
        'id': id,
        'user': _user?.toJson(),
        'name': _name,
        'iconUrl': _iconUrl,
        'earnedAt': _earnedAt?.format(),
        'createdAt': _createdAt?.format(),
        'updatedAt': _updatedAt?.format()
      };

  Map<String, Object?> toMap() => {
        'id': id,
        'user': _user,
        'name': _name,
        'iconUrl': _iconUrl,
        'earnedAt': _earnedAt,
        'createdAt': _createdAt,
        'updatedAt': _updatedAt
      };

  static final amplify_core.QueryModelIdentifier<BadgeModelIdentifier>
      MODEL_IDENTIFIER =
      amplify_core.QueryModelIdentifier<BadgeModelIdentifier>();
  static final ID = amplify_core.QueryField(fieldName: "id");
  static final USER = amplify_core.QueryField(
      fieldName: "user",
      fieldType: amplify_core.ModelFieldType(
          amplify_core.ModelFieldTypeEnum.model,
          ofModelName: 'User'));
  static final NAME = amplify_core.QueryField(fieldName: "name");
  static final ICONURL = amplify_core.QueryField(fieldName: "iconUrl");
  static final EARNEDAT = amplify_core.QueryField(fieldName: "earnedAt");
  static var schema = amplify_core.Model.defineSchema(
      define: (amplify_core.ModelSchemaDefinition modelSchemaDefinition) {
    modelSchemaDefinition.name = "Badge";
    modelSchemaDefinition.pluralName = "Badges";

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
      amplify_core.ModelIndex(fields: const ["userId"], name: "byUser")
    ];

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.id());

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.belongsTo(
        key: Badge.USER,
        isRequired: false,
        targetNames: ['userId'],
        ofModelName: 'User'));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Badge.NAME,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Badge.ICONURL,
        isRequired: false,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Badge.EARNEDAT,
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

    modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.nonQueryField(
            fieldName: 'updatedAt',
            isRequired: false,
            isReadOnly: true,
            ofType: amplify_core.ModelFieldType(
                amplify_core.ModelFieldTypeEnum.dateTime)));
  });
}

class _BadgeModelType extends amplify_core.ModelType<Badge> {
  const _BadgeModelType();

  @override
  Badge fromJson(Map<String, dynamic> jsonData) {
    return Badge.fromJson(jsonData);
  }

  @override
  String modelName() {
    return 'Badge';
  }
}

/**
 * This is an auto generated class representing the model identifier
 * of [Badge] in your schema.
 */
class BadgeModelIdentifier implements amplify_core.ModelIdentifier<Badge> {
  final String id;

  /** Create an instance of BadgeModelIdentifier using [id] the primary key. */
  const BadgeModelIdentifier({required this.id});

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
  String toString() => 'BadgeModelIdentifier(id: $id)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is BadgeModelIdentifier && id == other.id;
  }

  @override
  int get hashCode => id.hashCode;
}
