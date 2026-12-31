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

import '../../orders/dtos/order_actor_view.dart' as _i1wfgxvh;
import '../../orders/dtos/order_cancellation_reason.dart' as _i9x1n0bn;
import '../../orders/dtos/order_item_status.dart' as _iw3cmuga;

abstract class OrderItemView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  OrderItemView._({
    required this.id,
    required this.orderId,
    required this.articleId,
    required this.articleName,
    required this.unitPrice,
    required this.status,
    this.addedBy,
    this.preparedBy,
    this.servedBy,
    this.paidTo,
    this.cancelledBy,
    required this.createdAt,
    required this.updatedAt,
    this.preparedAt,
    this.servedAt,
    this.paidAt,
    this.cancelledAt,
    this.cancellationReason,
  });

  factory OrderItemView({
    required _is.UuidValue id,
    required _is.UuidValue orderId,
    required _is.UuidValue articleId,
    required String articleName,
    required double unitPrice,
    required _iw3cmuga.OrderItemStatus status,
    _i1wfgxvh.OrderActorView? addedBy,
    _i1wfgxvh.OrderActorView? preparedBy,
    _i1wfgxvh.OrderActorView? servedBy,
    _i1wfgxvh.OrderActorView? paidTo,
    _i1wfgxvh.OrderActorView? cancelledBy,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? preparedAt,
    DateTime? servedAt,
    DateTime? paidAt,
    DateTime? cancelledAt,
    _i9x1n0bn.OrderCancellationReason? cancellationReason,
  }) = _OrderItemViewImpl;

  factory OrderItemView.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrderItemView(
      id: _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      orderId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['orderId'],
      ),
      articleId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['articleId'],
      ),
      articleName: jsonSerialization['articleName'] as String,
      unitPrice: (jsonSerialization['unitPrice'] as num).toDouble(),
      status: _iw3cmuga.OrderItemStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      addedBy: jsonSerialization['addedBy'] == null
          ? null
          : _iaib1p48.Protocol().deserialize<_i1wfgxvh.OrderActorView>(
              jsonSerialization['addedBy'],
            ),
      preparedBy: jsonSerialization['preparedBy'] == null
          ? null
          : _iaib1p48.Protocol().deserialize<_i1wfgxvh.OrderActorView>(
              jsonSerialization['preparedBy'],
            ),
      servedBy: jsonSerialization['servedBy'] == null
          ? null
          : _iaib1p48.Protocol().deserialize<_i1wfgxvh.OrderActorView>(
              jsonSerialization['servedBy'],
            ),
      paidTo: jsonSerialization['paidTo'] == null
          ? null
          : _iaib1p48.Protocol().deserialize<_i1wfgxvh.OrderActorView>(
              jsonSerialization['paidTo'],
            ),
      cancelledBy: jsonSerialization['cancelledBy'] == null
          ? null
          : _iaib1p48.Protocol().deserialize<_i1wfgxvh.OrderActorView>(
              jsonSerialization['cancelledBy'],
            ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      preparedAt: jsonSerialization['preparedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['preparedAt']),
      servedAt: jsonSerialization['servedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['servedAt']),
      paidAt: jsonSerialization['paidAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['paidAt']),
      cancelledAt: jsonSerialization['cancelledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
      cancellationReason: jsonSerialization['cancellationReason'] == null
          ? null
          : _i9x1n0bn.OrderCancellationReason.fromJson(
              (jsonSerialization['cancellationReason'] as String),
            ),
    );
  }

  _is.UuidValue id;

  _is.UuidValue orderId;

  _is.UuidValue articleId;

  String articleName;

  double unitPrice;

  _iw3cmuga.OrderItemStatus status;

  /// Who created the line.
  _i1wfgxvh.OrderActorView? addedBy;

  /// Kitchen staff who picked the line or marked it ready.
  _i1wfgxvh.OrderActorView? preparedBy;

  _i1wfgxvh.OrderActorView? servedBy;

  _i1wfgxvh.OrderActorView? paidTo;

  _i1wfgxvh.OrderActorView? cancelledBy;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? preparedAt;

  DateTime? servedAt;

  DateTime? paidAt;

  DateTime? cancelledAt;

  _i9x1n0bn.OrderCancellationReason? cancellationReason;

  /// Returns a shallow copy of this [OrderItemView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OrderItemView copyWith({
    _is.UuidValue? id,
    _is.UuidValue? orderId,
    _is.UuidValue? articleId,
    String? articleName,
    double? unitPrice,
    _iw3cmuga.OrderItemStatus? status,
    _i1wfgxvh.OrderActorView? addedBy = const _UndefinedOrderItemView$addedBy(),
    _i1wfgxvh.OrderActorView? preparedBy =
        const _UndefinedOrderItemView$addedBy(),
    _i1wfgxvh.OrderActorView? servedBy =
        const _UndefinedOrderItemView$addedBy(),
    _i1wfgxvh.OrderActorView? paidTo = const _UndefinedOrderItemView$addedBy(),
    _i1wfgxvh.OrderActorView? cancelledBy =
        const _UndefinedOrderItemView$addedBy(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? preparedAt = const _is.$UndefinedDateTime(),
    DateTime? servedAt = const _is.$UndefinedDateTime(),
    DateTime? paidAt = const _is.$UndefinedDateTime(),
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
    _i9x1n0bn.OrderCancellationReason? cancellationReason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrderItemView',
      'id': id.toJson(),
      'orderId': orderId.toJson(),
      'articleId': articleId.toJson(),
      'articleName': articleName,
      'unitPrice': unitPrice,
      'status': status.toJson(),
      if (addedBy != null) 'addedBy': addedBy?.toJson(),
      if (preparedBy != null) 'preparedBy': preparedBy?.toJson(),
      if (servedBy != null) 'servedBy': servedBy?.toJson(),
      if (paidTo != null) 'paidTo': paidTo?.toJson(),
      if (cancelledBy != null) 'cancelledBy': cancelledBy?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (preparedAt != null) 'preparedAt': preparedAt?.toJson(),
      if (servedAt != null) 'servedAt': servedAt?.toJson(),
      if (paidAt != null) 'paidAt': paidAt?.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      if (cancellationReason != null)
        'cancellationReason': cancellationReason?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrderItemView',
      'id': id.toJson(),
      'orderId': orderId.toJson(),
      'articleId': articleId.toJson(),
      'articleName': articleName,
      'unitPrice': unitPrice,
      'status': status.toJson(),
      if (addedBy != null) 'addedBy': addedBy?.toJsonForProtocol(),
      if (preparedBy != null) 'preparedBy': preparedBy?.toJsonForProtocol(),
      if (servedBy != null) 'servedBy': servedBy?.toJsonForProtocol(),
      if (paidTo != null) 'paidTo': paidTo?.toJsonForProtocol(),
      if (cancelledBy != null) 'cancelledBy': cancelledBy?.toJsonForProtocol(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (preparedAt != null) 'preparedAt': preparedAt?.toJson(),
      if (servedAt != null) 'servedAt': servedAt?.toJson(),
      if (paidAt != null) 'paidAt': paidAt?.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      if (cancellationReason != null)
        'cancellationReason': cancellationReason?.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedOrderItemView$addedBy extends _is.UndefinedSentinel
    implements _i1wfgxvh.OrderActorView {
  const _UndefinedOrderItemView$addedBy();
}

class _OrderItemViewImpl extends OrderItemView {
  _OrderItemViewImpl({
    required _is.UuidValue id,
    required _is.UuidValue orderId,
    required _is.UuidValue articleId,
    required String articleName,
    required double unitPrice,
    required _iw3cmuga.OrderItemStatus status,
    _i1wfgxvh.OrderActorView? addedBy,
    _i1wfgxvh.OrderActorView? preparedBy,
    _i1wfgxvh.OrderActorView? servedBy,
    _i1wfgxvh.OrderActorView? paidTo,
    _i1wfgxvh.OrderActorView? cancelledBy,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? preparedAt,
    DateTime? servedAt,
    DateTime? paidAt,
    DateTime? cancelledAt,
    _i9x1n0bn.OrderCancellationReason? cancellationReason,
  }) : super._(
         id: id,
         orderId: orderId,
         articleId: articleId,
         articleName: articleName,
         unitPrice: unitPrice,
         status: status,
         addedBy: addedBy,
         preparedBy: preparedBy,
         servedBy: servedBy,
         paidTo: paidTo,
         cancelledBy: cancelledBy,
         createdAt: createdAt,
         updatedAt: updatedAt,
         preparedAt: preparedAt,
         servedAt: servedAt,
         paidAt: paidAt,
         cancelledAt: cancelledAt,
         cancellationReason: cancellationReason,
       );

  /// Returns a shallow copy of this [OrderItemView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OrderItemView copyWith({
    _is.UuidValue? id,
    _is.UuidValue? orderId,
    _is.UuidValue? articleId,
    String? articleName,
    double? unitPrice,
    _iw3cmuga.OrderItemStatus? status,
    _i1wfgxvh.OrderActorView? addedBy = const _UndefinedOrderItemView$addedBy(),
    _i1wfgxvh.OrderActorView? preparedBy =
        const _UndefinedOrderItemView$addedBy(),
    _i1wfgxvh.OrderActorView? servedBy =
        const _UndefinedOrderItemView$addedBy(),
    _i1wfgxvh.OrderActorView? paidTo = const _UndefinedOrderItemView$addedBy(),
    _i1wfgxvh.OrderActorView? cancelledBy =
        const _UndefinedOrderItemView$addedBy(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? preparedAt = const _is.$UndefinedDateTime(),
    DateTime? servedAt = const _is.$UndefinedDateTime(),
    DateTime? paidAt = const _is.$UndefinedDateTime(),
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
    Object? cancellationReason = _Undefined,
  }) {
    return OrderItemView(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      articleId: articleId ?? this.articleId,
      articleName: articleName ?? this.articleName,
      unitPrice: unitPrice ?? this.unitPrice,
      status: status ?? this.status,
      addedBy: addedBy is _is.UndefinedSentinel
          ? this.addedBy?.copyWith()
          : addedBy,
      preparedBy: preparedBy is _is.UndefinedSentinel
          ? this.preparedBy?.copyWith()
          : preparedBy,
      servedBy: servedBy is _is.UndefinedSentinel
          ? this.servedBy?.copyWith()
          : servedBy,
      paidTo: paidTo is _is.UndefinedSentinel
          ? this.paidTo?.copyWith()
          : paidTo,
      cancelledBy: cancelledBy is _is.UndefinedSentinel
          ? this.cancelledBy?.copyWith()
          : cancelledBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      preparedAt: preparedAt is _is.UndefinedSentinel
          ? this.preparedAt
          : preparedAt,
      servedAt: servedAt is _is.UndefinedSentinel ? this.servedAt : servedAt,
      paidAt: paidAt is _is.UndefinedSentinel ? this.paidAt : paidAt,
      cancelledAt: cancelledAt is _is.UndefinedSentinel
          ? this.cancelledAt
          : cancelledAt,
      cancellationReason:
          cancellationReason is _i9x1n0bn.OrderCancellationReason?
          ? cancellationReason
          : this.cancellationReason,
    );
  }
}
