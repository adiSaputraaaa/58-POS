class PaginatedResponse<T> {
  const PaginatedResponse({
    required this.items,
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  final List<T> items;
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  bool get hasNextPage => currentPage < lastPage;

  factory PaginatedResponse.fromLaravelJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    final rawList = (json['data'] as List<dynamic>? ?? const []);
    return PaginatedResponse<T>(
      items: rawList
          .whereType<Map<String, dynamic>>()
          .map(fromJsonT)
          .toList(),
      currentPage: (json['current_page'] as num?)?.toInt() ?? 1,
      lastPage: (json['last_page'] as num?)?.toInt() ?? 1,
      total: (json['total'] as num?)?.toInt() ?? rawList.length,
      perPage: (json['per_page'] as num?)?.toInt() ?? 15,
    );
  }
}
