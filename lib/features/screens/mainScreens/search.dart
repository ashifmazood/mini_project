import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/models/menu_model.dart';

class SearchBarScreen extends StatefulWidget {
  const SearchBarScreen({super.key});

  @override
  State<SearchBarScreen> createState() => _SearchBarScreenState();
}

class _SearchBarScreenState extends State<SearchBarScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Search',style: TextStyle(
                fontSize: 24,fontWeight: FontWeight.w700
              ),),
          
               TextFormField(
                    decoration: InputDecoration(
                      hintText: "search for your favourite, food",
                      hintStyle: TextStyle(color: AppColors.grey),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none
                      ),
                      enabled: true,
                      focusColor: AppColors.grey,
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20),borderSide: BorderSide.none),
                      fillColor: Colors.grey.shade200,
                      filled: true,
                      prefixIcon: Icon(Icons.search, color: AppColors.text),
                      
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.mic_none_outlined, color: AppColors.text),
                          Icon(Icons.tune,color: AppColors.text,),
                          SizedBox(width: 10,)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Recent Search',style: TextStyle(color: AppColors.text,fontSize: 16,fontWeight: FontWeight.w600),),
                      Text('Clear all',style: TextStyle(
                        color: AppColors.orenge,fontSize: 14,fontWeight: FontWeight.w600
                      ),)
                    ],
                  ),
                  SizedBox(height: 15,),
                 SizedBox(
                  height: 200,
                   child: ListView.separated(
                    itemCount: 10,
                    physics: AlwaysScrollableScrollPhysics(),
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                   
                    itemBuilder: (context, index) {
                      return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset('asetimage/repeat.png',height: 25,width: 25,),
                        SizedBox(width: 10,),
                        Text('Kabeb',style: TextStyle(
                          fontSize: 14,color: AppColors.grey,fontWeight: FontWeight.w500
                        ),),
                        SizedBox(
                          width:200
                          
                        ),
                        Icon(Icons.close,color: AppColors.text,)
                      ],
                     );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 15,);
                    },
                      
                   ),
                 ),
                 SizedBox(height: 10,),
                 Text('Top Categories',style: TextStyle(
                  color: AppColors.text,fontSize: 16,fontWeight: FontWeight.w700
                 ),),
                    SizedBox(height: 10,),
                   SizedBox(
                  height: 200,
                  child: ListView.separated(
                    itemCount:3,
                    physics: AlwaysScrollableScrollPhysics(),
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final data = menu_data[index];
                      return SizedBox(
                        height: 175,
                        child: Column(
                          children: [
                            Container(
                              height: 97,
                              width: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: AppColors.grey,
                                image: DecorationImage(
                                  image: AssetImage(data.photo),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Center(
                              child: Container(
                                height: 30,
                                width: 90,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.grey.shade200,
                                ),
                                child: Center(
                                  child: Text(
                                    data.item_type,
                                    style: TextStyle(
                                      color: AppColors.grey,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w100,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 15,);
                    },
                  ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}