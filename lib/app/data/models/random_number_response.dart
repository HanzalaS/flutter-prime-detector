class RandomNumberResponse {
  final List<int> data;

  RandomNumberResponse({required this.data});

  factory RandomNumberResponse.fromJson(List<dynamic> json) {
    return RandomNumberResponse(data: json.map((e) => e as int).toList());
  }

  Map<String, dynamic> toJson() {
    return {'data': data};
  }
}
