class PaginationModel<T> {
  final List<T> items;
  final int? total;
  final int? limit;

  const PaginationModel({required this.items, this.total, this.limit});

  factory PaginationModel.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic> json) fromJsonT,
  ) {
    final rawItems = json['data'] as List<dynamic>?;

    return PaginationModel(
      items: (rawItems ?? const [])
          .map((e) => fromJsonT((e as Map).cast<String, dynamic>()))
          .toList(),
      total: json['total'],
      limit: json['limit'],
    );
  }
}
