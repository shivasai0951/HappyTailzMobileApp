class WalkingRequestModel {
  String? sId;
  User? user;
  Pet? pet;
  Plan? plan;
  String? scheduleAt;
  String? location;
  String? notes;
  String? status;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? approvedAt;
  List<Days>? days;

  WalkingRequestModel(
      {this.sId,
        this.user,
        this.pet,
        this.plan,
        this.scheduleAt,
        this.location,
        this.notes,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.days,
        this.approvedAt});

  WalkingRequestModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    pet = json['pet'] != null ? new Pet.fromJson(json['pet']) : null;
    plan = json['plan'] != null ? new Plan.fromJson(json['plan']) : null;
    scheduleAt = json['scheduleAt'];
    location = json['location'];
    notes = json['notes'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    approvedAt = json['approvedAt'];
    if (json['days'] != null) {
      days = <Days>[];
      json['days'].forEach((v) {
        days!.add(new Days.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.pet != null) {
      data['pet'] = this.pet!.toJson();
    }
    if (this.plan != null) {
      data['plan'] = this.plan!.toJson();
    }
    if (this.days != null) {
      data['days'] = this.days!.map((v) => v.toJson()).toList();
    }
    data['scheduleAt'] = this.scheduleAt;
    data['location'] = this.location;
    data['notes'] = this.notes;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['approvedAt'] = this.approvedAt;
    return data;
  }
}

class User {
  String? sId;
  String? name;
  String? email;
  String? role;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  int? iV;

  User(
      {this.sId,
        this.name,
        this.email,
        this.role,
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.iV});

  User.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    role = json['role'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['role'] = this.role;
    data['isActive'] = this.isActive;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class Pet {
  Imageobj? image;
  String? sId;
  String? ownerId;
  String? name;
  String? species;
  int? age;
  String? gender;
  bool? showInBreeding;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Pet(
      {this.image,
        this.sId,
        this.ownerId,
        this.name,
        this.species,
        this.age,
        this.gender,
        this.showInBreeding,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Pet.fromJson(Map<String, dynamic> json) {
    image = json['image'] != null ? new Imageobj.fromJson(json['image']) : null;
    sId = json['_id'];
    ownerId = json['ownerId'];
    name = json['name'];
    species = json['species'];
    age = json['age'];
    gender = json['gender'];
    showInBreeding = json['showInBreeding'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.image != null) {
      data['image'] = this.image!.toJson();
    }
    data['_id'] = this.sId;
    data['ownerId'] = this.ownerId;
    data['name'] = this.name;
    data['species'] = this.species;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['showInBreeding'] = this.showInBreeding;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class Imageobj {
  String? contentType;
  String? data;

  Imageobj({this.contentType, this.data});

  Imageobj.fromJson(Map<String, dynamic> json) {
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

class Plan {
  //List<Null>? options;
  String? sId;
  String? name;
  int? durationDays;
  int? price;
  int? oldPrice;
  int? discount;
  String? description;
  bool? active;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Plan(
      {//this.options,
        this.sId,
        this.name,
        this.durationDays,
        this.price,
        this.oldPrice,
        this.discount,
        this.description,
        this.active,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Plan.fromJson(Map<String, dynamic> json) {
    if (json['options'] != null) {
      //options = <Null>[];
      /*json['options'].forEach((v) {
        options!.add(new Null.fromJson(v));
      });*/
    }
    sId = json['_id'];
    name = json['name'];
    durationDays = json['durationDays'];
    price = json['price'];
    oldPrice = json['oldPrice'];
    discount = json['discount'];
    description = json['description'];
    active = json['active'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
   /* if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }*/
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['durationDays'] = this.durationDays;
    data['price'] = this.price;
    data['oldPrice'] = this.oldPrice;
    data['discount'] = this.discount;
    data['description'] = this.description;
    data['active'] = this.active;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class Days {
  String? date;
  String? status;
  String? note;

  Days({this.date, this.status, this.note});

  Days.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    status = json['status'];
    note = json['note'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['status'] = this.status;
    data['note'] = this.note;
    return data;
  }
}