class ExerciseModel {
  String? exercise_id;
  String? title;
  String? description;
  List<ExerciseItem>? exercise_items;

  ExerciseModel({
    this.exercise_id,
    this.title,
    this.description,
    this.exercise_items,
  });

  Map<String, dynamic> toJson() {
    return {
      'exercise_id': exercise_id,
      'title': title,
      'description': description,
      'exercise_items': exercise_items?.map((item) => item.toJson()).toList(),
    };
  }

  factory ExerciseModel.fromJson(Map<String, dynamic> json) {
    return ExerciseModel(
      exercise_id: json['exercise_id'],
      title: json['title'],
      description: json['description'],
      exercise_items: (json['exercise_items'] as List<dynamic>?)
          ?.map((item) => ExerciseItem.fromJson(item))
          .toList(),
    );
  }
}

class ExerciseItem {
  String? item_id;
  String? title;
  String? image_url;
  String? video_url;
  int? duration;
  int? calories_burn;

  ExerciseItem({
    this.item_id,
    this.title,
    this.image_url,
    this.video_url,
    this.duration,
    this.calories_burn,
  });

  Map<String, dynamic> toJson() {
    return {
      'item_id': item_id,
      'title': title,
      'image_url': image_url,
      'video_url': video_url,
      'duration': duration,
      'calories_burn': calories_burn,
    };
  }

  factory ExerciseItem.fromJson(Map<String, dynamic> json) {
    return ExerciseItem(
      item_id: json['item_id'],
      title: json['title'],
      image_url: json['image_url'],
      video_url: json['video_url'],
      duration: json['duration'],
      calories_burn: json['calories_burn'],
    );
  }
}
