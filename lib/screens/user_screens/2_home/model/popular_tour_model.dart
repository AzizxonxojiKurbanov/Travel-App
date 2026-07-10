class TourModel {
  final int id;
  final String title;
  final String country;
  final String city;
  final String price;
  final int durationDays;
  final DateTime startDate;
  final DateTime endDate;
  final int availableSeats;
  final String imageUrl;
  final double rating;
  final int categoryId;

  const TourModel({
    required this.id,
    required this.title,
    required this.country,
    required this.city,
    required this.price,
    required this.durationDays,
    required this.startDate,
    required this.endDate,
    required this.availableSeats,
    required this.imageUrl,
    required this.rating,
    required this.categoryId,
  });

  factory TourModel.fromJson(Map<String, dynamic> json) {
    return TourModel(
      id: json["id"],
      title: json["title"],
      country: json["country"],
      city: json["city"],
      price: json["price"],
      durationDays: json["durationDays"],
      startDate: DateTime.parse(json["startDate"]),
      endDate: DateTime.parse(json["endDate"]),
      availableSeats: json["availableSeats"],
      imageUrl: json["imageUrl"],
      rating: (json["rating"] as num).toDouble(),
      categoryId: json["categoryId"],
    );
  }
}

final List<TourModel> popularTours = [
  TourModel(
    id: 1,
    title: "Samarkand Historical Tour",
    country: "Uzbekistan",
    city: "Samarkand",
    price: "250",
    durationDays: 3,
    startDate: DateTime(2026, 8, 1),
    endDate: DateTime(2026, 8, 3),
    availableSeats: 20,
    imageUrl:
        "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=800",
    rating: 4.8,
    categoryId: 1,
  ),
  TourModel(
    id: 2,
    title: "Dubai Luxury Tour",
    country: "UAE",
    city: "Dubai",
    price: "890",
    durationDays: 5,
    startDate: DateTime(2026, 9, 1),
    endDate: DateTime(2026, 9, 5),
    availableSeats: 15,
    imageUrl:
        "https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=800",
    rating: 4.9,
    categoryId: 2,
  ),
  TourModel(
    id: 3,
    title: "Swiss Alps Adventure",
    country: "Switzerland",
    city: "Zermatt",
    price: "1350",
    durationDays: 7,
    startDate: DateTime(2026, 7, 10),
    endDate: DateTime(2026, 7, 16),
    availableSeats: 12,
    imageUrl:
        "https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=800",
    rating: 5.0,
    categoryId: 3,
  ),
  TourModel(
    id: 3,
    title: "Swiss Alps Adventure",
    country: "Switzerland",
    city: "Zermatt",
    price: "1350",
    durationDays: 7,
    startDate: DateTime(2026, 7, 10),
    endDate: DateTime(2026, 7, 16),
    availableSeats: 12,
    imageUrl:
        "https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=800",
    rating: 5.0,
    categoryId: 3,
  ),
  TourModel(
    id: 3,
    title: "Swiss Alps Adventure",
    country: "Switzerland",
    city: "Zermatt",
    price: "1350",
    durationDays: 7,
    startDate: DateTime(2026, 7, 10),
    endDate: DateTime(2026, 7, 16),
    availableSeats: 12,
    imageUrl:
        "https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=800",
    rating: 5.0,
    categoryId: 3,
  ),
  TourModel(
    id: 3,
    title: "Swiss Alps Adventure",
    country: "Switzerland",
    city: "Zermatt",
    price: "1350",
    durationDays: 7,
    startDate: DateTime(2026, 7, 10),
    endDate: DateTime(2026, 7, 16),
    availableSeats: 12,
    imageUrl:
        "https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=800",
    rating: 5.0,
    categoryId: 3,
  ),
];
