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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:sip_sync_server/src/generated/protocol.dart' as _iaib1p48;

import '../../cash_register/cash_register_status.dart' as _ib16ienm;
import '../../orders/dtos/order_actor_view.dart' as _i1wfgxvh;

/// One shift, with who opened and closed it and how many tickets it holds.
abstract class CashRegisterSessionView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CashRegisterSessionView._({
    required this.id,
    required this.buildingId,
    required this.status,
    required this.openedBy,
    required this.openedAt,
    this.startCash,
    this.closedBy,
    this.closedAt,
    this.endCash,
    required this.orderCount,
    required this.paidTotal,
  });

  factory CashRegisterSessionView({
    required _is.UuidValue id,
    required _is.UuidValue buildingId,
    required _ib16ienm.CashRegisterStatus status,
    required _i1wfgxvh.OrderActorView openedBy,
    required DateTime openedAt,
    double? startCash,
    _i1wfgxvh.OrderActorView? closedBy,
    DateTime? closedAt,
    double? endCash,
    required int orderCount,
    required double paidTotal,
  }) = _CashRegisterSessionViewImpl;

  factory CashRegisterSessionView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CashRegisterSessionView(
      id: _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      buildingId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['buildingId'],
      ),
      status: _ib16ienm.CashRegisterStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      openedBy: _iaib1p48.Protocol().deserialize<_i1wfgxvh.OrderActorView>(
        jsonSerialization['openedBy'],
      ),
      openedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['openedAt'],
      ),
      startCash: (jsonSerialization['startCash'] as num?)?.toDouble(),
      closedBy: jsonSerialization['closedBy'] == null
          ? null
          : _iaib1p48.Protocol().deserialize<_i1wfgxvh.OrderActorView>(
              jsonSerialization['closedBy'],
            ),
      closedAt: jsonSerialization['closedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['closedAt']),
      endCash: (jsonSerialization['endCash'] as num?)?.toDouble(),
      orderCount: jsonSerialization['orderCount'] as int,
      paidTotal: (jsonSerialization['paidTotal'] as num).toDouble(),
    );
  }

  _is.UuidValue id;

  _is.UuidValue buildingId;

  _ib16ienm.CashRegisterStatus status;

  _i1wfgxvh.OrderActorView openedBy;

  DateTime openedAt;

  /// Counted drawer at open. Null when it was left blank.
  double? startCash;

  _i1wfgxvh.OrderActorView? closedBy;

  DateTime? closedAt;

  /// Counted drawer at close. Null when it was left blank.
  double? endCash;

  /// Tickets stamped with this session. Not stored on the row.
  int orderCount;

  /// Sum of payed lines on those tickets. Not stored on the row.
  double paidTotal;

  /// Returns a shallow copy of this [CashRegisterSessionView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CashRegisterSessionView copyWith({
    _is.UuidValue? id,
    _is.UuidValue? buildingId,
    _ib16ienm.CashRegisterStatus? status,
    _i1wfgxvh.OrderActorView? openedBy,
    DateTime? openedAt,
    double? startCash,
    _i1wfgxvh.OrderActorView? closedBy =
        const _UndefinedCashRegisterSessionView$closedBy(),
    DateTime? closedAt = const _is.$UndefinedDateTime(),
    double? endCash,
    int? orderCount,
    double? paidTotal,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CashRegisterSessionView',
      'id': id.toJson(),
      'buildingId': buildingId.toJson(),
      'status': status.toJson(),
      'openedBy': openedBy.toJson(),
      'openedAt': openedAt.toJson(),
      if (startCash != null) 'startCash': startCash,
      if (closedBy != null) 'closedBy': closedBy?.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
      if (endCash != null) 'endCash': endCash,
      'orderCount': orderCount,
      'paidTotal': paidTotal,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CashRegisterSessionView',
      'id': id.toJson(),
      'buildingId': buildingId.toJson(),
      'status': status.toJson(),
      'openedBy': openedBy.toJsonForProtocol(),
      'openedAt': openedAt.toJson(),
      if (startCash != null) 'startCash': startCash,
      if (closedBy != null) 'closedBy': closedBy?.toJsonForProtocol(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
      if (endCash != null) 'endCash': endCash,
      'orderCount': orderCount,
      'paidTotal': paidTotal,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedCashRegisterSessionView$closedBy extends _is.UndefinedSentinel
    implements _i1wfgxvh.OrderActorView {
  const _UndefinedCashRegisterSessionView$closedBy();
}

class _CashRegisterSessionViewImpl extends CashRegisterSessionView {
  _CashRegisterSessionViewImpl({
    required _is.UuidValue id,
    required _is.UuidValue buildingId,
    required _ib16ienm.CashRegisterStatus status,
    required _i1wfgxvh.OrderActorView openedBy,
    required DateTime openedAt,
    double? startCash,
    _i1wfgxvh.OrderActorView? closedBy,
    DateTime? closedAt,
    double? endCash,
    required int orderCount,
    required double paidTotal,
  }) : super._(
         id: id,
         buildingId: buildingId,
         status: status,
         openedBy: openedBy,
         openedAt: openedAt,
         startCash: startCash,
         closedBy: closedBy,
         closedAt: closedAt,
         endCash: endCash,
         orderCount: orderCount,
         paidTotal: paidTotal,
       );

  /// Returns a shallow copy of this [CashRegisterSessionView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CashRegisterSessionView copyWith({
    _is.UuidValue? id,
    _is.UuidValue? buildingId,
    _ib16ienm.CashRegisterStatus? status,
    _i1wfgxvh.OrderActorView? openedBy,
    DateTime? openedAt,
    Object? startCash = _Undefined,
    _i1wfgxvh.OrderActorView? closedBy =
        const _UndefinedCashRegisterSessionView$closedBy(),
    DateTime? closedAt = const _is.$UndefinedDateTime(),
    Object? endCash = _Undefined,
    int? orderCount,
    double? paidTotal,
  }) {
    return CashRegisterSessionView(
      id: id ?? this.id,
      buildingId: buildingId ?? this.buildingId,
      status: status ?? this.status,
      openedBy: openedBy ?? this.openedBy.copyWith(),
      openedAt: openedAt ?? this.openedAt,
      startCash: startCash is double? ? startCash : this.startCash,
      closedBy: closedBy is _is.UndefinedSentinel
          ? this.closedBy?.copyWith()
          : closedBy,
      closedAt: closedAt is _is.UndefinedSentinel ? this.closedAt : closedAt,
      endCash: endCash is double? ? endCash : this.endCash,
      orderCount: orderCount ?? this.orderCount,
      paidTotal: paidTotal ?? this.paidTotal,
    );
  }
}
