class GroomingModel {
  GroomingModelImageObj? image;
  String? sId;
  String? name;
  String? description;
  String? contact;
  List<String>? services;
  int? price;
  int? oldprice;
  String? address;
  bool? active;
  String? imageUrl;
  String? createdAt;
  String? updatedAt;
  int? iV;
  int? durationMinutes;

  GroomingModel(
      {this.image,
        this.sId,
        this.name,
        this.description,
        this.contact,
        this.services,
        this.price,
        this.oldprice,
        this.address,
        this.active,
        this.imageUrl,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.durationMinutes});

  GroomingModel.fromJson(Map<String, dynamic> json) {
    image = json['image'] != null ? new GroomingModelImageObj.fromJson(json['image']) : null;
    sId = json['_id'];
    contact = json['contact'];
    description = json['description'];
    name = json['name'];
    services = json['services'].cast<String>();
    price = json['price'];
    oldprice = json['oldprice'];
    address = json['address'];
    active = json['active'];
    imageUrl = json['imageUrl'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    durationMinutes = json['durationMinutes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.image != null) {
      data['image'] = this.image!.toJson();
    }
    data['_id'] = this.sId;
    data['description'] = this.description;
    data['contact'] = this.contact;
    data['name'] = this.name;
    data['services'] = this.services;
    data['price'] = this.price;
    data['oldprice'] = this.oldprice;
    data['address'] = this.address;
    data['active'] = this.active;
    data['imageUrl'] = this.imageUrl;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['durationMinutes'] = this.durationMinutes;
    return data;
  }
}

class GroomingModelImageObj {
  String? contentType;
  String? data;

  GroomingModelImageObj({this.contentType, this.data});

  GroomingModelImageObj.fromJson(Map<String, dynamic> json) {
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