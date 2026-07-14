import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/note_service.dart';


class AddEditNotePage extends StatefulWidget {

  final Note? note;

  const AddEditNotePage({
    super.key,
    this.note,
  });


  @override
  State<AddEditNotePage> createState() =>
      _AddEditNotePageState();
}



class _AddEditNotePageState
    extends State<AddEditNotePage> {


  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();


  final TextEditingController _titleController =
      TextEditingController();


  final TextEditingController _contentController =
      TextEditingController();



  bool _isLoading = false;



  bool get isEditing =>
      widget.note != null;



  @override
  void initState() {
    super.initState();


    if (isEditing) {

      _titleController.text =
          widget.note!.title;


      _contentController.text =
          widget.note!.content;
    }
  }




  @override
  void dispose() {

    _titleController.dispose();

    _contentController.dispose();

    super.dispose();
  }





  Future<void> _saveNote() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }


    setState(() {
      _isLoading = true;
    });



    try {

      if (isEditing) {


        await NoteService.updateNote(
          id: widget.note!.id,
          title:
              _titleController.text.trim(),
          content:
              _contentController.text.trim(),
        );


      } else {


        await NoteService.addNote(
          title:
              _titleController.text.trim(),
          content:
              _contentController.text.trim(),
        );

      }



      if (!mounted) return;


      Navigator.pop(context, true);



    } catch (e) {


      if (!mounted) return;


      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(
            e.toString()
                .replaceFirst(
                  'Exception: ',
                  '',
                ),
          ),

          backgroundColor:
              Colors.red,
        ),
      );

    }



    if (!mounted) return;


    setState(() {
      _isLoading = false;
    });
  }





  String? _validateTitle(
    String? value,
  ) {

    if (value == null ||
        value.trim().isEmpty) {

      return 'Title is required';
    }


    return null;
  }





  String? _validateContent(
    String? value,
  ) {

    if (value == null ||
        value.trim().isEmpty) {

      return 'Content is required';
    }


    return null;
  }






  @override
  Widget build(BuildContext context) {


    return Scaffold(

      backgroundColor:
          const Color(0xffF5F7FB),


      appBar: AppBar(

        title: Text(
          isEditing
              ? 'Edit Note'
              : 'New Note',
        ),


        backgroundColor:
            Colors.transparent,


        elevation: 0,


        surfaceTintColor:
            Colors.transparent,
      ),




      body: SafeArea(

        child: SingleChildScrollView(

          padding:
              const EdgeInsets.all(20),


          child: Form(

            key: _formKey,


            child: Column(

              children: [


                TextFormField(

                  controller:
                      _titleController,


                  validator:
                      _validateTitle,


                  decoration:
                      InputDecoration(

                    labelText:
                        'Title',


                    prefixIcon:
                        const Icon(
                          Icons.title,
                        ),


                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                            15,
                          ),
                    ),
                  ),
                ),



                const SizedBox(
                  height: 20,
                ),




                TextFormField(

                  controller:
                      _contentController,


                  validator:
                      _validateContent,


                  maxLines: 10,


                  decoration:
                      InputDecoration(

                    labelText:
                        'Write your note...',


                    alignLabelWithHint:
                        true,


                    prefixIcon:
                        const Padding(

                      padding:
                          EdgeInsets.only(
                            bottom: 160,
                          ),

                      child:
                          Icon(
                            Icons.notes,
                          ),
                    ),


                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                            15,
                          ),
                    ),
                  ),
                ),



                const SizedBox(
                  height: 30,
                ),



                SizedBox(

                  width:
                      double.infinity,


                  height:
                      55,


                  child:
                      ElevatedButton(


                    onPressed:
                        _isLoading
                            ? null
                            : _saveNote,


                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          Colors.deepPurple,


                      foregroundColor:
                          Colors.white,


                      shape:
                          RoundedRectangleBorder(

                        borderRadius:
                            BorderRadius.circular(
                              14,
                            ),
                      ),
                    ),



                    child:
                        _isLoading

                            ? const SizedBox(

                                width: 22,

                                height: 22,

                                child:
                                    CircularProgressIndicator(

                                  strokeWidth:
                                      2,

                                  color:
                                      Colors.white,
                                ),
                              )


                            : Text(

                                isEditing
                                    ? 'Update Note'
                                    : 'Save Note',


                                style:
                                    const TextStyle(

                                  fontSize:
                                      18,


                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}