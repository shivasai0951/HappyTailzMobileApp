class plan_model {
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

  plan_model(
      {this.sId,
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

  plan_model.fromJson(Map<String, dynamic> json) {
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