import 'package:hive/hive.dart';
part 'todo_model.g.dart';

@HiveType(typeId: 0)
class TodoModel extends HiveObject {
  @HiveField(0)
  late String title;

  @HiveField(1)
  late String description;

  TodoModel({required this.title, required this.description});
}
