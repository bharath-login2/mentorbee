import 'dart:convert';

class FeedbackListModel {
  bool? status;
  String? message;
  List<FeedbackItem>? data;

  FeedbackListModel({this.status, this.message, this.data});

  factory FeedbackListModel.fromRawJson(String str) =>
      FeedbackListModel.fromJson(json.decode(str));

  factory FeedbackListModel.fromJson(Map<String, dynamic> json) =>
      FeedbackListModel(
        status: json["status"] is bool ? json["status"] : true,
        message: json["message"]?.toString() ?? "",
        data: json["data"] != null
            ? List<FeedbackItem>.from(
                json["data"].map((x) => FeedbackItem.fromJson(x)))
            : [],
      );
}

class FeedbackItem {
  String id;
  String feedbackName;

  FeedbackItem({
    required this.id,
    required this.feedbackName,
  });

  factory FeedbackItem.fromJson(Map<String, dynamic> json) => FeedbackItem(
        id: json["id"]?.toString() ?? json["feedback_id"]?.toString() ?? "",
        feedbackName: json["feedback_name"]?.toString() ??
            json["name"]?.toString() ??
            "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "feedback_name": feedbackName,
      };
}
