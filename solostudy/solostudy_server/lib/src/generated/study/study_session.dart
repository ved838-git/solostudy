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

abstract class StudySession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StudySession._({
    this.id,
    required this.sessionKey,
    required this.fileName,
    required this.totalChunks,
    required this.createdAt,
  });

  factory StudySession({
    int? id,
    required String sessionKey,
    required String fileName,
    required int totalChunks,
    required DateTime createdAt,
  }) = _StudySessionImpl;

  factory StudySession.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudySession(
      id: jsonSerialization['id'] as int?,
      sessionKey: jsonSerialization['sessionKey'] as String,
      fileName: jsonSerialization['fileName'] as String,
      totalChunks: jsonSerialization['totalChunks'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = StudySessionTable();

  static const db = StudySessionRepository._();

  @override
  int? id;

  String sessionKey;

  String fileName;

  int totalChunks;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StudySession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StudySession copyWith({
    int? id,
    String? sessionKey,
    String? fileName,
    int? totalChunks,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudySession',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'fileName': fileName,
      'totalChunks': totalChunks,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudySession',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'fileName': fileName,
      'totalChunks': totalChunks,
      'createdAt': createdAt.toJson(),
    };
  }

  static StudySessionInclude include() {
    return StudySessionInclude._();
  }

  static StudySessionIncludeList includeList({
    _is.WhereExpressionBuilder<StudySessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudySessionTable>? orderBy,
    _is.OrderByListBuilder<StudySessionTable>? orderByList,
    StudySessionInclude? include,
  }) {
    return StudySessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudySession.t),
      orderByList: orderByList?.call(StudySession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudySessionImpl extends StudySession {
  _StudySessionImpl({
    int? id,
    required String sessionKey,
    required String fileName,
    required int totalChunks,
    required DateTime createdAt,
  }) : super._(
         id: id,
         sessionKey: sessionKey,
         fileName: fileName,
         totalChunks: totalChunks,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StudySession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StudySession copyWith({
    Object? id = _Undefined,
    String? sessionKey,
    String? fileName,
    int? totalChunks,
    DateTime? createdAt,
  }) {
    return StudySession(
      id: id is int? ? id : this.id,
      sessionKey: sessionKey ?? this.sessionKey,
      fileName: fileName ?? this.fileName,
      totalChunks: totalChunks ?? this.totalChunks,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StudySessionUpdateTable extends _is.UpdateTable<StudySessionTable> {
  StudySessionUpdateTable(super.table);

  _is.ColumnValue<String, String> sessionKey(String value) => _is.ColumnValue(
    table.sessionKey,
    value,
  );

  _is.ColumnValue<String, String> fileName(String value) => _is.ColumnValue(
    table.fileName,
    value,
  );

  _is.ColumnValue<int, int> totalChunks(int value) => _is.ColumnValue(
    table.totalChunks,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class StudySessionTable extends _is.Table<int?> {
  StudySessionTable({super.tableRelation})
    : super(tableName: 'study_sessions') {
    updateTable = StudySessionUpdateTable(this);
    sessionKey = _is.ColumnString(
      'sessionKey',
      this,
    );
    fileName = _is.ColumnString(
      'fileName',
      this,
    );
    totalChunks = _is.ColumnInt(
      'totalChunks',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final StudySessionUpdateTable updateTable;

  late final _is.ColumnString sessionKey;

  late final _is.ColumnString fileName;

  late final _is.ColumnInt totalChunks;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    sessionKey,
    fileName,
    totalChunks,
    createdAt,
  ];
}

class StudySessionInclude extends _is.IncludeObject {
  StudySessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => StudySession.t;
}

class StudySessionIncludeList extends _is.IncludeList {
  StudySessionIncludeList._({
    _is.WhereExpressionBuilder<StudySessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudySession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StudySession.t;
}

class StudySessionRepository {
  const StudySessionRepository._();

  /// Returns a list of [StudySession]s matching the given query parameters.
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
  Future<List<StudySession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudySessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudySessionTable>? orderBy,
    _is.OrderByListBuilder<StudySessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudySession>(
      where: where?.call(StudySession.t),
      orderBy: orderBy?.call(StudySession.t),
      orderByList: orderByList?.call(StudySession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StudySession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StudySession.t`.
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
  _ida.Stream<List<StudySession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudySessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudySessionTable>? orderBy,
    _is.OrderByListBuilder<StudySessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StudySession>(
      where: where?.call(StudySession.t),
      orderBy: orderBy?.call(StudySession.t),
      orderByList: orderByList?.call(StudySession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StudySession] matching the given query parameters.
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
  Future<StudySession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudySessionTable>? where,
    int? offset,
    _is.OrderByBuilder<StudySessionTable>? orderBy,
    _is.OrderByListBuilder<StudySessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudySession>(
      where: where?.call(StudySession.t),
      orderBy: orderBy?.call(StudySession.t),
      orderByList: orderByList?.call(StudySession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudySession] by its [id] or null if no such row exists.
  Future<StudySession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudySession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudySession]s in the list and returns the inserted rows.
  ///
  /// The returned [StudySession]s will have their `id` fields set.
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
  Future<List<StudySession>> insert(
    _is.DatabaseSession session,
    List<StudySession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StudySession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StudySession] and returns the inserted row.
  ///
  /// The returned [StudySession] will have its `id` field set.
  Future<StudySession> insertRow(
    _is.DatabaseSession session,
    StudySession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudySession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StudySession]s in the list and returns the resulting rows.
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
  /// The returned [StudySession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudySession>> upsert(
    _is.DatabaseSession session,
    List<StudySession> rows, {
    required _is.ColumnSelections<StudySessionTable> conflictColumns,
    _is.ColumnSelections<StudySessionTable>? updateColumns,
    _is.WhereExpressionBuilder<StudySessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StudySession>(
      rows,
      conflictColumns: conflictColumns(StudySession.t),
      updateColumns: updateColumns?.call(StudySession.t),
      updateWhere: updateWhere?.call(StudySession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StudySession] and returns the resulting row.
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
  /// The returned [StudySession] will have its `id` field set.
  Future<StudySession?> upsertRow(
    _is.DatabaseSession session,
    StudySession row, {
    required _is.ColumnSelections<StudySessionTable> conflictColumns,
    _is.ColumnSelections<StudySessionTable>? updateColumns,
    _is.WhereExpressionBuilder<StudySessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StudySession>(
      row,
      conflictColumns: conflictColumns(StudySession.t),
      updateColumns: updateColumns?.call(StudySession.t),
      updateWhere: updateWhere?.call(StudySession.t),
      transaction: transaction,
    );
  }

  /// Updates all [StudySession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudySession>> update(
    _is.DatabaseSession session,
    List<StudySession> rows, {
    _is.ColumnSelections<StudySessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StudySession>(
      rows,
      columns: columns?.call(StudySession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StudySession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudySession> updateRow(
    _is.DatabaseSession session,
    StudySession row, {
    _is.ColumnSelections<StudySessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudySession>(
      row,
      columns: columns?.call(StudySession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudySession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudySession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StudySessionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StudySession>(
      id,
      columnValues: columnValues(StudySession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudySession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudySession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StudySessionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StudySessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudySessionTable>? orderBy,
    _is.OrderByListBuilder<StudySessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StudySession>(
      columnValues: columnValues(StudySession.t.updateTable),
      where: where(StudySession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudySession.t),
      orderByList: orderByList?.call(StudySession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StudySession]s in the list and returns the deleted rows.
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
  Future<List<StudySession>> delete(
    _is.DatabaseSession session,
    List<StudySession> rows, {
    _is.OrderByBuilder<StudySessionTable>? orderBy,
    _is.OrderByListBuilder<StudySessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StudySession>(
      rows,
      orderBy: orderBy?.call(StudySession.t),
      orderByList: orderByList?.call(StudySession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StudySession].
  Future<StudySession> deleteRow(
    _is.DatabaseSession session,
    StudySession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudySession>(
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
  Future<List<StudySession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudySessionTable> where,
    _is.OrderByBuilder<StudySessionTable>? orderBy,
    _is.OrderByListBuilder<StudySessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StudySession>(
      where: where(StudySession.t),
      orderBy: orderBy?.call(StudySession.t),
      orderByList: orderByList?.call(StudySession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudySessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StudySession>(
      where: where?.call(StudySession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudySession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudySessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudySession>(
      where: where(StudySession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
