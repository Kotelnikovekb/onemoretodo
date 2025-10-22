import 'package:flutter/material.dart';

class PaginatedListView<T> extends StatefulWidget {
  final NullableIndexedWidgetBuilder itemBuilder;
  final Widget emptyBuilder;
  final Future<void> Function() onRefresh;
  final Future<void> Function() onLoadMore;
  final bool hasMore;
  final int itemCount;
  final IndexedWidgetBuilder separatorBuilder;
  final EdgeInsetsGeometry? padding;
  final ScrollPhysics? physics;
  final bool? shrinkWrap;

  const PaginatedListView({
    super.key,
    required this.itemBuilder,
    required this.onRefresh,
    required this.onLoadMore,
    this.hasMore = false,
    this.emptyBuilder = const Center(child: Text('Список пустой')),
    required this.itemCount,
    required this.separatorBuilder,
    this.padding,
    this.physics,
    this.shrinkWrap,
  });

  @override
  State<PaginatedListView> createState() => _PaginatedListViewState();
}

class _PaginatedListViewState extends State<PaginatedListView> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent) {
      if (!_isLoadingMore && widget.hasMore) {
        setState(() => _isLoadingMore = true);
        widget
            .onLoadMore()
            .then((_) {
              setState(() => _isLoadingMore = false);
            })
            .catchError((e, s) {
              //LoggerService.error(error: e, stackTrace: s);
              setState(() => _isLoadingMore = false);
            });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: widget.onRefresh,
      child:
          (widget.itemCount > 0)
              ? ListView.separated(
                shrinkWrap: widget.shrinkWrap??false,
                physics: widget.physics,
                controller: _scrollController,
                itemCount: widget.itemCount + (widget.hasMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == widget.itemCount) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.0),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  return widget.itemBuilder(context, index);
                },
                separatorBuilder: widget.separatorBuilder,
                padding: widget.padding,
              )
              : Container(padding: widget.padding, child: widget.emptyBuilder),
    );
  }
}
