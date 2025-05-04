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

/** This is an auto generated class representing the Slide type in your schema. */
class Slide extends amplify_core.Model {
  static const classType = const _SlideModelType();
  final String id;
  final Read? _read;
  final int? _slideNumber;
  final String? _text;
  final String? _imageUrl;
  final amplify_core.TemporalDateTime? _createdAt;
  final amplify_core.TemporalDateTime? _updatedAt;

  @override
  getInstanceType() => classType;

  @Deprecated(
      '[getId] is being deprecated in favor of custom primary key feature. Use getter [modelIdentifier] to get model identifier.')
  @override
  String getId() => id;

  SlideModelIdentifier get modelIdentifier {
    return SlideModelIdentifier(id: id);
  }

  Read? get read {
    return _read;
  }

  int get slideNumber {
    try {
      return _slideNumber!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  String get text {
    try {
      return _text!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  String get imageUrl {
    try {
      return _imageUrl!;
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

  const Slide._internal(
      {required this.id,
      read,
      required slideNumber,
      required text,
      required imageUrl,
      createdAt,
      updatedAt})
      : _read = read,
        _slideNumber = slideNumber,
        _text = text,
        _imageUrl = imageUrl,
        _createdAt = createdAt,
        _updatedAt = updatedAt;

  factory Slide(
      {String? id,
      Read? read,
      required int slideNumber,
      required String text,
      required String imageUrl}) {
    return Slide._internal(
        id: id == null ? amplify_core.UUID.getUUID() : id,
        read: read,
        slideNumber: slideNumber,
        text: text,
        imageUrl: imageUrl);
  }

  bool equals(Object other) {
    return this == other;
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Slide &&
        id == other.id &&
        _read == other._read &&
        _slideNumber == other._slideNumber &&
        _text == other._text &&
        _imageUrl == other._imageUrl;
  }

  @override
  int get hashCode => toString().hashCode;

  @override
  String toString() {
    var buffer = new StringBuffer();

    buffer.write("Slide {");
    buffer.write("id=" + "$id" + ", ");
    buffer.write("read=" + (_read != null ? _read.toString() : "null") + ", ");
    buffer.write("slideNumber=" +
        (_slideNumber != null ? _slideNumber.toString() : "null") +
        ", ");
    buffer.write("text=" + "$_text" + ", ");
    buffer.write("imageUrl=" + "$_imageUrl" + ", ");
    buffer.write("createdAt=" +
        (_createdAt != null ? _createdAt.format() : "null") +
        ", ");
    buffer.write(
        "updatedAt=" + (_updatedAt != null ? _updatedAt.format() : "null"));
    buffer.write("}");

    return buffer.toString();
  }

  Slide copyWith(
      {Read? read, int? slideNumber, String? text, String? imageUrl}) {
    return Slide._internal(
        id: id,
        read: read ?? this.read,
        slideNumber: slideNumber ?? this.slideNumber,
        text: text ?? this.text,
        imageUrl: imageUrl ?? this.imageUrl);
  }

  Slide copyWithModelFieldValues(
      {ModelFieldValue<Read?>? read,
      ModelFieldValue<int>? slideNumber,
      ModelFieldValue<String>? text,
      ModelFieldValue<String>? imageUrl}) {
    return Slide._internal(
        id: id,
        read: read == null ? this.read : read.value,
        slideNumber: slideNumber == null ? this.slideNumber : slideNumber.value,
        text: text == null ? this.text : text.value,
        imageUrl: imageUrl == null ? this.imageUrl : imageUrl.value);
  }

  Slide.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        _read = json['read'] != null
            ? json['read']['serializedData'] != null
                ? Read.fromJson(new Map<String, dynamic>.from(
                    json['read']['serializedData']))
                : Read.fromJson(new Map<String, dynamic>.from(json['read']))
            : null,
        _slideNumber = (json['slideNumber'] as num?)?.toInt(),
        _text = json['text'],
        _imageUrl = json['imageUrl'],
        _createdAt = json['createdAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['createdAt'])
            : null,
        _updatedAt = json['updatedAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['updatedAt'])
            : null;

  Map<String, dynamic> toJson() => {
        'id': id,
        'read': _read?.toJson(),
        'slideNumber': _slideNumber,
        'text': _text,
        'imageUrl': _imageUrl,
        'createdAt': _createdAt?.format(),
        'updatedAt': _updatedAt?.format()
      };

  Map<String, Object?> toMap() => {
        'id': id,
        'read': _read,
        'slideNumber': _slideNumber,
        'text': _text,
        'imageUrl': _imageUrl,
        'createdAt': _createdAt,
        'updatedAt': _updatedAt
      };

  static final amplify_core.QueryModelIdentifier<SlideModelIdentifier>
      MODEL_IDENTIFIER =
      amplify_core.QueryModelIdentifier<SlideModelIdentifier>();
  static final ID = amplify_core.QueryField(fieldName: "id");
  static final READ = amplify_core.QueryField(
      fieldName: "read",
      fieldType: amplify_core.ModelFieldType(
          amplify_core.ModelFieldTypeEnum.model,
          ofModelName: 'Read'));
  static final SLIDENUMBER = amplify_core.QueryField(fieldName: "slideNumber");
  static final TEXT = amplify_core.QueryField(fieldName: "text");
  static final IMAGEURL = amplify_core.QueryField(fieldName: "imageUrl");
  static var schema = amplify_core.Model.defineSchema(
      define: (amplify_core.ModelSchemaDefinition modelSchemaDefinition) {
    modelSchemaDefinition.name = "Slide";
    modelSchemaDefinition.pluralName = "Slides";

    modelSchemaDefinition.authRules = [
      amplify_core.AuthRule(
          authStrategy: amplify_core.AuthStrategy.PUBLIC,
          operations: const [amplify_core.ModelOperation.READ]),
      amplify_core.AuthRule(
          authStrategy: amplify_core.AuthStrategy.OWNER,
          ownerField: "owner",
          identityClaim: "sub",
          provider: amplify_core.AuthRuleProvider.USERPOOLS,
          operations: const [
            amplify_core.ModelOperation.CREATE,
            amplify_core.ModelOperation.UPDATE,
            amplify_core.ModelOperation.DELETE
          ])
    ];

    modelSchemaDefinition.indexes = [
      amplify_core.ModelIndex(
          fields: const ["readId", "slideNumber"], name: "byRead")
    ];

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.id());

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.belongsTo(
        key: Slide.READ,
        isRequired: false,
        targetNames: ['readId'],
        ofModelName: 'Read'));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Slide.SLIDENUMBER,
        isRequired: true,
        ofType:
            amplify_core.ModelFieldType(amplify_core.ModelFieldTypeEnum.int)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Slide.TEXT,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: Slide.IMAGEURL,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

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

class _SlideModelType extends amplify_core.ModelType<Slide> {
  const _SlideModelType();

  @override
  Slide fromJson(Map<String, dynamic> jsonData) {
    return Slide.fromJson(jsonData);
  }

  @override
  String modelName() {
    return 'Slide';
  }
}

/**
 * This is an auto generated class representing the model identifier
 * of [Slide] in your schema.
 */
class SlideModelIdentifier implements amplify_core.ModelIdentifier<Slide> {
  final String id;

  /** Create an instance of SlideModelIdentifier using [id] the primary key. */
  const SlideModelIdentifier({required this.id});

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
  String toString() => 'SlideModelIdentifier(id: $id)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is SlideModelIdentifier && id == other.id;
  }

  @override
  int get hashCode => id.hashCode;
}
