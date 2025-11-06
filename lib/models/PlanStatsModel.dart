class PlanStatsModel {
  final String? period;
  final String? since;
  final int? total;
  final int? totalUniqueUsers;
  final List<PlanData>? byPlan;

  PlanStatsModel({
    this.period,
    this.since,
    this.total,
    this.totalUniqueUsers,
    this.byPlan,
  });

  factory PlanStatsModel.fromJson(Map<String, dynamic> json) {
    return PlanStatsModel(
      period: json['period'],
      since: json['since'],
      total: json['total'],
      totalUniqueUsers: json['totalUniqueUsers'],
      byPlan: (json['byPlan'] as List?)
          ?.map((e) => PlanData.fromJson(e))
          .toList(),
    );
  }
}

class PlanData {
  final int? count;
  final String? plan;
  final int? uniqueUsers;

  PlanData({this.count, this.plan, this.uniqueUsers});

  factory PlanData.fromJson(Map<String, dynamic> json) {
    return PlanData(
      count: json['count'],
      plan: json['plan'],
      uniqueUsers: json['uniqueUsers'],
    );
  }
}
