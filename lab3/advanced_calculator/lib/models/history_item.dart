class HistoryItem {
  final String expression;
  final String result;
  final DateTime timestamp;

  HistoryItem({
    required this.expression,
    required this.result,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'expression': expression,
        'result': result,
        'timestamp': timestamp.toIso8601String(),
      };

  static HistoryItem fromJson(Map<String, dynamic> json) => HistoryItem(
        expression: json['expression'],
        result: json['result'],
        timestamp: DateTime.parse(json['timestamp']),
      );
}
