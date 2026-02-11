import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(TestApp());
}

class TestApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyTextField(hint:"Email adresinizi girin.."),
            MyTextField(hint:"Şifrenizi girin..."),
            MyButton(
              text: "Giriş Yap",
              onPressed: () => debugPrint("Giriş tıklandı"),
            ),
            MyButton(
              text: "Kayıt Ol",
              onPressed: () => debugPrint("Kayıt tıklandı"),
            ),
          ],
        ),
      ),
    );
  }
}

class MyTextField extends StatelessWidget {
  final String hint;

  const MyTextField({
    super.key,
    this.hint="",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      child:SizedBox(
        width: double.infinity,
        child:TextField(decoration:InputDecoration(
          hintText:hint
        ),)
        )
    );
  }
}

class MyButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const MyButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      child: SizedBox(
        width: double.infinity,
        child: TextButton(
          onPressed: onPressed,
          style: ButtonStyle(
            padding: MaterialStateProperty.all(
              EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            ),
            backgroundColor: MaterialStateProperty.all(Colors.deepOrangeAccent),
          ),
          child: Text(text, style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
