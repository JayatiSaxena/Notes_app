import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/auth_service.dart';
import 'login_page.dart';


class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() =>
      _ProfilePageState();
}



class _ProfilePageState extends State<ProfilePage> {

  final SupabaseClient _supabase =
      Supabase.instance.client;


  String? fullName;

  String? email;

  bool isLoading = true;



  @override
  void initState() {
    super.initState();

    _loadProfile();
  }





  Future<void> _loadProfile() async {

    try {

      final user =
          _supabase.auth.currentUser;


      if (user == null) {
        return;
      }


      email = user.email;



      final response =
          await _supabase
              .from('profiles')
              .select()
              .eq(
                'id',
                user.id,
              )
              .single();



      setState(() {

        fullName =
            response['full_name'];

        isLoading = false;

      });



    } catch (e) {


      setState(() {

        isLoading = false;

      });

    }
  }






  Future<void> _logout() async {


    await AuthService.logout();


    if (!mounted) return;


    Navigator.pushAndRemoveUntil(

      context,

      MaterialPageRoute(

        builder: (_) =>
            const LoginPage(),

      ),

      (route) => false,

    );
  }







  @override
  Widget build(BuildContext context) {


    return Scaffold(

      backgroundColor:
          const Color(0xffF5F7FB),



      appBar: AppBar(

        title:
            const Text(
              'Profile',
            ),


        backgroundColor:
            Colors.transparent,


        elevation:
            0,


        surfaceTintColor:
            Colors.transparent,
      ),





      body:

          isLoading

              ? const Center(

                  child:
                      CircularProgressIndicator(),

                )


              : Padding(

                  padding:
                      const EdgeInsets.all(20),


                  child:
                      Column(

                    children: [



                      const SizedBox(
                        height: 30,
                      ),



                      CircleAvatar(

                        radius:
                            50,


                        backgroundColor:
                            Colors.deepPurple.shade100,


                        child:
                            const Icon(

                          Icons.person,

                          size:
                              55,

                          color:
                              Colors.deepPurple,

                        ),
                      ),




                      const SizedBox(
                        height: 25,
                      ),





                      Card(

                        elevation:
                            5,


                        shape:
                            RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius.circular(
                                20,
                              ),

                        ),



                        child:
                            Padding(

                          padding:
                              const EdgeInsets.all(
                                20,
                              ),


                          child:
                              Column(

                            children: [



                              Row(

                                children: [


                                  const Icon(
                                    Icons.person_outline,
                                  ),


                                  const SizedBox(
                                    width: 15,
                                  ),



                                  Expanded(

                                    child:
                                        Text(

                                      fullName ??
                                          'User',


                                      style:
                                          const TextStyle(

                                        fontSize:
                                            18,


                                        fontWeight:
                                            FontWeight.bold,

                                      ),
                                    ),
                                  ),
                                ],
                              ),




                              const Divider(
                                height: 35,
                              ),




                              Row(

                                children: [


                                  const Icon(
                                    Icons.email_outlined,
                                  ),


                                  const SizedBox(
                                    width: 15,
                                  ),



                                  Expanded(

                                    child:
                                        Text(

                                      email ??
                                          '',


                                      style:
                                          const TextStyle(

                                        fontSize:
                                            16,

                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),




                      const Spacer(),




                      SizedBox(

                        width:
                            double.infinity,


                        height:
                            55,


                        child:
                            ElevatedButton(

                          onPressed:
                              _logout,


                          style:
                              ElevatedButton.styleFrom(

                            backgroundColor:
                                Colors.red,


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
                              const Text(

                            'Logout',

                            style:
                                TextStyle(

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
    );
  }
}