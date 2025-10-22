import 'dart:async';
import 'package:get/get.dart';

import 'pagination_x_controller.dart';


abstract class DetailsXController<T> extends GetxController
    with StateMixin<T> {
  final bool _fetchAfterReady;
  final ErrorParser? _errorParser;

  DetailsXController({
    bool fetchAfterReady = true,
    ErrorParser? errorParser,
    T? initial,
  })  : _fetchAfterReady = fetchAfterReady,
        _errorParser = errorParser {
    if (initial != null) {
      // стартуем в success со стартовыми данными
      change(initial, status: RxStatus.success());
    } else {
      change(null, status: RxStatus.empty());
    }
  }

  Future<T?> fetchApi();

  @override
  void onReady() {
    super.onReady();
    if (_fetchAfterReady) {
      fetch();
    }
  }

  Future<void> fetch() => _fetch(fromRefresh: false);

  Future<void> _fetch({required bool fromRefresh}) async {
    try {
      if (!status.isLoading || fromRefresh) {
        change(state, status: RxStatus.loading());
      }

      final T? data = await fetchApi();

      if (data == null) {
        change(null, status: RxStatus.empty());
        return;
      }

      change(data, status: RxStatus.success());
    } catch (e, s) {
      final msg = await _safeParseError(e, s);
      change(state, status: RxStatus.error(msg));
    }
  }

  Future<String> _safeParseError(Object e, StackTrace s) async {
    final parsed = await Future.value(_errorParser?.call(e, stackTrace: s));
    return (parsed?.toString().trim().isNotEmpty ?? false)
        ? parsed!.toString()
        : e.toString();
  }

  void setData(T value, {RxStatus? asStatus}) {
    change(value, status: asStatus ?? RxStatus.success());
  }

  bool updateData(T Function(T current) updater) {
    final current = state;
    if (current == null) return false;
    final next = updater(current);
    change(next, status: status);
    return true;
  }

  void clear() {
    change(null, status: RxStatus.empty());
  }

  void invalidate() {
    change(state, status: RxStatus.empty());
  }


  Future<R> optimistic<R>({
    T? next,
    T Function(T current)? updater,
    required Future<R> Function() action,
    void Function(Object e, StackTrace s)? onError,
  }) async {
    assert(next != null || updater != null,
    'Either `next` or `updater` must be provided');
    final prev = state;

    if (prev != null) {
      final optimistic =
          next ?? updater!.call(prev);
      change(optimistic, status: status);
    }

    try {
      final result = await action();
      return result;
    } catch (e, s) {
      change(prev, status: RxStatus.error(await _safeParseError(e, s)));
      onError?.call(e, s);
      rethrow;
    }
  }
}