import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/providers/api_provider.dart';
import 'package:weather_app/providers/navigation_provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ApiProvider>(context,listen: false);
        final navProvider = Provider.of<NavigationProvider>(context,listen: false);


    return Scaffold(
        body: SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 12.w,vertical: 12.h),
              child: const Text("SEARCH",style: TextStyle(fontSize: 30),),
            ),
            Padding(
              padding: EdgeInsets.only(top: 12.h, left: 12.w, right: 12.w,bottom: 12.h),
              child: TextField(
                controller: _controller,
                
                decoration: InputDecoration(
                    icon: GestureDetector(
                        onTap: () {
                          provider.updateText(_controller.text);
                          provider.performSearch();
                        },
                        child: const Icon(Icons.search)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r))),
              ),
            ),
            Consumer<ApiProvider>(
              builder: (context, value, child) {
                print("rebuild");
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: value.responseLength,
                  itemBuilder: (context, index) {
                    if (value.isSearchDataLoaded == true) {
                      final cities = value.searchLocations[index];
                      return GestureDetector(
                        onTap: () {
                          value.changeCity(cities.name);
                          navProvider.setSelectedIndex(0);
                        },
                        child: ListTile(
                          tileColor: Colors.transparent,
                          title: Text(cities.name),
                        ),
                      );
                    } else {
                      const Center(
                          child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("Loading, Please Wait......."),
                          CircularProgressIndicator(
                            color: Colors.blueGrey,
                          )
                        ],
                      ));
                    }
                  },
                );
              },
            )
          ],
        ),
      ),
    ));
  }
}
