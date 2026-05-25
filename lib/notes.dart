import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:note_app/controller.dart';
import 'package:note_app/model.dart';
import 'package:note_app/write.dart';

class Mynotespage extends StatelessWidget {
  Mynotespage({super.key});
  final NotesController getnotes = Get.put(NotesController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: SizedBox(
        width: 150,
        height: 65,
        child: FloatingActionButton(
          backgroundColor: const Color.fromARGB(255, 131, 117, 46),
          foregroundColor: Colors.black,

          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Mywritepage()),
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.edit, size: 25),
              SizedBox(width: 4),
              Text(
                "Add Note",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.black,
        title: Text(
          "Notes",
          style: GoogleFonts.notoSansOsmanya(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 50, 47, 32), Colors.black],
            begin: AlignmentGeometry.bottomEnd,
          ),
        ),
        child: Obx(
          () => ListView.builder(
            itemCount: getnotes.notes.length,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 33, 32, 25),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => ));
                  },
                  title: Text(
                    getnotes.notes[index].title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${getnotes.notes[index].createdAt.day}/${getnotes.notes[index].createdAt.month}/${getnotes.notes[index].createdAt.year} "
                        "${getnotes.notes[index].createdAt.hour}:${getnotes.notes[index].createdAt.minute}",
                      ),
                      Text(
                        getnotes.notes[index].content,
                        maxLines: 1,
                        style: TextStyle(color: Colors.white60, fontSize: 18),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
