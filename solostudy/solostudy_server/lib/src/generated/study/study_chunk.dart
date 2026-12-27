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

abstract class StudyChunk
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StudyChunk._({
    this.id,
    required this.sessionKey,
    required this.chunkIndex,
    required this.rawText,
    required this.wordCount,
    required this.density,
  });

  factory StudyChunk({
    int? id,
    required String sessionKey,
    required int chunkIndex,
    required String rawText,
    required int wordCount,
    required String density,
  }) = _StudyChunkImpl;

  factory StudyChunk.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudyChunk(
      id: jsonSerialization['id'] as int?,
      sessionKey: jsonSerialization['sessionKey'] as String,
      chunkIndex: jsonSerialization['chunkIndex'] as int,
      rawText: jsonSerialization['rawText'] as String,
      wordCount: jsonSerialization['wordCount'] as int,
      density: jsonSerialization['density'] as String,
    );
  }

  static final t = StudyChunkTable();

  static const db = StudyChunkRepository._();

  @override
  int? id;

  String sessionKey;

  int chunkIndex;

  String rawText;

  int wordCount;

  String density;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StudyChunk]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StudyChunk copyWith({
    int? id,
    String? sessionKey,
    int? chunkIndex,
    String? rawText,
    int? wordCount,
    String? density,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudyChunk',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'chunkIndex': chunkIndex,
      'rawText': rawText,
      'wordCount': wordCount,
      'density': density,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudyChunk',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'chunkIndex': chunkIndex,
      'rawText': rawText,
      'wordCount': wordCount,
      'density': density,
    };
  }

  static StudyChunkInclude include() {
    return StudyChunkInclude._();
  }

  static StudyChunkIncludeList includeList({
    _is.WhereExpressionBuilder<StudyChunkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyChunkTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkTable>? orderByList,
    StudyChunkInclude? include,
  }) {
    return StudyChunkIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudyChunk.t),
      orderByList: orderByList?.call(StudyChunk.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudyChunkImpl extends StudyChunk {
  _StudyChunkImpl({
    int? id,
    required String sessionKey,
    required int chunkIndex,
    required String rawText,
    required int wordCount,
    required String density,
  }) : super._(
         id: id,
         sessionKey: sessionKey,
         chunkIndex: chunkIndex,
         rawText: rawText,
         wordCount: wordCount,
         density: density,
       );

  /// Returns a shallow copy of this [StudyChunk]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StudyChunk copyWith({
    Object? id = _Undefined,
    String? sessionKey,
    int? chunkIndex,
    String? rawText,
    int? wordCount,
    String? density,
  }) {
    return StudyChunk(
      id: id is int? ? id : this.id,
      sessionKey: sessionKey ?? this.sessionKey,
      chunkIndex: chunkIndex ?? this.chunkIndex,
      rawText: rawText ?? this.rawText,
      wordCount: wordCount ?? this.wordCount,
      density: density ?? this.density,
    );
  }
}

class StudyChunkUpdateTable extends _is.UpdateTable<StudyChunkTable> {
  StudyChunkUpdateTable(super.table);

  _is.ColumnValue<String, String> sessionKey(String value) => _is.ColumnValue(
    table.sessionKey,
    value,
  );

  _is.ColumnValue<int, int> chunkIndex(int value) => _is.ColumnValue(
    table.chunkIndex,
    value,
  );

  _is.ColumnValue<String, String> rawText(String value) => _is.ColumnValue(
    table.rawText,
    value,
  );

  _is.ColumnValue<int, int> wordCount(int value) => _is.ColumnValue(
    table.wordCount,
    value,
  );

  _is.ColumnValue<String, String> density(String value) => _is.ColumnValue(
    table.density,
    value,
  );
}

class StudyChunkTable extends _is.Table<int?> {
  StudyChunkTable({super.tableRelation}) : super(tableName: 'study_chunks') {
    updateTable = StudyChunkUpdateTable(this);
    sessionKey = _is.ColumnString(
      'sessionKey',
      this,
    );
    chunkIndex = _is.ColumnInt(
      'chunkIndex',
      this,
    );
    rawText = _is.ColumnString(
      'rawText',
      this,
    );
    wordCount = _is.ColumnInt(
      'wordCount',
      this,
    );
    density = _is.ColumnString(
      'density',
      this,
    );
  }

  late final StudyChunkUpdateTable updateTable;

  late final _is.ColumnString sessionKey;

  late final _is.ColumnInt chunkIndex;

  late final _is.ColumnString rawText;

  late final _is.ColumnInt wordCount;

  late final _is.ColumnString density;

  @override
  List<_is.Column> get columns => [
    id,
    sessionKey,
    chunkIndex,
    rawText,
    wordCount,
    density,
  ];
}

class StudyChunkInclude extends _is.IncludeObject {
  StudyChunkInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => StudyChunk.t;
}

class StudyChunkIncludeList extends _is.IncludeList {
  StudyChunkIncludeList._({
    _is.WhereExpressionBuilder<StudyChunkTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudyChunk.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StudyChunk.t;
}

class StudyChunkRepository {
  const StudyChunkRepository._();

  /// Returns a list of [StudyChunk]s matching the given query parameters.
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
  Future<List<StudyChunk>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyChunkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyChunkTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudyChunk>(
      where: where?.call(StudyChunk.t),
      orderBy: orderBy?.call(StudyChunk.t),
      orderByList: orderByList?.call(StudyChunk.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StudyChunk]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StudyChunk.t`.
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
  _ida.Stream<List<StudyChunk>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyChunkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyChunkTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StudyChunk>(
      where: where?.call(StudyChunk.t),
      orderBy: orderBy?.call(StudyChunk.t),
      orderByList: orderByList?.call(StudyChunk.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StudyChunk] matching the given query parameters.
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
  Future<StudyChunk?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyChunkTable>? where,
    int? offset,
    _is.OrderByBuilder<StudyChunkTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudyChunk>(
      where: where?.call(StudyChunk.t),
      orderBy: orderBy?.call(StudyChunk.t),
      orderByList: orderByList?.call(StudyChunk.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudyChunk] by its [id] or null if no such row exists.
  Future<StudyChunk?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudyChunk>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudyChunk]s in the list and returns the inserted rows.
  ///
  /// The returned [StudyChunk]s will have their `id` fields set.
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
  Future<List<StudyChunk>> insert(
    _is.DatabaseSession session,
    List<StudyChunk> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StudyChunk>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StudyChunk] and returns the inserted row.
  ///
  /// The returned [StudyChunk] will have its `id` field set.
  Future<StudyChunk> insertRow(
    _is.DatabaseSession session,
    StudyChunk row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudyChunk>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StudyChunk]s in the list and returns the resulting rows.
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
  /// The returned [StudyChunk]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyChunk>> upsert(
    _is.DatabaseSession session,
    List<StudyChunk> rows, {
    required _is.ColumnSelections<StudyChunkTable> conflictColumns,
    _is.ColumnSelections<StudyChunkTable>? updateColumns,
    _is.WhereExpressionBuilder<StudyChunkTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StudyChunk>(
      rows,
      conflictColumns: conflictColumns(StudyChunk.t),
      updateColumns: updateColumns?.call(StudyChunk.t),
      updateWhere: updateWhere?.call(StudyChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StudyChunk] and returns the resulting row.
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
  /// The returned [StudyChunk] will have its `id` field set.
  Future<StudyChunk?> upsertRow(
    _is.DatabaseSession session,
    StudyChunk row, {
    required _is.ColumnSelections<StudyChunkTable> conflictColumns,
    _is.ColumnSelections<StudyChunkTable>? updateColumns,
    _is.WhereExpressionBuilder<StudyChunkTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StudyChunk>(
      row,
      conflictColumns: conflictColumns(StudyChunk.t),
      updateColumns: updateColumns?.call(StudyChunk.t),
      updateWhere: updateWhere?.call(StudyChunk.t),
      transaction: transaction,
    );
  }

  /// Updates all [StudyChunk]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyChunk>> update(
    _is.DatabaseSession session,
    List<StudyChunk> rows, {
    _is.ColumnSelections<StudyChunkTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StudyChunk>(
      rows,
      columns: columns?.call(StudyChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StudyChunk]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudyChunk> updateRow(
    _is.DatabaseSession session,
    StudyChunk row, {
    _is.ColumnSelections<StudyChunkTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudyChunk>(
      row,
      columns: columns?.call(StudyChunk.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudyChunk] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudyChunk?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StudyChunkUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StudyChunk>(
      id,
      columnValues: columnValues(StudyChunk.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudyChunk]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyChunk>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StudyChunkUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StudyChunkTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyChunkTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StudyChunk>(
      columnValues: columnValues(StudyChunk.t.updateTable),
      where: where(StudyChunk.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudyChunk.t),
      orderByList: orderByList?.call(StudyChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StudyChunk]s in the list and returns the deleted rows.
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
  Future<List<StudyChunk>> delete(
    _is.DatabaseSession session,
    List<StudyChunk> rows, {
    _is.OrderByBuilder<StudyChunkTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StudyChunk>(
      rows,
      orderBy: orderBy?.call(StudyChunk.t),
      orderByList: orderByList?.call(StudyChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StudyChunk].
  Future<StudyChunk> deleteRow(
    _is.DatabaseSession session,
    StudyChunk row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudyChunk>(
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
  Future<List<StudyChunk>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudyChunkTable> where,
    _is.OrderByBuilder<StudyChunkTable>? orderBy,
    _is.OrderByListBuilder<StudyChunkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StudyChunk>(
      where: where(StudyChunk.t),
      orderBy: orderBy?.call(StudyChunk.t),
      orderByList: orderByList?.call(StudyChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyChunkTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StudyChunk>(
      where: where?.call(StudyChunk.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudyChunk] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudyChunkTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudyChunk>(
      where: where(StudyChunk.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
