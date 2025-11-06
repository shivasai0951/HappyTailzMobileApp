class pets_model {
  ImageObj? img;
  String? sId;
  String? ownerId;
  String? name;
  String? species;
  String? breed;
  int? age;
  String? gender;
  bool? showInBreeding;
  String? createdAt;
  String? updatedAt;
  int? iV;

  pets_model(
      {this.img,
        this.sId,
        this.ownerId,
        this.name,
        this.species,
        this.breed,
        this.age,
        this.gender,
        this.showInBreeding,
        this.createdAt,
        this.updatedAt,
        this.iV});

  pets_model.fromJson(Map<String, dynamic> json) {
    img = json['image'] != null ? new ImageObj.fromJson(json['image']) : null;
    sId = json['_id'];
    ownerId = json['ownerId'];
    name = json['name'];
    species = json['species'];
    breed = json['breed'];
    age = json['age'];
    gender = json['gender'];
    showInBreeding = json['showInBreeding'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.img != null) {
      data['image'] = this.img!.toJson();
    }
    data['_id'] = this.sId;
    data['ownerId'] = this.ownerId;
    data['name'] = this.name;
    data['species'] = this.species;
    data['breed'] = this.breed;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['showInBreeding'] = this.showInBreeding;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class ImageObj {
  String? contentType;
  String? data;

  ImageObj({this.contentType, this.data});

  ImageObj.fromJson(Map<String, dynamic> json) {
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