import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _mySalary = '';
  String _myName = '';
  final _nameCon = TextEditingController();
  final _salaryCon = TextEditingController();
  @override
  void initState() {
    super.initState();
    _nameCon.addListener(_updateText);
    _salaryCon.addListener(_updateText);
  }

  void _updateText() {
  setState(() {
    _myName = _nameCon.text;
    _mySalary = _salaryCon.text;
  });
}


  // void _updateSalary(val) {
  //   setState(() {
  //     _mySalary = val;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("REGISTOR"),
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextFormField(
              controller: _nameCon,
              // onChanged: (val) {
              //   _updateSalary(val);
              // },
              decoration: InputDecoration(
                labelText: 'Input Name',
                prefixIcon: Icon(Icons.abc_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            TextFormField(
              controller: _salaryCon,
              decoration: InputDecoration(
                labelText: 'Input Salary',
                prefixIcon: Icon(Icons.abc_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            myBtn(context),
            SizedBox(height: 20),
            Text("ชื่อ  = ${_nameCon.text}"),
            Text("เงืนเดือน  = ${_salaryCon.text}"),
          ],
        ),
      ),
    );
  }

  ElevatedButton myBtn(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        //Navigator.pop(context);
        AlertDialog alert = AlertDialog(title: Text("ยืนยันสำเร็จ"));
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return alert;
          },
        );
      },
      child: const Text("SUBMIT", style: TextStyle(fontSize: 30)),
      style: ElevatedButton.styleFrom(fixedSize: Size(300, 80)),
    );
  }
}
