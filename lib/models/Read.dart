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
import 'package:collection/collection.dart';

/** This is an auto generated class representing the Read type in your schema. */
class Read extends amplify_core.Model {
  static const classType = const _ReadModelType();
  final String id;
  final String? _title;
  final String? _description;
  final String? _thumbnailUrl;
  final String? _authorName;
  final ReadStatus? _status;
  final BookCategory? _category;
  final User? _user;
  final List<Slide>? _slides;
  final amplify_core.TemporalDateTime? _createdAt;
  final amplify_core.TemporalDateTime? _updatedAt;

  @override
  getInstanceType() => classType;

  @Deprecated(
      '[getId] is being deprecated in favor of custom primary key feature. Use getter [modelIdentifier] to get model identifier.')
  @override
  String getId() => id;

  ReadModelIdentifier get modelIdentifier {
    return ReadModelIdentifier(id: id);
  }

  String get title {
    try {
      return _title!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  String? get description {
    return _description;
  }

  String get thumbnailUrl {
    try {
      return _thumbnailUrl!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  String get authorName {
    try {
      return _authorName!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  ReadStatus? get status {
    return _status;
  }

  BookCategory? get category {
    return _category;
  }

  User? get user {
    return _user;
  }

  List<Slide>? get slides {
    return _slides;
  }

  amplify_core.TemporalDateTime? get createdAt {
    return _createdAt;
  }

  amplify_core.TemporalDateTime? get updatedAt {
    return _updatedAt;
  }

  const Read._internal(
      {required this.id,
      required title,
      description,
      required thumbnailUrl,
      required authorName,
      status,
      category,
      user,
      slides,
      createdAt,
      updatedAt})
      : _title = title,
        _description = description,
        _thumbnailUrl = thumbnailUrl,
        _authorName = authorName,
        _status = status,
        _category = category,
        _user = user,
        _slides = slides,
        _createdAt = createdAt,
        _updatedAt = updatedAt;

  factory Read(
      {String? id,
      required String title,
      String? description,
      required String thumbnailUrl,
      required String authorName,
      ReadStatus? status,
      BookCategory? category,
      User? user,
      List<Slide>? slides}) {
    return Read._internal(
        id: id == null ? amplify_core.UUID.getUUID() : id,
        title: title,
        description: description,
        thumbnailUrl: thumbnailUrl,
        authorName: authorName,
        status: status,
        category: category,
        user: user,
        slides: slides != null ? List<Slide>.unmodifiable(slides) : slides);
  }

  bool equals(Object other) {
    return this == other;
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Read &&
        id == other.id &&
        _title == other._title &&
        _description == other._description &&
        _thumbnailUrl == other._thumbnailUrl &&
        _authorName == other._authorName &&
        _status == other._status &&
        _category == other._category &&
        _user == other._user &&
        DeepCollectionEquality().equals(_slides, other._slides);
  }

  @override
  int get hashCode => toString().hashCode;

  @override
  String toString() {
    var buffer = new StringBuffer();

    buffer.write("Read {");
    buffer.write("id=" + "$id" + ", ");
    buffer.write("title=" + "$_title" + ", ");
    buffer.write("description=" + "$_description" + ", ");
    buffer.write("thumbnailUrl=" + "$_thumbnailUrl" + ", ");
    buffer.write("authorName=" + "$_authorName" + ", ");
    buffer.write("status=" +
        (_status != null ? amplify_core.enumToString(_status)! : "null") +
        ", ");
    buffer.write("category=" +
        (_category != null ? amplify_core.enumToString(_category)! : "null") +
        ", ");
    buffer.write("user=" + (_user != null ? _user.toString() : "null") + ", ");
    buffer.write("createdAt=" +
        (_createdAt != null ? _createdAt.format() : "null") +
        ", ");
    buffer.write(
        "updatedAt=" + (_updatedAt != null ? _updatedAt.format() : "null"));
    buffer.write("}");

    return buffer.toString();
  }

  Read copyWith(
      {String? title,
      String? description,
      String? thumbnailUrl,
      String? authorName,
      ReadStatus? status,
      BookCategory? category,
      User? user,
      List<Slide>? slides}) {
    return Read._internal(
        id: id,
        title: title ?? this.title,
        description: description ?? this.description,
        thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
        authorName: authorName ?? this.authorName,
        status: status ?? this.status,
        category: category ?? this.category,
        user: user ?? this.user,
        slides: slides ?? this.slides);
  }

  Read copyWithModelFieldValues(
      {ModelFieldValue<String>? title,
      ModelFieldValue<String?>? description,
      ModelFieldValue<String>? thumbnailUrl,
      ModelFieldValue<String>? authorName,
      ModelFieldValue<ReadStatus?>? status,
      ModelFieldValue<BookCategory?>? category,
      ModelFieldValue<User?>? user,
      ModelFieldValue<List<Slide>?>? slides}) {
    return Read._internal(
        id: id,
        title: title == null ? this.title : title.value,
        description: description == null ? this.description : description.value,
        thumbnailUrl:
            thumbnailUrl == null ? this.thumbnailUrl : thumbnailUrl.value,
        authorName: authorName == null ? this.authorName : authorName.value,
        status: status == null ? this.status : status.value,
        category: category == null ? this.category : category.value,
        user: user == null ? this.user : user.value,
        slides: slides == null ? this.slides : slides.value);
  }

  Read.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        _title = json['title'],
        _description = json['description'],
        _thumbnailUrl = json['thumbnailUrl'],
        _authorName = json['authorName'],
        _status = amplify_core.enumFromString<ReadStatus>(
            json['status'], ReadStatus.values),
        _category = amplify_core.enumFromString<BookCategory>(
            json['category'], BookCategory.values),
        _user = json['user'] != null
            ? json['user']['serializedData'] != null
                ? User.fromJson(new Map<String, dynamic>.from(
                    json['user']['serializedData']))
                : User.fromJson(new Map<String, dynamic>.from(json['user']))
            : null,
        _slides = json['slides'] is Map
            ? (json['slides']['items'] is List
                ? (json['slides']['items'] as List)
                    .where((e) => e != null)
                    .map(
                        (e) => Slide.fromJson(new Map<String, dynamic>.from(e)))
                    .toList()
                : null)
            : (json['slides'] is List
                ? (json['slides'] as List)
                    .where((e) => e?['serializedData'] != null)
                    .map((e) => Slide.fromJson(
                        new Map<String, dynamic>.from(e?['serializedData'])))
                    .toList()
                : null),
        _createdAt = json['createdAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['createdAt'])
            : null,
        _updatedAt = json['updatedAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['updatedAt'])
            : null;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': _title,
        'description': _description,
        'thumbnailUrl': _thumbnailUrl,
        'authorName': _authorName,
        'status': amplify_core.enumToString(_status),
        'category': amplify_core.enumToString(_category),
        'user': _user?.toJson(),
        'slides': _slides?.map((Slide? e) => e?.toJson()).toList(),
        'createdAt': _createdAt?.format(),
        'updatedAt': _updatedAt?.format()
      };

  Map<String, Object?> toMap() => {
        'id': id,
        'title': _title,
        'description': _description,
        'thumbnailUrl': _thumbnailUrl,
        'authorName': _authorName,
        'status': _status,
        'category': _category,
        'user': _user,
        'slides': _slides,
        'createdAt': _createdAt,
        'updatedAt': _updatedAt
      };

  static final amplify_core.QueryModelIdentifier<ReadModelIdentifier>
      MODEL_IDENTIFIER =
      amplify_core.QueryModelIdentifier<ReadModelIdentifier>();
  static final ID = amplify_core.QueryField(fieldName: "id");
  static final TITLE = amplify_core.QueryField(fieldName: "title");
  static final DESCRIPTION = amplify_core.QueryField(fieldName: "description");
  static final THUMBNAILURL =
      amplify_core.QueryField(fieldName: "thumbnailUrl");
  static final AUTHORNAME = amplify_core.QueryField(fieldName: "authorName");
  static final STATUS = amplify_core.QueryField(fieldName: "status");
  static final CATEGORY = amplify_core.QueryField(fieldName: "category");
  static final USER = amplify_core.QueryField(
      fieldName: "user",
      fieldType: amplify_core.ModelFieldType(
          amplify_core.ModelFieldTypeEnum.model,
          ofModelName: 'User'));
  static final SLIDES = amplify_core.QueryField(
      fieldName: "slides",
      fieldType: amplify_core.ModelFieldType(
          amplify_core.ModelFieldTypeEnum.model,
          ofModelName: 'Slide'));
  static var schema = amplify_core.Model.defineSchema(
      define: (amplify_core.ModelSchemaDefinition modelSchemaDefinition) {
    modelSchemaDefinition.name = "Read";
    modelSchemaDefinition.pluralName = "Reads";

    modelSchemaDefinition.authRules = [
      amplify_core.AuthRule(
          authStrategy: amplify_core.AuthStrategy.PRIVATE,
          operations: const [amplify_core.ModelOperation.READ]),
      amplify_core.AuthRule(
          authStrategy: amplify_core.AuthStrategy.OWNER,
          ownerField: "owner",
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
      amplify_core.ModelIndex(fields: const ["status"], name: "byStatus"),
      amplify_core.ModelIndex(fields: const ["category"], name: "byCategory"),
      amplify_core.ModelIndex(fields: const ["userId"], name: "byUser")
    ];

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.id());

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Read.TITLE,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Read.DESCRIPTION,
        isRequired: false,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Read.THUMBNAILURL,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Read.AUTHORNAME,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Read.STATUS,
        isRequired: false,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.enumeration)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Read.CATEGORY,
        isRequired: false,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.enumeration)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.belongsTo(
        key: Read.USER,
        isRequired: false,
        targetNames: ['userId'],
        ofModelName: 'User'));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.hasMany(
        key: Read.SLIDES,
        isRequired: false,
        ofModelName: 'Slide',
        associatedKey: Slide.READ));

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

class _ReadModelType extends amplify_core.ModelType<Read> {
  const _ReadModelType();

  @override
  Read fromJson(Map<String, dynamic> jsonData) {
    return Read.fromJson(jsonData);
  }

  @override
  String modelName() {
    return 'Read';
  }
}

/**
 * This is an auto generated class representing the model identifier
 * of [Read] in your schema.
 */
class ReadModelIdentifier implements amplify_core.ModelIdentifier<Read> {
  final String id;

  /** Create an instance of ReadModelIdentifier using [id] the primary key. */
  const ReadModelIdentifier({required this.id});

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
  String toString() => 'ReadModelIdentifier(id: $id)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is ReadModelIdentifier && id == other.id;
  }

  @override
  int get hashCode => id.hashCode;
}
