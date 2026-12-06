import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  void showAlertDialog(){

    showDialog(
        barrierDismissible: false,//onk somoy apps  a user key must update korai tokon use kori false ata ..
        context: context, builder: (context)=>AlertDialog(
      // backgroundColor: Colors.blue,
      title: Text('This is title'),
      content: Text('Are you sure...?'),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text('Cancle')),
        ElevatedButton(onPressed: (){}, child: Text('Submit'))
      ],
    ));


  }

  void showAlertDialogWithIcon(){

    showDialog(
        barrierDismissible: false,
        context: context, builder: (context)=>AlertDialog(
      // backgroundColor: Colors.blue,
      title: Text('Installation block'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.warning,color: Colors.red, size: 40,),
              SizedBox(width: 5,),
              Text('Warring')
            ],
          ),

          SizedBox(height: 10,),
          Text('Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec',
            style: TextStyle(color: Colors.grey),
          )
        ],
      ),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text('Cancle')),
        ElevatedButton(onPressed: (){}, child: Text('Submit'))
      ],
    ));


  }

  void showSimpleDialog(){
    showDialog(context: context, builder:(context)=> SimpleDialog(
      title: Text('Single dialog'),
      children: [
        SimpleDialogOption(
          child: Text('Option-1'),
        ),

        SimpleDialogOption(
          child: TextField(),
        )
      ],
    ));
  }

  void showBottomSheet(){
    showModalBottomSheet(context: context, builder: (context)=>Container(
      child: Column(
        mainAxisSize: MainAxisSize.min,//ata deyay ekon ar extra jayga kaibo na ..
        children: [
          Text('Chose Option',style: TextStyle(
              fontSize: 18
          ),),

          ListTile(
            title: Text('Option-1'),
          ),
          ListTile(
            title: Text('Option-1'),
          ),
          ListTile(
            title: Text('Option-1'),
          ),
        ],
      ),
    ));
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dialog'),
        backgroundColor: Colors.deepOrange,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              showAlertDialog();

            }, child: Text('Alert Dialog')),
            ElevatedButton(onPressed: (){
              showAlertDialogWithIcon();

            }, child: Text('Alert Dialog with Icon')),
            ElevatedButton(onPressed: (){
              showSimpleDialog();

            }, child: Text('Simple Dialog')),
            ElevatedButton(onPressed: (){
              showBottomSheet();

            }, child: Text('Bottom sheet'))
          ],
        ),
      ),
    );
  }
}
