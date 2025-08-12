class Resume {
  String? name;
  String? phone;
  String? email;
  String? twitter;
  String? address;
  String? summary;
  List<String>? skills;
  List<Projects>? projects;

  Resume(
      {this.name,
        this.phone,
        this.email,
        this.twitter,
        this.address,
        this.summary,
        this.skills,
        this.projects});

  Resume.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    twitter = json['twitter'];
    address = json['address'];
    summary = json['summary'];
    skills = json['skills'].cast<String>();
    if (json['projects'] != null) {
      projects = <Projects>[];
      json['projects'].forEach((v) {
        projects!.add(new Projects.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['phone'] = this.phone;
    data['email'] = this.email;
    data['twitter'] = this.twitter;
    data['address'] = this.address;
    data['summary'] = this.summary;
    data['skills'] = this.skills;
    if (this.projects != null) {
      data['projects'] = this.projects!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Projects {
  String? title;
  String? description;
  String? startDate;
  String? endDate;

  Projects({this.title, this.description, this.startDate, this.endDate});

  Projects.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'];
    startDate = json['startDate'];
    endDate = json['endDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['description'] = this.description;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    return data;
  }
}
