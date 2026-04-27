// ══════════════════════════════════════════════════════
//  MODELS  –  J&P Tech Support
// ══════════════════════════════════════════════════════

class UserModel {
  final int    id;
  final String name;
  final String email;
  final String? phone;
  final String role;
  final String? profileImage;
  final TechnicianProfile? profile;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.role,
    this.profileImage,
    this.profile,
  });

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
    id:           j['id'],
    name:         j['name'] ?? '',
    email:        j['email'] ?? '',
    phone:        j['phone'],
    role:         j['role'] ?? 'client',
    profileImage: j['profile_image'],
    profile:      j['profile'] != null ? TechnicianProfile.fromJson(j['profile']) : null,
  );

  bool get isTechnician => role == 'technician';
}

class TechnicianProfile {
  final int     id;
  final int     userId;
  final String  specialty;
  final int     yearsExperience;
  final double  rating;
  final int     totalReviews;
  final bool    isAvailable;
  final double? latitude;
  final double? longitude;

  TechnicianProfile({
    required this.id,
    required this.userId,
    required this.specialty,
    required this.yearsExperience,
    required this.rating,
    required this.totalReviews,
    required this.isAvailable,
    this.latitude,
    this.longitude,
  });

  factory TechnicianProfile.fromJson(Map<String, dynamic> j) => TechnicianProfile(
    id:              j['id'] ?? 0,
    userId:          j['user_id'] ?? 0,
    specialty:       j['specialty'] ?? '',
    yearsExperience: j['years_experience'] ?? 0,
    rating:          double.tryParse(j['rating']?.toString() ?? '0') ?? 0.0,
    totalReviews:    j['total_reviews'] ?? 0,
    isAvailable:     j['is_available'] == 1 || j['is_available'] == true,
    latitude:        j['latitude'] != null ? double.tryParse(j['latitude'].toString()) : null,
    longitude:       j['longitude'] != null ? double.tryParse(j['longitude'].toString()) : null,
  );
}

class ServiceCategory {
  final int    id;
  final String name;
  final String icon;

  ServiceCategory({required this.id, required this.name, required this.icon});

  factory ServiceCategory.fromJson(Map<String, dynamic> j) => ServiceCategory(
    id:   j['id'],
    name: j['name'] ?? '',
    icon: j['icon'] ?? 'computer',
  );
}

class ServiceRequest {
  final int     id;
  final int     clientId;
  final int     categoryId;
  final String  categoryName;
  final String  description;
  final String  urgency;
  final String? scheduledDate;
  final String? scheduledTime;
  final String  address;
  final double  latitude;
  final double  longitude;
  final String  status;
  final String? technicianName;
  final String? technicianImage;
  final double? technicianRating;
  final double? finalPrice;
  final DateTime createdAt;

  ServiceRequest({
    required this.id,
    required this.clientId,
    required this.categoryId,
    required this.categoryName,
    required this.description,
    required this.urgency,
    this.scheduledDate,
    this.scheduledTime,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.status,
    this.technicianName,
    this.technicianImage,
    this.technicianRating,
    this.finalPrice,
    required this.createdAt,
  });

  factory ServiceRequest.fromJson(Map<String, dynamic> j) => ServiceRequest(
    id:               j['id'],
    clientId:         j['client_id'] ?? 0,
    categoryId:       j['category_id'] ?? 0,
    categoryName:     j['category_name'] ?? '',
    description:      j['description'] ?? '',
    urgency:          j['urgency'] ?? 'media',
    scheduledDate:    j['scheduled_date'],
    scheduledTime:    j['scheduled_time'],
    address:          j['address'] ?? '',
    latitude:         double.tryParse(j['latitude']?.toString() ?? '0') ?? 0,
    longitude:        double.tryParse(j['longitude']?.toString() ?? '0') ?? 0,
    status:           j['status'] ?? 'pending',
    technicianName:   j['technician_name'],
    technicianImage:  j['technician_image'],
    technicianRating: j['technician_rating'] != null ? double.tryParse(j['technician_rating'].toString()) : null,
    finalPrice:       j['final_price'] != null ? double.tryParse(j['final_price'].toString()) : null,
    createdAt:        DateTime.tryParse(j['created_at'] ?? '') ?? DateTime.now(),
  );

  String get urgencyLabel => urgency == 'alta' ? 'URGENCIA ALTA' : urgency == 'media' ? 'URGENCIA MEDIA' : 'URGENCIA BAJA';
}

class ServiceOffer {
  final int    id;
  final int    requestId;
  final int    technicianId;
  final String technicianName;
  final String? technicianImage;
  final String specialty;
  final double rating;
  final int    totalReviews;
  final double price;
  final String status;

  ServiceOffer({
    required this.id,
    required this.requestId,
    required this.technicianId,
    required this.technicianName,
    this.technicianImage,
    required this.specialty,
    required this.rating,
    required this.totalReviews,
    required this.price,
    required this.status,
  });

  factory ServiceOffer.fromJson(Map<String, dynamic> j) => ServiceOffer(
    id:              j['id'],
    requestId:       j['request_id'],
    technicianId:    j['technician_id'],
    technicianName:  j['name'] ?? '',
    technicianImage: j['profile_image'],
    specialty:       j['specialty'] ?? '',
    rating:          double.tryParse(j['rating']?.toString() ?? '0') ?? 0.0,
    totalReviews:    j['total_reviews'] ?? 0,
    price:           double.tryParse(j['price']?.toString() ?? '0') ?? 0.0,
    status:          j['status'] ?? 'pending',
  );
}

class ChatMessage {
  final int    id;
  final int    requestId;
  final int    senderId;
  final String senderName;
  final String senderRole;
  final String? senderImage;
  final String? content;
  final String  messageType;
  final bool    isRead;
  final DateTime createdAt;

  ChatMessage({
    required this.id,
    required this.requestId,
    required this.senderId,
    required this.senderName,
    required this.senderRole,
    this.senderImage,
    this.content,
    required this.messageType,
    required this.isRead,
    required this.createdAt,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> j) => ChatMessage(
    id:          j['id'],
    requestId:   j['request_id'],
    senderId:    j['sender_id'],
    senderName:  j['sender_name'] ?? '',
    senderRole:  j['sender_role'] ?? 'client',
    senderImage: j['sender_image'],
    content:     j['content'],
    messageType: j['message_type'] ?? 'text',
    isRead:      j['is_read'] == 1 || j['is_read'] == true,
    createdAt:   DateTime.tryParse(j['created_at'] ?? '') ?? DateTime.now(),
  );
}

class MarketplaceLead {
  final int    leadId;
  final int    requestId;
  final String description;
  final String urgency;
  final String address;
  final double latitude;
  final double longitude;
  final String categoryName;
  final double cost;
  final double? distanceKm;
  final DateTime publishedAt;

  MarketplaceLead({
    required this.leadId,
    required this.requestId,
    required this.description,
    required this.urgency,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.categoryName,
    required this.cost,
    this.distanceKm,
    required this.publishedAt,
  });

  factory MarketplaceLead.fromJson(Map<String, dynamic> j) => MarketplaceLead(
    leadId:      j['lead_id'],
    requestId:   j['request_id'],
    description: j['description'] ?? '',
    urgency:     j['urgency'] ?? 'media',
    address:     j['address'] ?? '',
    latitude:    double.tryParse(j['latitude']?.toString() ?? '0') ?? 0,
    longitude:   double.tryParse(j['longitude']?.toString() ?? '0') ?? 0,
    categoryName:j['category_name'] ?? '',
    cost:        double.tryParse(j['cost']?.toString() ?? '0') ?? 0.0,
    distanceKm:  j['distance_km'] != null ? double.tryParse(j['distance_km'].toString()) : null,
    publishedAt: DateTime.tryParse(j['published_at'] ?? '') ?? DateTime.now(),
  );

  String get urgencyLabel => urgency == 'alta' ? 'URGENCIA ALTA' : urgency == 'media' ? 'URGENCIA MEDIA' : 'URGENCIA BAJA';
}
