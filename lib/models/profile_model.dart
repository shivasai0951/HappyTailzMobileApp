import 'package:happy_tailz/models/profile_model.dart';

class profileModel {
  imageObj? img;
  String? sId;
  String? name;
  String? email;
  String? role;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? address;
  String? contact;

  profileModel(
      {this.img,
        this.sId,
        this.name,
        this.email,
        this.role,
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.address,
        this.contact});

  profileModel.fromJson(Map<String, dynamic> json) {
    img = json['image'] != null ? new imageObj.fromJson(json['image']) : null;
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    role = json['role'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    address = json['address'];
    contact = json['contact'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.img != null) {
      data['image'] = this.img!.toJson();
    }
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['role'] = this.role;
    data['isActive'] = this.isActive;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['address'] = this.address;
    data['contact'] = this.contact;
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