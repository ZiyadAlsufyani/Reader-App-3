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

/** This is an auto generated class representing the User type in your schema. */
class User extends amplify_core.Model {
  static const classType = const _UserModelType();
  final String id;
  final String? _email;
  final String? _givenName;
  final int? _dailyStreak;
  final int? _longestStreak;
  final int? _totalReadingTime;
  final amplify_core.TemporalDateTime? _lastActive;
  final List<Read>? _reads;
  final List<UserBookProgress>? _progress;
  final List<Achievement>? _achievements;
  final List<Badge>? _badges;
  final List<BookCategory>? _followedCategories;
  final amplify_core.TemporalDateTime? _createdAt;
  final amplify_core.TemporalDateTime? _updatedAt;

  @override
  getInstanceType() => classType;

  @Deprecated(
      '[getId] is being deprecated in favor of custom primary key feature. Use getter [modelIdentifier] to get model identifier.')
  @override
  String getId() => id;

  UserModelIdentifier get modelIdentifier {
    return UserModelIdentifier(id: id);
  }

  String get email {
    try {
      return _email!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  String get givenName {
    try {
      return _givenName!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  int get dailyStreak {
    try {
      return _dailyStreak!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  int? get longestStreak {
    return _longestStreak;
  }

  int? get totalReadingTime {
    return _totalReadingTime;
  }

  amplify_core.TemporalDateTime get lastActive {
    try {
      return _lastActive!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
          amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastExceptionMessage,
          recoverySuggestion: amplify_core.AmplifyExceptionMessages
              .codeGenRequiredFieldForceCastRecoverySuggestion,
          underlyingException: e.toString());
    }
  }

  List<Read>? get reads {
    return _reads;
  }

  List<UserBookProgress>? get progress {
    return _progress;
  }

  List<Achievement>? get achievements {
    return _achievements;
  }

  List<Badge>? get badges {
    return _badges;
  }

  List<BookCategory>? get followedCategories {
    return _followedCategories;
  }

  amplify_core.TemporalDateTime? get createdAt {
    return _createdAt;
  }

  amplify_core.TemporalDateTime? get updatedAt {
    return _updatedAt;
  }

  const User._internal(
      {required this.id,
      required email,
      required givenName,
      required dailyStreak,
      longestStreak,
      totalReadingTime,
      required lastActive,
      reads,
      progress,
      achievements,
      badges,
      followedCategories,
      createdAt,
      updatedAt})
      : _email = email,
        _givenName = givenName,
        _dailyStreak = dailyStreak,
        _longestStreak = longestStreak,
        _totalReadingTime = totalReadingTime,
        _lastActive = lastActive,
        _reads = reads,
        _progress = progress,
        _achievements = achievements,
        _badges = badges,
        _followedCategories = followedCategories,
        _createdAt = createdAt,
        _updatedAt = updatedAt;

  factory User(
      {String? id,
      required String email,
      required String givenName,
      required int dailyStreak,
      int? longestStreak,
      int? totalReadingTime,
      required amplify_core.TemporalDateTime lastActive,
      List<Read>? reads,
      List<UserBookProgress>? progress,
      List<Achievement>? achievements,
      List<Badge>? badges,
      List<BookCategory>? followedCategories}) {
    return User._internal(
        id: id == null ? amplify_core.UUID.getUUID() : id,
        email: email,
        givenName: givenName,
        dailyStreak: dailyStreak,
        longestStreak: longestStreak,
        totalReadingTime: totalReadingTime,
        lastActive: lastActive,
        reads: reads != null ? List<Read>.unmodifiable(reads) : reads,
        progress: progress != null
            ? List<UserBookProgress>.unmodifiable(progress)
            : progress,
        achievements: achievements != null
            ? List<Achievement>.unmodifiable(achievements)
            : achievements,
        badges: badges != null ? List<Badge>.unmodifiable(badges) : badges,
        followedCategories: followedCategories != null
            ? List<BookCategory>.unmodifiable(followedCategories)
            : followedCategories);
  }

  bool equals(Object other) {
    return this == other;
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is User &&
        id == other.id &&
        _email == other._email &&
        _givenName == other._givenName &&
        _dailyStreak == other._dailyStreak &&
        _longestStreak == other._longestStreak &&
        _totalReadingTime == other._totalReadingTime &&
        _lastActive == other._lastActive &&
        DeepCollectionEquality().equals(_reads, other._reads) &&
        DeepCollectionEquality().equals(_progress, other._progress) &&
        DeepCollectionEquality().equals(_achievements, other._achievements) &&
        DeepCollectionEquality().equals(_badges, other._badges) &&
        DeepCollectionEquality()
            .equals(_followedCategories, other._followedCategories);
  }

  @override
  int get hashCode => toString().hashCode;

  @override
  String toString() {
    var buffer = new StringBuffer();

    buffer.write("User {");
    buffer.write("id=" + "$id" + ", ");
    buffer.write("email=" + "$_email" + ", ");
    buffer.write("givenName=" + "$_givenName" + ", ");
    buffer.write("dailyStreak=" +
        (_dailyStreak != null ? _dailyStreak!.toString() : "null") +
        ", ");
    buffer.write("longestStreak=" +
        (_longestStreak != null ? _longestStreak!.toString() : "null") +
        ", ");
    buffer.write("totalReadingTime=" +
        (_totalReadingTime != null ? _totalReadingTime!.toString() : "null") +
        ", ");
    buffer.write("lastActive=" +
        (_lastActive != null ? _lastActive!.format() : "null") +
        ", ");
    buffer.write("followedCategories=" +
        (_followedCategories != null
            ? _followedCategories!
                .map((e) => amplify_core.enumToString(e))
                .toString()
            : "null") +
        ", ");
    buffer.write("createdAt=" +
        (_createdAt != null ? _createdAt!.format() : "null") +
        ", ");
    buffer.write(
        "updatedAt=" + (_updatedAt != null ? _updatedAt!.format() : "null"));
    buffer.write("}");

    return buffer.toString();
  }

  User copyWith(
      {String? email,
      String? givenName,
      int? dailyStreak,
      int? longestStreak,
      int? totalReadingTime,
      amplify_core.TemporalDateTime? lastActive,
      List<Read>? reads,
      List<UserBookProgress>? progress,
      List<Achievement>? achievements,
      List<Badge>? badges,
      List<BookCategory>? followedCategories}) {
    return User._internal(
        id: id,
        email: email ?? this.email,
        givenName: givenName ?? this.givenName,
        dailyStreak: dailyStreak ?? this.dailyStreak,
        longestStreak: longestStreak ?? this.longestStreak,
        totalReadingTime: totalReadingTime ?? this.totalReadingTime,
        lastActive: lastActive ?? this.lastActive,
        reads: reads ?? this.reads,
        progress: progress ?? this.progress,
        achievements: achievements ?? this.achievements,
        badges: badges ?? this.badges,
        followedCategories: followedCategories ?? this.followedCategories);
  }

  User copyWithModelFieldValues(
      {ModelFieldValue<String>? email,
      ModelFieldValue<String>? givenName,
      ModelFieldValue<int>? dailyStreak,
      ModelFieldValue<int?>? longestStreak,
      ModelFieldValue<int?>? totalReadingTime,
      ModelFieldValue<amplify_core.TemporalDateTime>? lastActive,
      ModelFieldValue<List<Read>?>? reads,
      ModelFieldValue<List<UserBookProgress>?>? progress,
      ModelFieldValue<List<Achievement>?>? achievements,
      ModelFieldValue<List<Badge>?>? badges,
      ModelFieldValue<List<BookCategory>?>? followedCategories}) {
    return User._internal(
        id: id,
        email: email == null ? this.email : email.value,
        givenName: givenName == null ? this.givenName : givenName.value,
        dailyStreak: dailyStreak == null ? this.dailyStreak : dailyStreak.value,
        longestStreak:
            longestStreak == null ? this.longestStreak : longestStreak.value,
        totalReadingTime: totalReadingTime == null
            ? this.totalReadingTime
            : totalReadingTime.value,
        lastActive: lastActive == null ? this.lastActive : lastActive.value,
        reads: reads == null ? this.reads : reads.value,
        progress: progress == null ? this.progress : progress.value,
        achievements:
            achievements == null ? this.achievements : achievements.value,
        badges: badges == null ? this.badges : badges.value,
        followedCategories: followedCategories == null
            ? this.followedCategories
            : followedCategories.value);
  }

  User.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        _email = json['email'],
        _givenName = json['givenName'],
        _dailyStreak = (json['dailyStreak'] as num?)?.toInt(),
        _longestStreak = (json['longestStreak'] as num?)?.toInt(),
        _totalReadingTime = (json['totalReadingTime'] as num?)?.toInt(),
        _lastActive = json['lastActive'] != null
            ? amplify_core.TemporalDateTime.fromString(json['lastActive'])
            : null,
        _reads = json['reads'] is Map
            ? (json['reads']['items'] is List
                ? (json['reads']['items'] as List)
                    .where((e) => e != null)
                    .map((e) => Read.fromJson(new Map<String, dynamic>.from(e)))
                    .toList()
                : null)
            : (json['reads'] is List
                ? (json['reads'] as List)
                    .where((e) => e?['serializedData'] != null)
                    .map((e) => Read.fromJson(
                        new Map<String, dynamic>.from(e?['serializedData'])))
                    .toList()
                : null),
        _progress = json['progress'] is Map
            ? (json['progress']['items'] is List
                ? (json['progress']['items'] as List)
                    .where((e) => e != null)
                    .map((e) => UserBookProgress.fromJson(
                        new Map<String, dynamic>.from(e)))
                    .toList()
                : null)
            : (json['progress'] is List
                ? (json['progress'] as List)
                    .where((e) => e?['serializedData'] != null)
                    .map((e) => UserBookProgress.fromJson(
                        new Map<String, dynamic>.from(e?['serializedData'])))
                    .toList()
                : null),
        _achievements = json['achievements'] is Map
            ? (json['achievements']['items'] is List
                ? (json['achievements']['items'] as List)
                    .where((e) => e != null)
                    .map((e) =>
                        Achievement.fromJson(new Map<String, dynamic>.from(e)))
                    .toList()
                : null)
            : (json['achievements'] is List
                ? (json['achievements'] as List)
                    .where((e) => e?['serializedData'] != null)
                    .map((e) => Achievement.fromJson(
                        new Map<String, dynamic>.from(e?['serializedData'])))
                    .toList()
                : null),
        _badges = json['badges'] is Map
            ? (json['badges']['items'] is List
                ? (json['badges']['items'] as List)
                    .where((e) => e != null)
                    .map(
                        (e) => Badge.fromJson(new Map<String, dynamic>.from(e)))
                    .toList()
                : null)
            : (json['badges'] is List
                ? (json['badges'] as List)
                    .where((e) => e?['serializedData'] != null)
                    .map((e) => Badge.fromJson(
                        new Map<String, dynamic>.from(e?['serializedData'])))
                    .toList()
                : null),
        _followedCategories = json['followedCategories'] is List
            ? (json['followedCategories'] as List)
                .map((e) => amplify_core.enumFromString<BookCategory>(
                    e, BookCategory.values)!)
                .toList()
            : null,
        _createdAt = json['createdAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['createdAt'])
            : null,
        _updatedAt = json['updatedAt'] != null
            ? amplify_core.TemporalDateTime.fromString(json['updatedAt'])
            : null;

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': _email,
        'givenName': _givenName,
        'dailyStreak': _dailyStreak,
        'longestStreak': _longestStreak,
        'totalReadingTime': _totalReadingTime,
        'lastActive': _lastActive?.format(),
        'reads': _reads?.map((Read? e) => e?.toJson()).toList(),
        'progress':
            _progress?.map((UserBookProgress? e) => e?.toJson()).toList(),
        'achievements':
            _achievements?.map((Achievement? e) => e?.toJson()).toList(),
        'badges': _badges?.map((Badge? e) => e?.toJson()).toList(),
        'followedCategories': _followedCategories
            ?.map((e) => amplify_core.enumToString(e))
            .toList(),
        'createdAt': _createdAt?.format(),
        'updatedAt': _updatedAt?.format()
      };

  Map<String, Object?> toMap() => {
        'id': id,
        'email': _email,
        'givenName': _givenName,
        'dailyStreak': _dailyStreak,
        'longestStreak': _longestStreak,
        'totalReadingTime': _totalReadingTime,
        'lastActive': _lastActive,
        'reads': _reads,
        'progress': _progress,
        'achievements': _achievements,
        'badges': _badges,
        'followedCategories': _followedCategories,
        'createdAt': _createdAt,
        'updatedAt': _updatedAt
      };

  static final amplify_core.QueryModelIdentifier<UserModelIdentifier>
      MODEL_IDENTIFIER =
      amplify_core.QueryModelIdentifier<UserModelIdentifier>();
  static final ID = amplify_core.QueryField(fieldName: "id");
  static final EMAIL = amplify_core.QueryField(fieldName: "email");
  static final GIVENNAME = amplify_core.QueryField(fieldName: "givenName");
  static final DAILYSTREAK = amplify_core.QueryField(fieldName: "dailyStreak");
  static final LONGESTSTREAK =
      amplify_core.QueryField(fieldName: "longestStreak");
  static final TOTALREADINGTIME =
      amplify_core.QueryField(fieldName: "totalReadingTime");
  static final LASTACTIVE = amplify_core.QueryField(fieldName: "lastActive");
  static final READS = amplify_core.QueryField(
      fieldName: "reads",
      fieldType: amplify_core.ModelFieldType(
          amplify_core.ModelFieldTypeEnum.model,
          ofModelName: 'Read'));
  static final PROGRESS = amplify_core.QueryField(
      fieldName: "progress",
      fieldType: amplify_core.ModelFieldType(
          amplify_core.ModelFieldTypeEnum.model,
          ofModelName: 'UserBookProgress'));
  static final ACHIEVEMENTS = amplify_core.QueryField(
      fieldName: "achievements",
      fieldType: amplify_core.ModelFieldType(
          amplify_core.ModelFieldTypeEnum.model,
          ofModelName: 'Achievement'));
  static final BADGES = amplify_core.QueryField(
      fieldName: "badges",
      fieldType: amplify_core.ModelFieldType(
          amplify_core.ModelFieldTypeEnum.model,
          ofModelName: 'Badge'));
  static final FOLLOWEDCATEGORIES =
      amplify_core.QueryField(fieldName: "followedCategories");
  static var schema = amplify_core.Model.defineSchema(
      define: (amplify_core.ModelSchemaDefinition modelSchemaDefinition) {
    modelSchemaDefinition.name = "User";
    modelSchemaDefinition.pluralName = "Users";

    modelSchemaDefinition.authRules = [
      amplify_core.AuthRule(
          authStrategy: amplify_core.AuthStrategy.OWNER,
          ownerField: "id",
          identityClaim: "cognito:username",
          provider: amplify_core.AuthRuleProvider.USERPOOLS,
          operations: const [
            amplify_core.ModelOperation.CREATE,
            amplify_core.ModelOperation.READ,
            amplify_core.ModelOperation.UPDATE,
            amplify_core.ModelOperation.DELETE
          ])
    ];

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.id());

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: User.EMAIL,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: User.GIVENNAME,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: User.DAILYSTREAK,
        isRequired: true,
        ofType:
            amplify_core.ModelFieldType(amplify_core.ModelFieldTypeEnum.int)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: User.LONGESTSTREAK,
        isRequired: false,
        ofType:
            amplify_core.ModelFieldType(amplify_core.ModelFieldTypeEnum.int)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: User.TOTALREADINGTIME,
        isRequired: false,
        ofType:
            amplify_core.ModelFieldType(amplify_core.ModelFieldTypeEnum.int)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: User.LASTACTIVE,
        isRequired: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.dateTime)));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.hasMany(
        key: User.READS,
        isRequired: false,
        ofModelName: 'Read',
        associatedKey: Read.USER));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.hasMany(
        key: User.PROGRESS,
        isRequired: false,
        ofModelName: 'UserBookProgress',
        associatedKey: UserBookProgress.USER));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.hasMany(
        key: User.ACHIEVEMENTS,
        isRequired: false,
        ofModelName: 'Achievement',
        associatedKey: Achievement.USER));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.hasMany(
        key: User.BADGES,
        isRequired: false,
        ofModelName: 'Badge',
        associatedKey: Badge.USER));

    modelSchemaDefinition.addField(amplify_core.ModelFieldDefinition.field(
        key: User.FOLLOWEDCATEGORIES,
        isRequired: false,
        isArray: true,
        ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.collection,
            ofModelName: amplify_core.ModelFieldTypeEnum.enumeration.name)));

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

class _UserModelType extends amplify_core.ModelType<User> {
  const _UserModelType();

  @override
  User fromJson(Map<String, dynamic> jsonData) {
    return User.fromJson(jsonData);
  }

  @override
  String modelName() {
    return 'User';
  }
}

/**
 * This is an auto generated class representing the model identifier
 * of [User] in your schema.
 */
class UserModelIdentifier implements amplify_core.ModelIdentifier<User> {
  final String id;

  /** Create an instance of UserModelIdentifier using [id] the primary key. */
  const UserModelIdentifier({required this.id});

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
  String toString() => 'UserModelIdentifier(id: $id)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is UserModelIdentifier && id == other.id;
  }

  @override
  int get hashCode => id.hashCode;
}
