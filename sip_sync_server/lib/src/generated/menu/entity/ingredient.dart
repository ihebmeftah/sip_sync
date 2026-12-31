/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;

import 'package:serverpod/serverpod.dart' as _is;
import 'package:sip_sync_server/src/generated/protocol.dart' as _iaib1p48;

import '../../buildings/entity/building.dart' as _iaohraio;
import '../../menu/dtos/units_type.dart' as _imlqt1yb;
import '../../menu/entity/article_composition.dart' as _ifzlh5t7;

/// An inventory ingredient scoped to one building.
abstract class Ingredient
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Ingredient._({
    this.id,
    required this.buildingId,
    this.building,
    required this.name,
    required this.unit,
    required this.initialStock,
    required this.currentStock,
    required this.thresholdStock,
    DateTime? createdAt,
    this.compositions,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Ingredient({
    _is.UuidValue? id,
    required _is.UuidValue buildingId,
    _iaohraio.Building? building,
    required String name,
    required _imlqt1yb.UnitsType unit,
    required double initialStock,
    required double currentStock,
    required double thresholdStock,
    DateTime? createdAt,
    List<_ifzlh5t7.ArticleComposition>? compositions,
  }) = _IngredientImpl;

  factory Ingredient.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ingredient(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      buildingId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['buildingId'],
      ),
      building: jsonSerialization['building'] == null
          ? null
          : _iaib1p48.Protocol().deserialize<_iaohraio.Building>(
              jsonSerialization['building'],
            ),
      name: jsonSerialization['name'] as String,
      unit: _imlqt1yb.UnitsType.fromJson((jsonSerialization['unit'] as String)),
      initialStock: (jsonSerialization['initialStock'] as num).toDouble(),
      currentStock: (jsonSerialization['currentStock'] as num).toDouble(),
      thresholdStock: (jsonSerialization['thresholdStock'] as num).toDouble(),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      compositions: jsonSerialization['compositions'] == null
          ? null
          : _iaib1p48.Protocol()
                .deserialize<List<_ifzlh5t7.ArticleComposition>>(
                  jsonSerialization['compositions'],
                ),
    );
  }

  static final t = IngredientTable();

  static const db = IngredientRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue buildingId;

  _iaohraio.Building? building;

  String name;

  _imlqt1yb.UnitsType unit;

  /// Reference "full" level for the stock bar (set on create; raised if restock exceeds it).
  double initialStock;

  double currentStock;

  double thresholdStock;

  DateTime createdAt;

  List<_ifzlh5t7.ArticleComposition>? compositions;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Ingredient]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Ingredient copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? buildingId,
    _iaohraio.Building? building = const _UndefinedIngredient$building(),
    String? name,
    _imlqt1yb.UnitsType? unit,
    double? initialStock,
    double? currentStock,
    double? thresholdStock,
    DateTime? createdAt,
    List<_ifzlh5t7.ArticleComposition>? compositions =
        const _is.$UndefinedList<_ifzlh5t7.ArticleComposition>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ingredient',
      if (id != null) 'id': id?.toJson(),
      'buildingId': buildingId.toJson(),
      if (building != null) 'building': building?.toJson(),
      'name': name,
      'unit': unit.toJson(),
      'initialStock': initialStock,
      'currentStock': currentStock,
      'thresholdStock': thresholdStock,
      'createdAt': createdAt.toJson(),
      if (compositions != null)
        'compositions': compositions?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static IngredientInclude include({
    _iaohraio.BuildingInclude? building,
    _ifzlh5t7.ArticleCompositionIncludeList? compositions,
  }) {
    return IngredientInclude._(
      building: building,
      compositions: compositions,
    );
  }

  static IngredientIncludeList includeList({
    _is.WhereExpressionBuilder<IngredientTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IngredientTable>? orderBy,
    _is.OrderByListBuilder<IngredientTable>? orderByList,
    IngredientInclude? include,
  }) {
    return IngredientIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ingredient.t),
      orderByList: orderByList?.call(Ingredient.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedIngredient$building extends _is.UndefinedSentinel
    implements _iaohraio.Building {
  const _UndefinedIngredient$building();
}

class _IngredientImpl extends Ingredient {
  _IngredientImpl({
    _is.UuidValue? id,
    required _is.UuidValue buildingId,
    _iaohraio.Building? building,
    required String name,
    required _imlqt1yb.UnitsType unit,
    required double initialStock,
    required double currentStock,
    required double thresholdStock,
    DateTime? createdAt,
    List<_ifzlh5t7.ArticleComposition>? compositions,
  }) : super._(
         id: id,
         buildingId: buildingId,
         building: building,
         name: name,
         unit: unit,
         initialStock: initialStock,
         currentStock: currentStock,
         thresholdStock: thresholdStock,
         createdAt: createdAt,
         compositions: compositions,
       );

  /// Returns a shallow copy of this [Ingredient]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Ingredient copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? buildingId,
    _iaohraio.Building? building = const _UndefinedIngredient$building(),
    String? name,
    _imlqt1yb.UnitsType? unit,
    double? initialStock,
    double? currentStock,
    double? thresholdStock,
    DateTime? createdAt,
    List<_ifzlh5t7.ArticleComposition>? compositions =
        const _is.$UndefinedList<_ifzlh5t7.ArticleComposition>(),
  }) {
    return Ingredient(
      id: id is _is.UndefinedSentinel ? this.id : id,
      buildingId: buildingId ?? this.buildingId,
      building: building is _is.UndefinedSentinel
          ? this.building?.copyWith()
          : building,
      name: name ?? this.name,
      unit: unit ?? this.unit,
      initialStock: initialStock ?? this.initialStock,
      currentStock: currentStock ?? this.currentStock,
      thresholdStock: thresholdStock ?? this.thresholdStock,
      createdAt: createdAt ?? this.createdAt,
      compositions: compositions is _is.UndefinedSentinel
          ? this.compositions?.map((e0) => e0.copyWith()).toList()
          : compositions,
    );
  }
}

class IngredientUpdateTable extends _is.UpdateTable<IngredientTable> {
  IngredientUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> buildingId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.buildingId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<_imlqt1yb.UnitsType, _imlqt1yb.UnitsType> unit(
    _imlqt1yb.UnitsType value,
  ) => _is.ColumnValue(
    table.unit,
    value,
  );

  _is.ColumnValue<double, double> initialStock(double value) => _is.ColumnValue(
    table.initialStock,
    value,
  );

  _is.ColumnValue<double, double> currentStock(double value) => _is.ColumnValue(
    table.currentStock,
    value,
  );

  _is.ColumnValue<double, double> thresholdStock(double value) =>
      _is.ColumnValue(
        table.thresholdStock,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class IngredientTable extends _is.Table<_is.UuidValue?> {
  IngredientTable({super.tableRelation}) : super(tableName: 'ingredient') {
    updateTable = IngredientUpdateTable(this);
    buildingId = _is.ColumnUuid(
      'buildingId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    unit = _is.ColumnEnum(
      'unit',
      this,
      _is.EnumSerialization.byName,
    );
    initialStock = _is.ColumnDouble(
      'initialStock',
      this,
    );
    currentStock = _is.ColumnDouble(
      'currentStock',
      this,
    );
    thresholdStock = _is.ColumnDouble(
      'thresholdStock',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final IngredientUpdateTable updateTable;

  late final _is.ColumnUuid buildingId;

  _iaohraio.BuildingTable? _building;

  late final _is.ColumnString name;

  late final _is.ColumnEnum<_imlqt1yb.UnitsType> unit;

  /// Reference "full" level for the stock bar (set on create; raised if restock exceeds it).
  late final _is.ColumnDouble initialStock;

  late final _is.ColumnDouble currentStock;

  late final _is.ColumnDouble thresholdStock;

  late final _is.ColumnDateTime createdAt;

  _ifzlh5t7.ArticleCompositionTable? ___compositions;

  _is.ManyRelation<_ifzlh5t7.ArticleCompositionTable>? _compositions;

  _iaohraio.BuildingTable get building {
    if (_building != null) return _building!;
    _building = _is.createRelationTable(
      relationFieldName: 'building',
      field: Ingredient.t.buildingId,
      foreignField: _iaohraio.Building.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iaohraio.BuildingTable(tableRelation: foreignTableRelation),
    );
    return _building!;
  }

  _ifzlh5t7.ArticleCompositionTable get __compositions {
    if (___compositions != null) return ___compositions!;
    ___compositions = _is.createRelationTable(
      relationFieldName: '__compositions',
      field: Ingredient.t.id,
      foreignField: _ifzlh5t7.ArticleComposition.t.ingredientId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) => _ifzlh5t7.ArticleCompositionTable(
        tableRelation: foreignTableRelation,
      ),
    );
    return ___compositions!;
  }

  _is.ManyRelation<_ifzlh5t7.ArticleCompositionTable> get compositions {
    if (_compositions != null) return _compositions!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'compositions',
      field: Ingredient.t.id,
      foreignField: _ifzlh5t7.ArticleComposition.t.ingredientId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) => _ifzlh5t7.ArticleCompositionTable(
        tableRelation: foreignTableRelation,
      ),
    );
    _compositions = _is.ManyRelation<_ifzlh5t7.ArticleCompositionTable>(
      tableWithRelations: relationTable,
      table: _ifzlh5t7.ArticleCompositionTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _compositions!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    buildingId,
    name,
    unit,
    initialStock,
    currentStock,
    thresholdStock,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'building') {
      return building;
    }
    if (relationField == 'compositions') {
      return __compositions;
    }
    return null;
  }
}

class IngredientInclude extends _is.IncludeObject {
  IngredientInclude._({
    _iaohraio.BuildingInclude? building,
    _ifzlh5t7.ArticleCompositionIncludeList? compositions,
  }) {
    _building = building;
    _compositions = compositions;
  }

  _iaohraio.BuildingInclude? _building;

  _ifzlh5t7.ArticleCompositionIncludeList? _compositions;

  @override
  Map<String, _is.Include?> get includes => {
    'building': _building,
    'compositions': _compositions,
  };

  @override
  _is.Table<_is.UuidValue?> get table => Ingredient.t;
}

class IngredientIncludeList extends _is.IncludeList {
  IngredientIncludeList._({
    _is.WhereExpressionBuilder<IngredientTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Ingredient.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Ingredient.t;
}

class IngredientRepository {
  const IngredientRepository._();

  final attach = const IngredientAttachRepository._();

  final attachRow = const IngredientAttachRowRepository._();

  /// Returns a list of [Ingredient]s matching the given query parameters.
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
  Future<List<Ingredient>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IngredientTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IngredientTable>? orderBy,
    _is.OrderByListBuilder<IngredientTable>? orderByList,
    _is.Transaction? transaction,
    IngredientInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Ingredient>(
      where: where?.call(Ingredient.t),
      orderBy: orderBy?.call(Ingredient.t),
      orderByList: orderByList?.call(Ingredient.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Ingredient]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Ingredient.t`.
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
  _ida.Stream<List<Ingredient>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IngredientTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IngredientTable>? orderBy,
    _is.OrderByListBuilder<IngredientTable>? orderByList,
    IngredientInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Ingredient>(
      where: where?.call(Ingredient.t),
      orderBy: orderBy?.call(Ingredient.t),
      orderByList: orderByList?.call(Ingredient.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Ingredient] matching the given query parameters.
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
  Future<Ingredient?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IngredientTable>? where,
    int? offset,
    _is.OrderByBuilder<IngredientTable>? orderBy,
    _is.OrderByListBuilder<IngredientTable>? orderByList,
    _is.Transaction? transaction,
    IngredientInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Ingredient>(
      where: where?.call(Ingredient.t),
      orderBy: orderBy?.call(Ingredient.t),
      orderByList: orderByList?.call(Ingredient.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Ingredient] by its [id] or null if no such row exists.
  Future<Ingredient?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    IngredientInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Ingredient>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Ingredient]s in the list and returns the inserted rows.
  ///
  /// The returned [Ingredient]s will have their `id` fields set.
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
  Future<List<Ingredient>> insert(
    _is.DatabaseSession session,
    List<Ingredient> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Ingredient>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Ingredient] and returns the inserted row.
  ///
  /// The returned [Ingredient] will have its `id` field set.
  Future<Ingredient> insertRow(
    _is.DatabaseSession session,
    Ingredient row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Ingredient>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Ingredient]s in the list and returns the resulting rows.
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
  /// The returned [Ingredient]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ingredient>> upsert(
    _is.DatabaseSession session,
    List<Ingredient> rows, {
    required _is.ColumnSelections<IngredientTable> conflictColumns,
    _is.ColumnSelections<IngredientTable>? updateColumns,
    _is.WhereExpressionBuilder<IngredientTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Ingredient>(
      rows,
      conflictColumns: conflictColumns(Ingredient.t),
      updateColumns: updateColumns?.call(Ingredient.t),
      updateWhere: updateWhere?.call(Ingredient.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Ingredient] and returns the resulting row.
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
  /// The returned [Ingredient] will have its `id` field set.
  Future<Ingredient?> upsertRow(
    _is.DatabaseSession session,
    Ingredient row, {
    required _is.ColumnSelections<IngredientTable> conflictColumns,
    _is.ColumnSelections<IngredientTable>? updateColumns,
    _is.WhereExpressionBuilder<IngredientTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Ingredient>(
      row,
      conflictColumns: conflictColumns(Ingredient.t),
      updateColumns: updateColumns?.call(Ingredient.t),
      updateWhere: updateWhere?.call(Ingredient.t),
      transaction: transaction,
    );
  }

  /// Updates all [Ingredient]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ingredient>> update(
    _is.DatabaseSession session,
    List<Ingredient> rows, {
    _is.ColumnSelections<IngredientTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Ingredient>(
      rows,
      columns: columns?.call(Ingredient.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Ingredient]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Ingredient> updateRow(
    _is.DatabaseSession session,
    Ingredient row, {
    _is.ColumnSelections<IngredientTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Ingredient>(
      row,
      columns: columns?.call(Ingredient.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Ingredient] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Ingredient?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<IngredientUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Ingredient>(
      id,
      columnValues: columnValues(Ingredient.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Ingredient]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ingredient>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<IngredientUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<IngredientTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IngredientTable>? orderBy,
    _is.OrderByListBuilder<IngredientTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Ingredient>(
      columnValues: columnValues(Ingredient.t.updateTable),
      where: where(Ingredient.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ingredient.t),
      orderByList: orderByList?.call(Ingredient.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Ingredient]s in the list and returns the deleted rows.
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
  Future<List<Ingredient>> delete(
    _is.DatabaseSession session,
    List<Ingredient> rows, {
    _is.OrderByBuilder<IngredientTable>? orderBy,
    _is.OrderByListBuilder<IngredientTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Ingredient>(
      rows,
      orderBy: orderBy?.call(Ingredient.t),
      orderByList: orderByList?.call(Ingredient.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Ingredient].
  Future<Ingredient> deleteRow(
    _is.DatabaseSession session,
    Ingredient row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Ingredient>(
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
  Future<List<Ingredient>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IngredientTable> where,
    _is.OrderByBuilder<IngredientTable>? orderBy,
    _is.OrderByListBuilder<IngredientTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Ingredient>(
      where: where(Ingredient.t),
      orderBy: orderBy?.call(Ingredient.t),
      orderByList: orderByList?.call(Ingredient.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IngredientTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Ingredient>(
      where: where?.call(Ingredient.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Ingredient] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IngredientTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Ingredient>(
      where: where(Ingredient.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class IngredientAttachRepository {
  const IngredientAttachRepository._();

  /// Creates a relation between this [Ingredient] and the given [ArticleComposition]s
  /// by setting each [ArticleComposition]'s foreign key `ingredientId` to refer to this [Ingredient].
  Future<void> compositions(
    _is.DatabaseSession session,
    Ingredient ingredient,
    List<_ifzlh5t7.ArticleComposition> articleComposition, {
    _is.Transaction? transaction,
  }) async {
    if (articleComposition.any((e) => e.id == null)) {
      throw ArgumentError.notNull('articleComposition.id');
    }
    if (ingredient.id == null) {
      throw ArgumentError.notNull('ingredient.id');
    }

    var $articleComposition = articleComposition
        .map((e) => e.copyWith(ingredientId: ingredient.id))
        .toList();
    await session.db.update<_ifzlh5t7.ArticleComposition>(
      $articleComposition,
      columns: [_ifzlh5t7.ArticleComposition.t.ingredientId],
      transaction: transaction,
    );
  }
}

class IngredientAttachRowRepository {
  const IngredientAttachRowRepository._();

  /// Creates a relation between the given [Ingredient] and [Building]
  /// by setting the [Ingredient]'s foreign key `buildingId` to refer to the [Building].
  Future<void> building(
    _is.DatabaseSession session,
    Ingredient ingredient,
    _iaohraio.Building building, {
    _is.Transaction? transaction,
  }) async {
    if (ingredient.id == null) {
      throw ArgumentError.notNull('ingredient.id');
    }
    if (building.id == null) {
      throw ArgumentError.notNull('building.id');
    }

    var $ingredient = ingredient.copyWith(buildingId: building.id);
    await session.db.updateRow<Ingredient>(
      $ingredient,
      columns: [Ingredient.t.buildingId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Ingredient] and the given [ArticleComposition]
  /// by setting the [ArticleComposition]'s foreign key `ingredientId` to refer to this [Ingredient].
  Future<void> compositions(
    _is.DatabaseSession session,
    Ingredient ingredient,
    _ifzlh5t7.ArticleComposition articleComposition, {
    _is.Transaction? transaction,
  }) async {
    if (articleComposition.id == null) {
      throw ArgumentError.notNull('articleComposition.id');
    }
    if (ingredient.id == null) {
      throw ArgumentError.notNull('ingredient.id');
    }

    var $articleComposition = articleComposition.copyWith(
      ingredientId: ingredient.id,
    );
    await session.db.updateRow<_ifzlh5t7.ArticleComposition>(
      $articleComposition,
      columns: [_ifzlh5t7.ArticleComposition.t.ingredientId],
      transaction: transaction,
    );
  }
}
