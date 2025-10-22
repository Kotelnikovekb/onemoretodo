import '../../../core/sugar/pagination_model.dart';

class TodoPaginationModel<T> extends PaginationModel<T> {
  TodoPaginationModel({required super.items, super.limit, super.total});

  factory TodoPaginationModel.fromJson(
      Map<String, dynamic> json,
      T Function(Map<String, dynamic> json) fromJsonT,
      ) {
    final rawItems = json['todos'] as List<dynamic>?;

    return TodoPaginationModel(
      items: (rawItems ?? const [])
          .map((e) => fromJsonT((e as Map).cast<String, dynamic>()))
          .toList(),
      total: json['total'],
      limit: json['limit'],
    );
  }
}
