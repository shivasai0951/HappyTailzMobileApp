class HospitalModel {
  imageObj? img;
  String? sId;
  String? name;
  String? address;
  String? phone;
  List<String>? services;
  bool? active;
  String? createdAt;
  String? updatedAt;
  int? iV;
  List<String>? availability;
  String? description;

  HospitalModel(
      {this.img,
        this.sId,
        this.name,
        this.address,
        this.phone,
        this.services,
        this.active,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.availability,
        this.description});

  HospitalModel.fromJson(Map<String, dynamic> json) {
    img = json['image'] != null ? new imageObj.fromJson(json['image']) : null;
    sId = json['_id'];
    name = json['name'];
    address = json['address'];
    phone = json['phone'];
    services = json['services'].cast<String>();
    active = json['active'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    availability = json['availability'].cast<String>();
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.img != null) {
      data['image'] = this.img!.toJson();
    }
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['address'] = this.address;
    data['phone'] = this.phone;
    data['services'] = this.services;
    data['active'] = this.active;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['availability'] = this.availability;
    data['description'] = this.description;
    return data;
  }
}

class imageObj {
  String? contentType;
  String? data;

  imageObj({this.contentType, this.data});

  imageObj.fromJson(Map<String, dynamic> json) {
    contentType = json['contentType'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['contentType'] = this.contentType;
    data['data'] = this.data;
    return data;
  }
}