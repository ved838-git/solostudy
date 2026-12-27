/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class StudyChunkCache
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StudyChunkCache._({
    this.id,
    required this.sessionKey,
    required this.chunkIndex,
    required this.language,
    required this.payloadJson,
    this.audioFilename,
    required this.createdAt,
  });

  factory StudyChunkCache({
    int? id,
    required String sessionKey,
    required int chunkIndex,
    required String language,
    required String payloadJson,
    String? audioFilename,
    required DateTime createdAt,
  }) = _StudyChunkCacheImpl;

  factory StudyChunkCache.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudyChunkCache(
      id: jsonSerialization['id'] as int?,
      sessionKey: jsonSerialization['sessionKey'] as String,
      chunkIndex: jsonSerialization['chunkIndex'] as int,
      language: jsonSerialization['language'] as String,
      payloadJson: jsonSerialization['payloadJson'] as String,
      audioFilename: jsonSerialization['audioFilename'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = StudyChunkCacheTable();

  static const db = StudyChunkCacheRepository._();

  @override
  int? id;

  String sessionKey;

  int chunkIndex;

  String language;

  String payloadJson;

  String? audioFilename;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StudyChunkCache]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StudyChunkCache copyWith({
    int? id,
    String? sessionKey,
    int? chunkIndex,
    String? language,
    String? payloadJson,
    String? audioFilename,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudyChunkCache',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'chunkIndex': chunkIndex,
      'language': language,
      'payloadJson': payloadJson,
      if (audioFilename != null) 'audioFilename': audioFilename,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudyChunkCache',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'chunkIndex': chunkIndex,
      'language': language,
      'payloadJson': payloadJson,
      if (audioFilename != null) 'audioFilename': audioFilename,
      'createdAt': createdAt.toJson(),
    };
  }

  static StudyChunkCacheInclude include() {
    return StudyChunkCacheInclude._();
  }

  static StudyChunkCacheIncludeList includeList({
    _is.WhereExpressionBuilder<StudyChunkCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyChunkCacheTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkCacheTable>? orderByList,
    StudyChunkCacheInclude? include,
  }) {
    return StudyChunkCacheIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudyChunkCache.t),
      orderByList: orderByList?.call(StudyChunkCache.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudyChunkCacheImpl extends StudyChunkCache {
  _StudyChunkCacheImpl({
    int? id,
    required String sessionKey,
    required int chunkIndex,
    required String language,
    required String payloadJson,
    String? audioFilename,
    required DateTime createdAt,
  }) : super._(
         id: id,
         sessionKey: sessionKey,
         chunkIndex: chunkIndex,
         language: language,
         payloadJson: payloadJson,
         audioFilename: audioFilename,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StudyChunkCache]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StudyChunkCache copyWith({
    Object? id = _Undefined,
    String? sessionKey,
    int? chunkIndex,
    String? language,
    String? payloadJson,
    Object? audioFilename = _Undefined,
    DateTime? createdAt,
  }) {
    return StudyChunkCache(
      id: id is int? ? id : this.id,
      sessionKey: sessionKey ?? this.sessionKey,
      chunkIndex: chunkIndex ?? this.chunkIndex,
      language: language ?? this.language,
      payloadJson: payloadJson ?? this.payloadJson,
      audioFilename: audioFilename is String?
          ? audioFilename
          : this.audioFilename,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StudyChunkCacheUpdateTable extends _is.UpdateTable<StudyChunkCacheTable> {
  StudyChunkCacheUpdateTable(super.table);

  _is.ColumnValue<String, String> sessionKey(String value) => _is.ColumnValue(
    table.sessionKey,
    value,
  );

  _is.ColumnValue<int, int> chunkIndex(int value) => _is.ColumnValue(
    table.chunkIndex,
    value,
  );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<String, String> payloadJson(String value) => _is.ColumnValue(
    table.payloadJson,
    value,
  );

  _is.ColumnValue<String, String> audioFilename(String? value) =>
      _is.ColumnValue(
        table.audioFilename,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class StudyChunkCacheTable extends _is.Table<int?> {
  StudyChunkCacheTable({super.tableRelation})
    : super(tableName: 'study_chunk_caches') {
    updateTable = StudyChunkCacheUpdateTable(this);
    sessionKey = _is.ColumnString(
      'sessionKey',
      this,
    );
    chunkIndex = _is.ColumnInt(
      'chunkIndex',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    payloadJson = _is.ColumnString(
      'payloadJson',
      this,
    );
    audioFilename = _is.ColumnString(
      'audioFilename',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final StudyChunkCacheUpdateTable updateTable;

  late final _is.ColumnString sessionKey;

  late final _is.ColumnInt chunkIndex;

  late final _is.ColumnString language;

  late final _is.ColumnString payloadJson;

  late final _is.ColumnString audioFilename;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    sessionKey,
    chunkIndex,
    language,
    payloadJson,
    audioFilename,
    createdAt,
  ];
}

class StudyChunkCacheInclude extends _is.IncludeObject {
  StudyChunkCacheInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => StudyChunkCache.t;
}

class StudyChunkCacheIncludeList extends _is.IncludeList {
  StudyChunkCacheIncludeList._({
    _is.WhereExpressionBuilder<StudyChunkCacheTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudyChunkCache.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StudyChunkCache.t;
}

class StudyChunkCacheRepository {
  const StudyChunkCacheRepository._();

  /// Returns a list of [StudyChunkCache]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<StudyChunkCache>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyChunkCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyChunkCacheTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkCacheTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudyChunkCache>(
      where: where?.call(StudyChunkCache.t),
      orderBy: orderBy?.call(StudyChunkCache.t),
      orderByList: orderByList?.call(StudyChunkCache.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StudyChunkCache]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `StudyChunkCache.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<StudyChunkCache>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyChunkCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyChunkCacheTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkCacheTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StudyChunkCache>(
      where: where?.call(StudyChunkCache.t),
      orderBy: orderBy?.call(StudyChunkCache.t),
      orderByList: orderByList?.call(StudyChunkCache.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StudyChunkCache] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<StudyChunkCache?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyChunkCacheTable>? where,
    int? offset,
    _is.OrderByBuilder<StudyChunkCacheTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkCacheTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudyChunkCache>(
      where: where?.call(StudyChunkCache.t),
      orderBy: orderBy?.call(StudyChunkCache.t),
      orderByList: orderByList?.call(StudyChunkCache.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudyChunkCache] by its [id] or null if no such row exists.
  Future<StudyChunkCache?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudyChunkCache>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudyChunkCache]s in the list and returns the inserted rows.
  ///
  /// The returned [StudyChunkCache]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyChunkCache>> insert(
    _is.DatabaseSession session,
    List<StudyChunkCache> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StudyChunkCache>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StudyChunkCache] and returns the inserted row.
  ///
  /// The returned [StudyChunkCache] will have its `id` field set.
  Future<StudyChunkCache> insertRow(
    _is.DatabaseSession session,
    StudyChunkCache row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudyChunkCache>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StudyChunkCache]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [StudyChunkCache]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyChunkCache>> upsert(
    _is.DatabaseSession session,
    List<StudyChunkCache> rows, {
    required _is.ColumnSelections<StudyChunkCacheTable> conflictColumns,
    _is.ColumnSelections<StudyChunkCacheTable>? updateColumns,
    _is.WhereExpressionBuilder<StudyChunkCacheTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StudyChunkCache>(
      rows,
      conflictColumns: conflictColumns(StudyChunkCache.t),
      updateColumns: updateColumns?.call(StudyChunkCache.t),
      updateWhere: updateWhere?.call(StudyChunkCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StudyChunkCache] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [StudyChunkCache] will have its `id` field set.
  Future<StudyChunkCache?> upsertRow(
    _is.DatabaseSession session,
    StudyChunkCache row, {
    required _is.ColumnSelections<StudyChunkCacheTable> conflictColumns,
    _is.ColumnSelections<StudyChunkCacheTable>? updateColumns,
    _is.WhereExpressionBuilder<StudyChunkCacheTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StudyChunkCache>(
      row,
      conflictColumns: conflictColumns(StudyChunkCache.t),
      updateColumns: updateColumns?.call(StudyChunkCache.t),
      updateWhere: updateWhere?.call(StudyChunkCache.t),
      transaction: transaction,
    );
  }

  /// Updates all [StudyChunkCache]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyChunkCache>> update(
    _is.DatabaseSession session,
    List<StudyChunkCache> rows, {
    _is.ColumnSelections<StudyChunkCacheTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StudyChunkCache>(
      rows,
      columns: columns?.call(StudyChunkCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StudyChunkCache]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudyChunkCache> updateRow(
    _is.DatabaseSession session,
    StudyChunkCache row, {
    _is.ColumnSelections<StudyChunkCacheTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudyChunkCache>(
      row,
      columns: columns?.call(StudyChunkCache.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudyChunkCache] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudyChunkCache?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StudyChunkCacheUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StudyChunkCache>(
      id,
      columnValues: columnValues(StudyChunkCache.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudyChunkCache]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyChunkCache>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StudyChunkCacheUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<StudyChunkCacheTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyChunkCacheTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StudyChunkCache>(
      columnValues: columnValues(StudyChunkCache.t.updateTable),
      where: where(StudyChunkCache.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudyChunkCache.t),
      orderByList: orderByList?.call(StudyChunkCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StudyChunkCache]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyChunkCache>> delete(
    _is.DatabaseSession session,
    List<StudyChunkCache> rows, {
    _is.OrderByBuilder<StudyChunkCacheTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StudyChunkCache>(
      rows,
      orderBy: orderBy?.call(StudyChunkCache.t),
      orderByList: orderByList?.call(StudyChunkCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StudyChunkCache].
  Future<StudyChunkCache> deleteRow(
    _is.DatabaseSession session,
    StudyChunkCache row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudyChunkCache>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyChunkCache>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudyChunkCacheTable> where,
    _is.OrderByBuilder<StudyChunkCacheTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StudyChunkCache>(
      where: where(StudyChunkCache.t),
      orderBy: orderBy?.call(StudyChunkCache.t),
      orderByList: orderByList?.call(StudyChunkCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyChunkCacheTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StudyChunkCache>(
      where: where?.call(StudyChunkCache.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudyChunkCache] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudyChunkCacheTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudyChunkCache>(
      where: where(StudyChunkCache.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
