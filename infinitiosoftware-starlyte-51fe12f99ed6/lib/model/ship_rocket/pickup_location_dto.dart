
class PickupAddressResponseDto {
  final PickupAddressDataDto? data;

  PickupAddressResponseDto({this.data});

  factory PickupAddressResponseDto.fromJson(Map<String, dynamic> json) {
    return PickupAddressResponseDto(
      data: json['data'] != null ? PickupAddressDataDto.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.toJson(),
    };
  }
}

class PickupAddressDataDto {
  final List<ShippingAddressDto>? shippingAddress;
  final String? allowMore;
  final bool? isBlackboxSeller;
  final String? companyName;
  final List<dynamic>? recentAddresses;

  PickupAddressDataDto({
    this.shippingAddress,
    this.allowMore,
    this.isBlackboxSeller,
    this.companyName,
    this.recentAddresses,
  });

  factory PickupAddressDataDto.fromJson(Map<String, dynamic> json) {
    return PickupAddressDataDto(
      shippingAddress: (json['shipping_address'] as List<dynamic>?)?.map((e) => ShippingAddressDto.fromJson(e)).toList(),
      allowMore: json['allow_more'],
      isBlackboxSeller: json['is_blackbox_seller'],
      companyName: json['company_name'],
      recentAddresses: json['recent_addresses'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'shipping_address': shippingAddress?.map((e) => e.toJson()).toList(),
      'allow_more': allowMore,
      'is_blackbox_seller': isBlackboxSeller,
      'company_name': companyName,
      'recent_addresses': recentAddresses,
    };
  }
}

class ShippingAddressDto {
  final int? id;
  final String? pickupLocation;
  final String? addressType;
  final String? address;
  final String? address2;
  final bool? updatedAddress;
  final String? oldAddress;
  final String? oldAddress2;
  final String? tag;
  final String? tagValue;
  final String? instruction;
  final String? city;
  final String? state;
  final String? country;
  final String? pinCode;
  final String? email;
  final int? isFirstMilePickup;
  final String? phone;
  final String? name;
  final int? companyId;
  final String? gstin;
  final String? vendorName;
  final int? status;
  final int? phoneVerified;
  final String? lat;
  final String? long;
  final String? openTime;
  final String? closeTime;
  final String? warehouseCode;
  final String? alternatePhone;
  final int? rtoAddressId;
  final int? latLongStatus;
  final int? isNew;
  final String? associatedRtoAddress;
  final int? isPrimaryLocation;
  final bool? sendPickupRtoUpdates;

  ShippingAddressDto({
    this.id,
    this.pickupLocation,
    this.addressType,
    this.address,
    this.address2,
    this.updatedAddress,
    this.oldAddress,
    this.oldAddress2,
    this.tag,
    this.tagValue,
    this.instruction,
    this.city,
    this.state,
    this.country,
    this.pinCode,
    this.email,
    this.isFirstMilePickup,
    this.phone,
    this.name,
    this.companyId,
    this.gstin,
    this.vendorName,
    this.status,
    this.phoneVerified,
    this.lat,
    this.long,
    this.openTime,
    this.closeTime,
    this.warehouseCode,
    this.alternatePhone,
    this.rtoAddressId,
    this.latLongStatus,
    this.isNew,
    this.associatedRtoAddress,
    this.isPrimaryLocation,
    this.sendPickupRtoUpdates,
  });

  factory ShippingAddressDto.fromJson(Map<String, dynamic> json) {
    return ShippingAddressDto(
      id: json['id'],
      pickupLocation: json['pickup_location'],
      addressType: json['address_type'],
      address: json['address'],
      address2: json['address_2'],
      updatedAddress: json['updated_address'],
      oldAddress: json['old_address'],
      oldAddress2: json['old_address2'],
      tag: json['tag'],
      tagValue: json['tag_value'],
      instruction: json['instruction'],
      city: json['city'],
      state: json['state'],
      country: json['country'],
      pinCode: json['pin_code'],
      email: json['email'],
      isFirstMilePickup: json['is_first_mile_pickup'],
      phone: json['phone'],
      name: json['name'],
      companyId: json['company_id'],
      gstin: json['gstin'],
      vendorName: json['vendor_name'],
      status: json['status'],
      phoneVerified: json['phone_verified'],
      lat: json['lat'],
      long: json['long'],
      openTime: json['open_time'],
      closeTime: json['close_time'],
      warehouseCode: json['warehouse_code'],
      alternatePhone: json['alternate_phone'],
      rtoAddressId: json['rto_address_id'],
      latLongStatus: json['lat_long_status'],
      isNew: json['new'],
      associatedRtoAddress: json['associated_rto_address'],
      isPrimaryLocation: json['is_primary_location'],
      sendPickupRtoUpdates: json['send_pickup_rto_updates'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pickup_location': pickupLocation,
      'address_type': addressType,
      'address': address,
      'address_2': address2,
      'updated_address': updatedAddress,
      'old_address': oldAddress,
      'old_address2': oldAddress2,
      'tag': tag,
      'tag_value': tagValue,
      'instruction': instruction,
      'city': city,
      'state': state,
      'country': country,
      'pin_code': pinCode,
      'email': email,
      'is_first_mile_pickup': isFirstMilePickup,
      'phone': phone,
      'name': name,
      'company_id': companyId,
      'gstin': gstin,
      'vendor_name': vendorName,
      'status': status,
      'phone_verified': phoneVerified,
      'lat': lat,
      'long': long,
      'open_time': openTime,
      'close_time': closeTime,
      'warehouse_code': warehouseCode,
      'alternate_phone': alternatePhone,
      'rto_address_id': rtoAddressId,
      'lat_long_status': latLongStatus,
      'new': isNew,
      'associated_rto_address': associatedRtoAddress,
      'is_primary_location': isPrimaryLocation,
      'send_pickup_rto_updates': sendPickupRtoUpdates,
    };
  }
}
