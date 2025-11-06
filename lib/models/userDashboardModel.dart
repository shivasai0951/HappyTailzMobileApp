class UseDashboardModel {
  bool? hasPlan;
  Plan? plan;
  Pets? pets;
  WalkingRequests? walkingRequests;


  UseDashboardModel({this.hasPlan, this.plan, this.pets,this.walkingRequests});

  UseDashboardModel.fromJson(Map<String, dynamic> json) {
    hasPlan = json['hasPlan'];
    plan = json['plan'] != null ? new Plan.fromJson(json['plan']) : null;
    pets = json['pets'] != null ? new Pets.fromJson(json['pets']) : null;
    walkingRequests = json['walkingRequests'] != null
        ? new WalkingRequests.fromJson(json['walkingRequests'])
        : null;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['hasPlan'] = this.hasPlan;
    if (this.plan != null) {
      data['plan'] = this.plan!.toJson();
    }
    if (this.pets != null) {
      data['pets'] = this.pets!.toJson();
    }
    if (this.walkingRequests != null) {
      data['walkingRequests'] = this.walkingRequests!.toJson();
    }

    return data;
  }
}

class Plan {
  String? id;
  String? name;
  int? durationDays;
  int? price;
  //List<Null>? options;
  String? startDate;
  String? endDate;
  String? status;
  bool? isActive;
  int? daysLeft;
  List<Days>? days;

  Plan(
      {this.id,
        this.name,
        this.durationDays,
        this.price,
       // this.options,
        this.startDate,
        this.endDate,
        this.status,
        this.days,
        this.isActive,
        this.daysLeft});

  Plan.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    durationDays = json['durationDays'];
    price = json['price'];
    if (json['days'] != null) {
      days = <Days>[];
      json['days'].forEach((v) { days!.add(new Days.fromJson(v)); });
    }
    startDate = json['startDate'];
    endDate = json['endDate'];
    status = json['status'];
    isActive = json['isActive'];
    daysLeft = json['daysLeft'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['durationDays'] = this.durationDays;
    data['price'] = this.price;
    if (this.days != null) {
      data['days'] = this.days!.map((v) => v.toJson()).toList();
    }
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    data['isActive'] = this.isActive;
    data['daysLeft'] = this.daysLeft;
    return data;
  }
}

class Pets {
  int? count;
  List<Items>? items;

  Pets({this.count, this.items});

  Pets.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  Imageobj? image;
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

  Items(
      {this.image,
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

  Items.fromJson(Map<String, dynamic> json) {
    image = json['image'] != null ? new Imageobj.fromJson(json['image']) : null;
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
    if (this.image != null) {
      data['image'] = this.image!.toJson();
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

class WalkingRequests {
  Current? current;
  int? completedCount;

  WalkingRequests({this.current, this.completedCount});

  WalkingRequests.fromJson(Map<String, dynamic> json) {
    current =
    json['current'] != null ? new Current.fromJson(json['current']) : null;
    completedCount = json['completedCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.current != null) {
      data['current'] = this.current!.toJson();
    }
    data['completedCount'] = this.completedCount;
    return data;
  }
}

class Current {
  String? sId;
  String? user;
  Pet? pet;
  Plan? plan;
  String? scheduleAt;
  String? location;
  String? notes;
  String? status;
  List<Days>? days;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Current(
      {this.sId,
        this.user,
        this.pet,
        this.plan,
        this.scheduleAt,
        this.location,
        this.notes,
        this.status,
        this.days,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Current.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    user = json['user'];
    pet = json['pet'] != null ? new Pet.fromJson(json['pet']) : null;
    plan = json['plan'] != null ? new Plan.fromJson(json['plan']) : null;
    scheduleAt = json['scheduleAt'];
    location = json['location'];
    notes = json['notes'];
    status = json['status'];
    if (json['days'] != null) {
      days = <Days>[];
      json['days'].forEach((v) {
        days!.add(new Days.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['user'] = this.user;
    if (this.pet != null) {
      data['pet'] = this.pet!.toJson();
    }
    if (this.plan != null) {
      data['plan'] = this.plan!.toJson();
    }
    data['scheduleAt'] = this.scheduleAt;
    data['location'] = this.location;
    data['notes'] = this.notes;
    data['status'] = this.status;
    if (this.days != null) {
      data['days'] = this.days!.map((v) => v.toJson()).toList();
    }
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
  String? breed;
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
        this.breed,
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
    if (this.image != null) {
      data['image'] = this.image!.toJson();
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






