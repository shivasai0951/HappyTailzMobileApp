class BreedingPetsModel {
  List<PetsObj>? pets;
 // List<Null>? listings;

  BreedingPetsModel({this.pets,});

  BreedingPetsModel.fromJson(Map<String, dynamic> json) {
    if (json['pets'] != null) {
      pets = <PetsObj>[];
      json['pets'].forEach((v) {
        pets!.add(new PetsObj.fromJson(v));
      });
    }
  /*  if (json['listings'] != null) {
      listings = <Null>[];
      json['listings'].forEach((v) {
        listings!.add(new Null.fromJson(v));
      });
    }*/
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.pets != null) {
      data['pets'] = this.pets!.map((v) => v.toJson()).toList();
    }
   /* if (this.listings != null) {
      data['listings'] = this.listings!.map((v) => v.toJson()).toList();
    }*/
    return data;
  }
}

class PetsObj {
  PetsObjImage? image;
  String? sId;
  String? name;
  String? species;
  int? age;
  String? gender;
  bool? showInBreeding;
  String? createdAt;
  String? updatedAt;
  int? iV;
  Owner? owner;
  String? breed;

  PetsObj(
      {this.image,
        this.sId,
        this.name,
        this.species,
        this.age,
        this.gender,
        this.showInBreeding,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.owner,
        this.breed});

  PetsObj.fromJson(Map<String, dynamic> json) {
    image = json['image'] != null ? new PetsObjImage.fromJson(json['image']) : null;
    sId = json['_id'];
    name = json['name'];
    species = json['species'];
    age = json['age'];
    gender = json['gender'];
    showInBreeding = json['showInBreeding'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    owner = json['owner'] != null ? new Owner.fromJson(json['owner']) : null;
    breed = json['breed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.image != null) {
      data['image'] = this.image!.toJson();
    }
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['species'] = this.species;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['showInBreeding'] = this.showInBreeding;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    if (this.owner != null) {
      data['owner'] = this.owner!.toJson();
    }
    data['breed'] = this.breed;
    return data;
  }
}

class PetsObjImage {
  String? contentType;
  String? data;

  PetsObjImage({this.contentType, this.data});

  PetsObjImage.fromJson(Map<String, dynamic> json) {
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

class Owner {
  String? id;
  String? name;
  String? email;
  String? contact;
  String? address;

  Owner({this.id, this.name, this.email, this.contact, this.address});

  Owner.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    contact = json['contact'];
    address = json['address'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['contact'] = this.contact;
    data['address'] = this.address;
    return data;
  }
}