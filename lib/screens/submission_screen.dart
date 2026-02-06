import 'package:crypto_tracker/screens/home_screen.dart';
import 'package:crypto_tracker/widgets/custom_widger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:crypto_tracker/bloc/crypto_bloc.dart';
import 'package:crypto_tracker/bloc/crypto_event.dart';
import 'package:crypto_tracker/bloc/crypto_state.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _FormScreenState createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Submit Form"),
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [
          Colors.red,
          Color.fromARGB(255, 188, 51, 42),
          Color.fromARGB(255, 122, 33, 27),
          Color.fromARGB(255, 70, 19, 15),
          Colors.black,
          Colors.black,
          Colors.black
        ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocConsumer<CryptoBloc, CryptoState>(
            listener: (context, state) {
              if (state is FormSubmittedSuccess) {
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => HomeScreen()));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Email sent successfully!"),
                  ),
                );
                _nameController.clear();
                _emailController.clear();
                _messageController.clear();
              } else if (state is FormSubmittedFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.error),
                  ),
                );
              }
            },
            builder: (context, state) {
              return Center(
                child: Card(
                  shadowColor: Colors.black,
                  color: const Color.fromARGB(48, 255, 255, 255),
                  child: SizedBox(
                    height: 400,
                    width: 350,
                    child: Form(
                      key: _formKey,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 30),
                        child: Column(
                          children: [
                            const Text(
                              "Form",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22),
                            ),
                            const SizedBox(height: 10),
                            const SizedBox(height: 15),
                            CustomTextField(
                              controller: _nameController,
                              label: "Name",
                              validator: (value) =>
                                  value!.isEmpty ? "Name is required" : null,
                            ),
                            const SizedBox(height: 15),
                            CustomTextField(
                              controller: _messageController,
                              label: "Phone Number",
                              validator: (value) =>
                                  value!.isEmpty ? "Class is required" : null,
                            ),
                            const SizedBox(height: 15),
                            CustomTextField(
                              controller: _emailController,
                              label: "Email",
                              validator: (value) {
                                if (value!.isEmpty) return "Email is required";
                                if (!RegExp(
                                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
                                    .hasMatch(value)) {
                                  return "Enter a valid email";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 25),
                            Row(
                              children: [
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color.fromARGB(99, 255, 255, 255),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    minimumSize: const Size(150, 45),
                                  ),
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("Cancel",
                                      style: TextStyle(color: Colors.white)),
                                ),
                                const SizedBox(width: 10),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color.fromARGB(255, 136, 37, 30),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    minimumSize: const Size(150, 45),
                                  ),
                                  onPressed: () {
                                    BlocProvider.of<CryptoBloc>(context).add(
                                      SubmissionForm(
                                        name: _nameController.text,
                                        email: _emailController.text,
                                        message: _messageController.text,
                                      ),
                                    );
                                  },
                                  child: const Text("Submit",
                                      style: TextStyle(color: Colors.white)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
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
