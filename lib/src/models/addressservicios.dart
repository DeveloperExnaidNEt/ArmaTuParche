import 'dart:convert';

Addressservicio addressFromJson(String str) => Addressservicio.fromJson(json.decode(str));

String addressToJson(Addressservicio data) => json.encode(data.toJson());

class Addressservicio {
  Addressservicio({
    this.id,
    this.idUser,
    this.address,
    this.neighborhood,
    this.lat,
    this.lng,
  });

  String? id;
  String? idUser;
  String? address;
  String? neighborhood;
  double? lat;
  double? lng;
  List<Addressservicio> toList = [];

  factory Addressservicio.fromJson(Map<String, dynamic> json) => Addressservicio(
    id: json["id"] is int ? json['id'].toString() : json['id'],
    idUser: json["id_user"],
    address: json["address"],
    neighborhood: json["neighborhood"],
    lat: json["lat"] is String ? double.parse(json["lat"]) : json["lat"],
    lng: json["lng"] is String ? double.parse(json["lng"]) : json["lng"],
  );

  Addressservicio.fromJsonList(List<dynamic> jsonList) {
    if (jsonList == null) return;
    jsonList.forEach((item) {
      Addressservicio address = Addressservicio.fromJson(item);
      toList.add(address);
    });
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "id_user": idUser,
    "address": address,
    "neighborhood": neighborhood,
    "lat": lat,
    "lng": lng,
  };
}
