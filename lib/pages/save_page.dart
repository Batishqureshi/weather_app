import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather_app/providers/api_provider.dart';
import 'package:weather_app/providers/navigation_provider.dart';
import 'package:weather_app/providers/saved_provider.dart';

class SavePage extends StatelessWidget {
  const SavePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            child: const Text(
              "SAVED",
              style: TextStyle(fontSize: 30),
            ),
          ),
          Expanded(
            child: Consumer<SavedProvider>(
              builder: (context, savedProvider, child) {
                if (savedProvider.savedCities.isEmpty) {
                  return const Center(child: Text("Nothing to Show here"));
                } else {
                  return ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: savedProvider.savedCities.length,
                    itemBuilder: (context, index) {
                      String data = savedProvider.savedCities[index];
                      List<String> parts = data.split("|");
                      String city = parts[0];
                      String iconUrl = parts[1];
                      String region = parts[2];
                  
                      return Padding(
                        padding:  EdgeInsets.only(left: 8.w,right: 8.w,top: 8.h,bottom: 8.h),
                        child: Consumer<ApiProvider>(
                          builder: (context, value, child) {
                            final navProvider = Provider.of<NavigationProvider>(context);
                            
                            return Dismissible(
                              background: Container(color: Theme.of(context).disabledColor),
                              onDismissed: (direction) {
                                savedProvider.removeCity(city);
                              },
                              key: ValueKey<String>(data),
                              child: ListTile(
                              onTap: () {
                                value.changeCity(city);
                                navProvider.setSelectedIndex(0);
                              },
                              contentPadding:  const EdgeInsets.all(16),
                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r),),
                              title: Text(city,style: Theme.of(context).textTheme.bodyLarge,),
                              subtitle: Text(region,style: const TextStyle(fontSize: 20),),
                              
                                trailing: Image.network(iconUrl)),
                            );
                          },
                        ),

                      );
                    },
                  );
                }
              },
            ),
          )
        ],
      )),
    );
  }
}
