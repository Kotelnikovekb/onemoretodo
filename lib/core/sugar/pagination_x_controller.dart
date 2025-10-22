import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'IPaginationState.dart';
import 'pagination_model.dart';
import 'pagination_state.dart';

typedef ErrorParser =
    FutureOr<String?> Function(Object e, {StackTrace? stackTrace});

typedef DefaultPaginationController<T> =
    PaginationXController<T, PaginationState<T>, PaginationModel<T>>;

typedef PaginationControllerWithState<T, S extends IPaginationState<T, S>> =
    PaginationXController<T, S, PaginationModel<T>>;

typedef PaginationControllerWithModel<T, M extends PaginationModel<T>> =
    PaginationXController<T, PaginationState<T>, M>;

typedef PaginationController<
  T,
  S extends IPaginationState<T, S>,
  M extends PaginationModel<T>
> = PaginationXController<T, S, M>;

abstract class PaginationXController<
  T,
  S extends IPaginationState<T, S>,
  M extends PaginationModel<T>
>
    extends GetxController
    with StateMixin<S> {
  final int _firstPage;
  final bool _fetchAfterReady;
  final ErrorParser? _errorParser;

  final S Function({
    required int page,
    required int limit,
    List<T>? items,
    bool? canLoadMore,
    int? total,
    Map<String, dynamic>? queryParams,
  })?
  stateFactory;

  PaginationXController({
    int page = 1,
    int limit = 20,
    bool fetchAfterReady = true,
    ErrorParser? errorParser,
    this.stateFactory,
  }) : _firstPage = page,
       _fetchAfterReady = fetchAfterReady,
       _errorParser = errorParser {
    change(
      (stateFactory ?? createInitialState).call(page: page, limit: limit),
      status: RxStatus.success(),
    );
  }

  Future<M> fetchApi({
    required int page,
    required int limit,
    Map<String, dynamic>? queryParams,
  });

  void insertItem(T item, {bool atStart = true}) {
    final current = state;
    if (current == null) return;

    final newItems = List<T>.from(current.items);
    atStart ? newItems.insert(0, item) : newItems.add(item);

    final newState =
        current.copyWith(
              items: newItems,
              total: (current.total ?? newItems.length) + 1,
            )
            as S;

    change(newState, status: status);
  }

  bool removeItemWhere(bool Function(T item) test) {
    final current = state;
    if (current == null) return false;

    final newItems = current.items.where((e) => !test(e)).toList();

    if (newItems.length == current.items.length) return false;

    final newState =
        current.copyWith(
              items: newItems,
              total: (current.total ?? newItems.length) - 1,
            )
            as S;

    change(newState, status: status);
    return true;
  }

  void clear() {
    final current = state;
    if (current == null) return;

    final newState =
        current.copyWith(
              items: [],
              total: 0,
              page: _firstPage,
              canLoadMore: false,
            )
            as S;

    change(newState, status: RxStatus.empty());
  }

  bool updateItemWhere(bool Function(T item) test, T newValue) {
    final current = state;
    if (current == null) return false;

    final index = current.items.indexWhere(test);
    if (index == -1) return false;

    final newItems = List<T>.from(current.items);
    newItems[index] = newValue;

    final newState = current.copyWith(items: newItems) as S;
    change(newState, status: status);
    return true;
  }

  bool updateItemBy<K>(K key, K Function(T item) keyOf, T newValue) {
    final current = state;
    if (current == null) return false;

    final index = current.items.indexWhere((e) => keyOf(e) == key);
    if (index == -1) return false;

    final newItems = List<T>.from(current.items);
    newItems[index] = newValue;

    final newState = current.copyWith(items: newItems) as S;
    change(newState, status: status);
    return true;
  }


  bool patchItemWhere(bool Function(T item) test, T Function(T old) patch) {
    final current = state;
    if (current == null) return false;

    final index = current.items.indexWhere(test);
    if (index == -1) return false;

    final newItems = List<T>.from(current.items);
    newItems[index] = patch(newItems[index]);

    final newState = current.copyWith(items: newItems) as S;
    change(newState, status: status);
    return true;
  }


  bool upsertItemBy<K>(T item, K Function(T it) keyOf, {bool atStart = true}) {
    final current = state;
    if (current == null) {
      insertItem(item, atStart: atStart);
      return false;
    }

    final key = keyOf(item);
    final index = current.items.indexWhere((e) => keyOf(e) == key);
    if (index == -1) {
      insertItem(item, atStart: atStart);
      return false;
    }

    final newItems = List<T>.from(current.items);
    newItems[index] = item;

    final newState = current.copyWith(items: newItems) as S;
    change(newState, status: status);
    return true;
  }

  @protected
  S createInitialState({
    required int page,
    required int limit,
    List<T>? items,
    bool? canLoadMore,
    int? total,
    Map<String, dynamic>? queryParams,
  }) {
    return PaginationState<T>(
          page: page,
          limit: limit,
          items: items ?? const [],
          canLoadMore: canLoadMore ?? false,
          total: total,
          queryParams: queryParams,
        )
        as S;
  }

  @protected
  bool computeCanLoadMore({
    required List<T> mergedItems,
    required M response,
    required S currentState,
  }) {
    final total = response.total ?? currentState.total;
    return total != null
        ? total > mergedItems.length
        : response.items.isNotEmpty;
  }

  @protected
  int computeNextPage({
    required bool fromStart,
    required S currentState,
    required M response,
  }) {
    if (fromStart) return _firstPage + 1;
    return (currentState.page + 1);
  }

  @protected
  S buildNextState({
    required S current,
    required List<T> mergedItems,
    required M response,
    required bool fromStart,
    Map<String, dynamic>? queryParams,
    required bool canLoadMore,
  }) {
    return current.copyWith(
      items: mergedItems,
      total: response.total ?? current.total,
      canLoadMore: canLoadMore,
      page: computeNextPage(
        fromStart: fromStart,
        currentState: current,
        response: response,
      ),
      queryParams: queryParams ?? current.queryParams,
    );
  }

  @override
  void onReady() {
    super.onReady();
    if (_fetchAfterReady) {
      fetchFirst();
    }
  }

  Future<String> _safeParseError(Object e, StackTrace s) async {
    final parsed = await Future.value(_errorParser?.call(e, stackTrace: s));
    return (parsed?.toString().trim().isNotEmpty ?? false)
        ? parsed!.toString()
        : e.toString();
  }

  Future _fetch({
    int? page,
    bool fromStart = false,
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      if (!status.isLoading) {
        change(state, status: RxStatus.loadingMore());
      }

      final S current = state!;
      final res = await fetchApi(
        page: fromStart ? _firstPage : (page ?? current.page),
        limit: current.limit,
        queryParams: queryParams ?? current.queryParams,
      );

      final merged = fromStart
          ? List<T>.of(res.items)
          : (List<T>.from(current.items)..addAll(res.items));

      final next = buildNextState(
        current: current,
        mergedItems: merged,
        response: res,
        fromStart: fromStart,
        queryParams: queryParams,
        canLoadMore: computeCanLoadMore(
          mergedItems: merged,
          response: res,
          currentState: current,
        ),
      );

      final totalCount = res.total ?? next.total ?? 0;

      change(
        next,
        status: totalCount == 0 ? RxStatus.empty() : RxStatus.success(),
      );
    } catch (e, s) {
      final msg = await _safeParseError(e, s);
      change(state, status: RxStatus.error(msg));
    }
  }

  Future fetchFirst({Map<String, dynamic>? queryParams}) =>
      _fetch(page: _firstPage, fromStart: true, queryParams: queryParams);

  Future fetch({
    int? page,
    Map<String, dynamic>? queryParams,
    bool refresh = false,
  }) => _fetch(page: page, fromStart: refresh, queryParams: queryParams);
}
