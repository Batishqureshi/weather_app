import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather_app/providers/saved_provider.dart';

class SavePage extends StatelessWidget {
  const SavePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SingleChildScrollView(
        child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              child: Text("SAVED",style: TextStyle(fontSize: 30),),
            ),
            Consumer<SavedProvider>(
              builder: (context, value, child) {
                return ListView.builder(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                itemCount: value.savedCities.length,
                
                itemBuilder: (context, index) {
                  String data = value.savedCities[index];
                  List<String> parts = data.split("|");
                  String city = parts[0];
                  String iconUrl = parts[1];
                  return ListTile(
                    leading: Text(city),
                    trailing: Image.network(iconUrl)
                  );
              },);
              },
              
            )
                    ],
                  )),
      ),
    );
  }
}
