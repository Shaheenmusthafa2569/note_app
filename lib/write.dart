import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:note_app/controller.dart';
import 'package:note_app/notes.dart';

class Mywritepage extends StatelessWidget {
  // Mywritepage({super.key});
  final notesController = Get.put(NotesController());
  final titlecontroller = TextEditingController();
  final contentcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Mynotespage()),
                );
              },
              child: Icon(
                Icons.arrow_back_ios,
                color: const Color.fromARGB(255, 131, 117, 46),
              ),
            ),
            Text(
              "Notes",
              style: GoogleFonts.notoSansOsmanya(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),

        backgroundColor: Colors.black,
        actions: [
          GestureDetector(
            onTap: () {
              
              notesController.addnotes(
                titlecontroller.text,
                contentcontroller.text,
              );
              Get.back();
            },
            child: Text(
              "Save",

              style: GoogleFonts.notoSansOsmanya(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
              
            ),
          ),SizedBox(width: 20,)
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 50, 47, 32), Colors.black],
            begin: AlignmentGeometry.bottomEnd,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(28.0),
          child: Column(
            children: [
              TextField(
                controller: titlecontroller,
                decoration: InputDecoration(
                  hintText: "Title",
                  hintStyle: TextStyle(fontSize: 30),

                  border: InputBorder.none,
                ),
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              // SizedBox(height: ),
              Flexible(
                child: TextField(
                  controller: contentcontroller,
                  keyboardType: TextInputType.multiline,
                  textInputAction: TextInputAction.newline,
                  maxLines: null,expands: true,
                  decoration: InputDecoration(
                    hintText: "type your note here..",
                    hintStyle: TextStyle(fontSize: 20),
                    border: InputBorder.none,
                    
                  ),
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
