class AdminDashboardModel {
  Users? users;
  Pets? pets;
  Subscriptions? subscriptions;
  WalkingRequests? walkingRequests;

  AdminDashboardModel(
      {this.users, this.pets, this.subscriptions, this.walkingRequests});

  AdminDashboardModel.fromJson(Map<String, dynamic> json) {
    users = json['users'] != null ? new Users.fromJson(json['users']) : null;
    pets = json['pets'] != null ? new Pets.fromJson(json['pets']) : null;
    subscriptions = json['subscriptions'] != null
        ? new Subscriptions.fromJson(json['subscriptions'])
        : null;
    walkingRequests = json['walkingRequests'] != null
        ? new WalkingRequests.fromJson(json['walkingRequests'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.users != null) {
      data['users'] = this.users!.toJson();
    }
    if (this.pets != null) {
      data['pets'] = this.pets!.toJson();
    }
    if (this.subscriptions != null) {
      data['subscriptions'] = this.subscriptions!.toJson();
    }
    if (this.walkingRequests != null) {
      data['walkingRequests'] = this.walkingRequests!.toJson();
    }
    return data;
  }
}

class Users {
  int? total;
  ByRole? byRole;
  List<Recent>? recent;

  Users({this.total, this.byRole, this.recent});

  Users.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    byRole =
    json['byRole'] != null ? new ByRole.fromJson(json['byRole']) : null;
    if (json['recent'] != null) {
      recent = <Recent>[];
      json['recent'].forEach((v) {
        recent!.add(new Recent.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    if (this.byRole != null) {
      data['byRole'] = this.byRole!.toJson();
    }
    if (this.recent != null) {
      data['recent'] = this.recent!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ByRole {
  int? admin;
  int? driver;
  int? user;

  ByRole({this.admin, this.driver, this.user});

  ByRole.fromJson(Map<String, dynamic> json) {
    admin = json['admin'];
    driver = json['driver'];
    user = json['user'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['admin'] = this.admin;
    data['driver'] = this.driver;
    data['user'] = this.user;
    return data;
  }
}

class Recent {
  String? sId;
  String? name;
  String? email;
  String? role;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  int? iV;
  ImageObj? image;
  String? address;
  String? contact;

  Recent(
      {this.sId,
        this.name,
        this.email,
        this.role,
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.image,
        this.address,
        this.contact});

  Recent.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    role = json['role'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    image = json['image'] != null ? new ImageObj.fromJson(json['image']) : null;
    address = json['address'];
    contact = json['contact'];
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
    if (this.image != null) {
      data['image'] = this.image!.toJson();
    }
    data['address'] = this.address;
    data['contact'] = this.contact;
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

class Pets {
  int? total;

  Pets({this.total});

  Pets.fromJson(Map<String, dynamic> json) {
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    return data;
  }
}

class Subscriptions {
  int? active;

  Subscriptions({this.active});

  Subscriptions.fromJson(Map<String, dynamic> json) {
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['active'] = this.active;
    return data;
  }
}

class WalkingRequests {
  int? total;
  ByStatus? byStatus;

  WalkingRequests({this.total, this.byStatus});

  WalkingRequests.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    byStatus = json['byStatus'] != null
        ? new ByStatus.fromJson(json['byStatus'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    if (this.byStatus != null) {
      data['byStatus'] = this.byStatus!.toJson();
    }
    return data;
  }
}

class ByStatus {
  int? requested;
  int? approved;
  int? assigned;
  int? completed;

  ByStatus({this.requested, this.approved, this.assigned, this.completed});

  ByStatus.fromJson(Map<String, dynamic> json) {
    requested = json['requested'];
    approved = json['approved'];
    assigned = json['assigned'];
    completed = json['completed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['requested'] = this.requested;
    data['approved'] = this.approved;
    data['assigned'] = this.assigned;
    data['completed'] = this.completed;
    return data;
  }
}