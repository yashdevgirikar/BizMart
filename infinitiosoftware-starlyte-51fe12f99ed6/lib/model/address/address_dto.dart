class AddressDto {
  final String? id;
  final String? name;
  final String? contactInfo;
  final String? building;
  final String? locality;
  final String? city;
  final String? state;
  final String? country;
  final String? pincode;
  final String? userId;
  final String? comment;

  AddressDto({
    this.id,
    this.name,
    this.contactInfo,
    this.building,
    this.locality,
    this.city,
    this.state,
    this.country,
    this.pincode,
    this.userId,
    this.comment,
  });

  factory AddressDto.fromJson(Map<String, dynamic> json) {
    return AddressDto(
      id: json['id'] as String?,
      name: json['name'] as String?,
      contactInfo: json['contactInfo'] as String?,
      building: json['building'] as String?,
      locality: json['locality'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      pincode: json['pincode'] as String?,
      userId: json['userId'] as String?,
      comment: json['comment'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'contactInfo': contactInfo,
      'building': building,
      'locality': locality,
      'city': city,
      'state': state,
      'country': country,
      'pincode': pincode,
      'userId': userId,
      'comment': comment,
    };
  }
}
