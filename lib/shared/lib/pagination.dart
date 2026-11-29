class PaginationState<T> {
  PaginationState({
    required this.items,
    required this.totalCount,
    required this.offset,
    required this.limit,
  });
  final List<T> items;
  final int totalCount;
  final int offset;
  final int limit;

  PaginationState<T> copyWith({
    List<T>? items,
    int? totalCount,
    int? offset,
    int? limit,
  }) => PaginationState<T>(
    items: items ?? this.items,
    totalCount: totalCount ?? this.totalCount,
    offset: offset ?? this.offset,
    limit: limit ?? this.limit,
  );

  bool get hasMore => totalCount > items.length;
}

const int pageSize = 10;
