class HotelRoom {
  final String name;
  final String type;
  final double price;
  final String description;
  final String bedInfo;
  final String imageUrl;
  final List<String> facilities;
  bool isExpanded;

  HotelRoom({
    required this.name,
    required this.type,
    required this.price,
    required this.description,
    required this.bedInfo,
    required this.imageUrl,
    required this.facilities,
    this.isExpanded = false,
  });
}