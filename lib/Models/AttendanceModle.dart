class AttendanceModle{
  String? checkin;
  String? checkout;
  String ?name;
  String? month;
  String ?date;
  String? total_study;
  String? id;
  String? timestamp;
  AttendanceModle(this.checkin,this.checkout,this.name,this.month,this.date,this.total_study,this.id,this.timestamp);

  AttendanceModle.fromJson(Map<String, dynamic> json) {
    checkin=json['checkin'];
    checkout=json['checkout'];
    name=json['name'];
    month=json['month'];
    date=json['date'];
    total_study=json['total_study'];
    id=json['id'];
    timestamp=json['timestamp'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['checkin']=checkin;
    data['checkout']=checkout;
    data['name']=name;
    data['month']=month;
    data['date']=date;
    data['total_study']=total_study;
    data['id']=id;
    data['timestamp']=timestamp;
    return data;
  }


}