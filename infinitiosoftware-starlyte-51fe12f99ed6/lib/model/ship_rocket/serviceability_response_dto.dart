

class ServiceabilityResponseDto {
  final bool companyAutoShipmentInsuranceSetting;
  final CovidZones? covidZones;
  final String currency;
  final ServiceabilityData? data;
  final int dgCourier;
  final int eligibleForInsurance;
  final bool insuraceOptedAtOrderCreation;
  final bool isAllowTemplatizedPricing;
  final int isLatlong;
  final bool isOldZoneOpted;
  final bool isZoneFromMongo;
  final int labelGenerateType;
  final int onNewZone;
  final List<dynamic> sellerAddress;
  final int status;
  final bool userInsuranceManadatory;

  ServiceabilityResponseDto({
    required this.companyAutoShipmentInsuranceSetting,
    this.covidZones,
    required this.currency,
    this.data,
    required this.dgCourier,
    required this.eligibleForInsurance,
    required this.insuraceOptedAtOrderCreation,
    required this.isAllowTemplatizedPricing,
    required this.isLatlong,
    required this.isOldZoneOpted,
    required this.isZoneFromMongo,
    required this.labelGenerateType,
    required this.onNewZone,
    required this.sellerAddress,
    required this.status,
    required this.userInsuranceManadatory,
  });

  factory ServiceabilityResponseDto.fromJson(Map<String, dynamic> json) {
    return ServiceabilityResponseDto(
      companyAutoShipmentInsuranceSetting: json["company_auto_shipment_insurance_setting"] ?? false,
      covidZones: json["covid_zones"] != null ? CovidZones.fromJson(json["covid_zones"]) : null,
      currency: json["currency"] ?? "",
      data: json["data"] != null ? ServiceabilityData.fromJson(json["data"]) : null,
      dgCourier: json["dg_courier"] ?? 0,
      eligibleForInsurance: json["eligible_for_insurance"] ?? 0,
      insuraceOptedAtOrderCreation: json["insurace_opted_at_order_creation"] ?? false,
      isAllowTemplatizedPricing: json["is_allow_templatized_pricing"] ?? false,
      isLatlong: json["is_latlong"] ?? 0,
      isOldZoneOpted: json["is_old_zone_opted"] ?? false,
      isZoneFromMongo: json["is_zone_from_mongo"] ?? false,
      labelGenerateType: json["label_generate_type"] ?? 0,
      onNewZone: json["on_new_zone"] ?? 0,
      sellerAddress: json["seller_address"] ?? [],
      status: json["status"] ?? 0,
      userInsuranceManadatory: json["user_insurance_manadatory"] ?? false,
    );
  }
}

class CovidZones {
  final String? deliveryZone;
  final String? pickupZone;

  CovidZones({this.deliveryZone, this.pickupZone});

  factory CovidZones.fromJson(Map<String, dynamic> json) {
    return CovidZones(
      deliveryZone: json["delivery_zone"],
      pickupZone: json["pickup_zone"],
    );
  }
}

class ServiceabilityData {
  final List<CourierCompany> availableCourierCompanies;
  final int? childCourierId;
  final int isRecommendationEnabled;
  final dynamic promiseRecommendedCourierCompanyId;
  final int recommendationAdvanceRule;
  final String recommendationLevel;
  final RecommendedBy? recommendedBy;
  final int? recommendedCourierCompanyId;
  final int? shiprocketRecommendedCourierId;

  ServiceabilityData({
    required this.availableCourierCompanies,
    this.childCourierId,
    required this.isRecommendationEnabled,
    this.promiseRecommendedCourierCompanyId,
    required this.recommendationAdvanceRule,
    required this.recommendationLevel,
    this.recommendedBy,
    this.recommendedCourierCompanyId,
    this.shiprocketRecommendedCourierId,
  });

  factory ServiceabilityData.fromJson(Map<String, dynamic> json) {
    return ServiceabilityData(
      availableCourierCompanies: (json["available_courier_companies"] as List).map((e) => CourierCompany.fromJson(e)).toList(),
      childCourierId: json["child_courier_id"],
      isRecommendationEnabled: json["is_recommendation_enabled"] ?? 0,
      promiseRecommendedCourierCompanyId: json["promise_recommended_courier_company_id"],
      recommendationAdvanceRule: json["recommendation_advance_rule"] ?? 0,
      recommendationLevel: json["recommendation_level"] ?? "",
      recommendedBy: json["recommended_by"] != null ? RecommendedBy.fromJson(json["recommended_by"]) : null,
      recommendedCourierCompanyId: json["recommended_courier_company_id"],
      shiprocketRecommendedCourierId: json["shiprocket_recommended_courier_id"],
    );
  }
}

class CourierCompany {
  final int courierCompanyId;
  final String courierName;
  final String city;
  final String state;
  final String postcode;
  final double rate;
  final double freightCharge;
  final double codCharges;
  final String estimatedDeliveryDays;
  final String? etd;
  final double rating;
  final double deliveryPerformance;
  final double pickupPerformance;
  final double trackingPerformance;

  CourierCompany({
    required this.courierCompanyId,
    required this.courierName,
    required this.city,
    required this.state,
    required this.postcode,
    required this.rate,
    required this.freightCharge,
    required this.codCharges,
    required this.estimatedDeliveryDays,
    this.etd,
    required this.rating,
    required this.deliveryPerformance,
    required this.pickupPerformance,
    required this.trackingPerformance,
  });

  factory CourierCompany.fromJson(Map<String, dynamic> json) {
    return CourierCompany(
      courierCompanyId: json["courier_company_id"] ?? 0,
      courierName: json["courier_name"] ?? "",
      city: json["city"] ?? "",
      state: json["state"] ?? "",
      postcode: json["postcode"] ?? "",
      rate: (json["rate"] ?? 0).toDouble(),
      freightCharge: (json["freight_charge"] ?? 0).toDouble(),
      codCharges: (json["cod_charges"] ?? 0).toDouble(),
      estimatedDeliveryDays: json["estimated_delivery_days"] ?? "",
      etd: json["etd"],
      rating: (json["rating"] ?? 0).toDouble(),
      deliveryPerformance: (json["delivery_performance"] ?? 0).toDouble(),
      pickupPerformance: (json["pickup_performance"] ?? 0).toDouble(),
      trackingPerformance: (json["tracking_performance"] ?? 0).toDouble(),
    );
  }
}

class RecommendedBy {
  final int id;
  final String title;

  RecommendedBy({required this.id, required this.title});

  factory RecommendedBy.fromJson(Map<String, dynamic> json) {
    return RecommendedBy(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
    );
  }
}
