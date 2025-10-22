abstract class IPaginationState<T, Self extends IPaginationState<T, Self>> {
  int get page;

  int get limit;

  int? get total;

  List<T> get items;

  bool get canLoadMore;

  Map<String, dynamic>? get queryParams;

  Self copyWith({
    int? page,
    int? limit,
    int? total,
    List<T>? items,
    bool? canLoadMore,
    Map<String, dynamic>? queryParams,
  });
}
