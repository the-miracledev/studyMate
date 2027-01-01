import 'package:flutter/material.dart';
import 'package:studymate/core/widgets/app_button.dart';
import 'package:studymate/features/timetable/presentation/class_form.dart';

class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        
        child: Padding(padding: EdgeInsets.all(10), child: Column(
          children: [
            AppButton(label: 'Add class', onTap: (){
              showModalBottomSheet(context: context, builder: (context) => ClassForm(

              ));
            })
          ],
        ),),
      ),
    );
  }
}
