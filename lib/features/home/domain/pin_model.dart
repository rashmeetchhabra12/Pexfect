class Pin {
  final int id;
  final int width;
  final int height;
  final String url;
  final String photographer;
  final String imageUrl;
  final String alt;

  Pin({
    required this.id,
    required this.width,
    required this.height,
    required this.url,
    required this.photographer,
    required this.imageUrl,
    required this.alt,
  });

  factory Pin.fromJson(Map<String, dynamic> json) {
    return Pin(
      id: json['id'] as int,
      width: json['width'] as int,
      height: json['height'] as int,
      url: json['url'] as String,
      photographer: json['photographer'] as String,
      imageUrl: json['src']['medium'] as String, // Using medium for feed
      alt: json['alt'] as String? ?? 'No description',
    );
  }
}
