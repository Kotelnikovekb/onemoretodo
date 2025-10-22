import 'IPaginationState.dart';

class PaginationState<T>
    implements IPaginationState<T, PaginationState<T>> {
  final int page;
  final int limit;
  final int? total;
  final List<T> items;
  final bool canLoadMore;
  final Map<String, dynamic>? queryParams;

  const PaginationState({
    required this.page,
    required this.limit,
    this.total,
    required this.items,
    required this.canLoadMore,
    this.queryParams,
  });

  @override
  PaginationState<T> copyWith({
    int? page,
    int? limit,
    int? total,
    List<T>? items,
    bool? canLoadMore,
    Map<String, dynamic>? queryParams,
  }) {
    return PaginationState<T>(
      page: page ?? this.page,
      limit: limit ?? this.limit,
      total: total ?? this.total,
      items: items ?? this.items,
      canLoadMore: canLoadMore ?? this.canLoadMore,
      queryParams: queryParams ?? this.queryParams,
    );
  }

  @override
  String toString() {
    return 'PaginationState(page: $page, limit: $limit, total: $total, '
        'items: ${items.length}, canLoadMore: $canLoadMore, '
        'queryParams: $queryParams)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PaginationState<T> &&
        other.page == page &&
        other.limit == limit &&
        other.total == total &&
        _listEquals(other.items, items) &&
        other.canLoadMore == canLoadMore &&
        _mapEquals(other.queryParams, queryParams);
  }

  @override
  int get hashCode {
    return Object.hash(
      page,
      limit,
      total,
      Object.hashAll(items),
      canLoadMore,
      queryParams == null ? 0 : Object.hashAll(queryParams!.entries),
    );
  }

  bool _listEquals(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  bool _mapEquals(Map<String, dynamic>? a, Map<String, dynamic>? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null) return false;
    if (a.length != b.length) return false;
    for (final key in a.keys) {
      if (a[key] != b[key]) return false;
    }
    return true;
  }
}