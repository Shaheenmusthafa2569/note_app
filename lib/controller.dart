import 'package:get/state_manager.dart';
import 'package:intl/intl.dart';
import 'package:note_app/model.dart';

class NotesController extends GetxController {
  var notes = <Note>[].obs;
  //  final RxList<dynamic> _notes=[].obs;
  void addnotes(String title, String content) {
    notes.add(Note(title: title, content: content, createdAt: DateTime.now()));
  }
}
