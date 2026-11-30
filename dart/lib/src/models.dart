/// Response models for the Ticker News API.

/// API Response wrapper.
class TickernewsResponse {
  final String status;
  final dynamic error;
  final TickernewsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TickernewsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TickernewsResponse.fromJson(Map<String, dynamic> json) => TickernewsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TickernewsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Ticker News API.

class TickernewsData {
  String? ticker;
  String? name;
  String? market;
  String? exchange;
  String? assetClass;
  String? relevance;
  String? lastUpdated;
  num? count;
  List<TickernewsDataArticlesItem>? articles;

  TickernewsData({
    this.ticker,
    this.name,
    this.market,
    this.exchange,
    this.assetClass,
    this.relevance,
    this.lastUpdated,
    this.count,
    this.articles,
  });

  factory TickernewsData.fromJson(Map<String, dynamic> json) => TickernewsData(
      ticker: json['ticker'],
      name: json['name'],
      market: json['market'],
      exchange: json['exchange'],
      assetClass: json['assetClass'],
      relevance: json['relevance'],
      lastUpdated: json['lastUpdated'],
      count: json['count'],
      articles: (json['articles'] as List?)?.map((e) => TickernewsDataArticlesItem.fromJson(e)).toList(),
    );
}

class TickernewsDataArticlesItem {
  String? title;
  String? link;
  String? source;
  String? publisher;
  String? publishedAt;
  String? relevance;
  String? snippet;
  String? sentiment;
  num? sentimentScore;

  TickernewsDataArticlesItem({
    this.title,
    this.link,
    this.source,
    this.publisher,
    this.publishedAt,
    this.relevance,
    this.snippet,
    this.sentiment,
    this.sentimentScore,
  });

  factory TickernewsDataArticlesItem.fromJson(Map<String, dynamic> json) => TickernewsDataArticlesItem(
      title: json['title'],
      link: json['link'],
      source: json['source'],
      publisher: json['publisher'],
      publishedAt: json['publishedAt'],
      relevance: json['relevance'],
      snippet: json['snippet'],
      sentiment: json['sentiment'],
      sentimentScore: json['sentimentScore'],
    );
}

class TickernewsRequest {
  String ticker;
  String? market;
  String? relevance;
  String? since;

  TickernewsRequest({
    required this.ticker,
    this.market,
    this.relevance,
    this.since,
  });

  Map<String, dynamic> toJson() => {
      'ticker': ticker,
      if (market != null) 'market': market,
      if (relevance != null) 'relevance': relevance,
      if (since != null) 'since': since,
    };
}
