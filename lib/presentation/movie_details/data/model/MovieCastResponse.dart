/// status : "ok"
/// status_message : "Query was successful"
/// data : {"parental_guide_count":1,"parental_guides":[{"type":"Info","parental_guide_text":"Parental Guide for all the movies will be republished soon. Thank you for understanding!"}]}
/// @meta : {"server_time":1751651403,"server_timezone":"CET","api_version":2,"execution_time":"0 ms"}

class MovieCastResponse {
  MovieCastResponse({
      this.status, 
      this.statusMessage, 
      this.data, 
    });

  MovieCastResponse.fromJson(dynamic json) {
    status = json['status'];
    statusMessage = json['status_message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;

  }
  String? status;
  String? statusMessage;
  Data? data;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['status_message'] = statusMessage;
    if (data != null) {
      map['data'] = data?.toJson();
    }

    return map;
  }

}

/// server_time : 1751651403
/// server_timezone : "CET"
/// api_version : 2
/// execution_time : "0 ms"





/// parental_guide_count : 1
/// parental_guides : [{"type":"Info","parental_guide_text":"Parental Guide for all the movies will be republished soon. Thank you for understanding!"}]

class Data {
  Data({
      this.parentalGuideCount, 
      this.parentalGuides,});

  Data.fromJson(dynamic json) {
    parentalGuideCount = json['parental_guide_count'];
    if (json['parental_guides'] != null) {
      parentalGuides = [];
      json['parental_guides'].forEach((v) {
        parentalGuides?.add(ParentalGuides.fromJson(v));
      });
    }
  }
  int? parentalGuideCount;
  List<ParentalGuides>? parentalGuides;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['parental_guide_count'] = parentalGuideCount;
    if (parentalGuides != null) {
      map['parental_guides'] = parentalGuides?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// type : "Info"
/// parental_guide_text : "Parental Guide for all the movies will be republished soon. Thank you for understanding!"

class ParentalGuides {
  ParentalGuides({
      this.type, 
      this.parentalGuideText,});

  ParentalGuides.fromJson(dynamic json) {
    type = json['type'];
    parentalGuideText = json['parental_guide_text'];
  }
  String? type;
  String? parentalGuideText;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['type'] = type;
    map['parental_guide_text'] = parentalGuideText;
    return map;
  }

}