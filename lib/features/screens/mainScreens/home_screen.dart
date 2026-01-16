import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/bottom_navigation.dart/tap_bar.dart';
import 'package:mini_project/features/models/menu_model.dart';
import 'package:mini_project/features/screens/datapassing.dart';
import 'package:mini_project/features/screens/offer_screen.dart';
import 'package:mini_project/features/screens/order1_activite.dart';
import 'package:mini_project/features/screens/settings_screen.dart';
import 'package:mini_project/features/screens/suport.dart';
import 'package:mini_project/features/screens/terms&conditions.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      appBar: AppBar(
        backgroundColor: AppColors.bgcolor,
        actions: [
          CircleAvatar(
            radius: 15,
            backgroundColor: AppColors.grey,
            child: Icon(Icons.person, color: AppColors.bgcolor, size: 30),
          ),
          SizedBox(width: 10,),
          Image.asset('asetimage/notification.png', height: 30, width: 30),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            DrawerHeader(
              decoration: BoxDecoration(color: AppColors.bgcolor),
              child: Column(
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.close,color: AppColors.orenge,))
                    ],
                  ),

                  Center(child: CircleAvatar(radius: 30,child: Icon(Icons.person_2_outlined),)),
                  Center(child: Text('User Name',style: TextStyle(fontSize: 16,color: AppColors.text,fontWeight: FontWeight.w500),)),
                  Center(child: Text('Username123@gmail.com',style: TextStyle(fontSize:14,color: AppColors.grey,fontWeight: FontWeight.w400 ),))
                ],
              ),
              ),

              ListTile(
                leading: Icon(Icons.person_2_outlined,color: AppColors.grey,),
                title: Text('Profile',style: TextStyle(color: AppColors.grey,fontSize:14,
                fontWeight: FontWeight.w600
                 ),),
              ),

              ListTile(
                leading: Icon(Icons.add_location_alt_outlined,color: AppColors.grey,),
                title: Text('Adress',style: TextStyle(color: AppColors.grey,fontSize:14,
                fontWeight: FontWeight.w600
                 ),),
              ),

              ListTile(
                leading:Image.asset('asetimage/notification.png', height: 25, width: 25),
                title: Text('Notification',style: TextStyle(color: AppColors.grey,fontSize:14,
                fontWeight: FontWeight.w600
                 ),),
              ),

              ListTile(
                leading: Icon(Icons.attach_money,color: AppColors.grey,),
                title: Text('Payment',style: TextStyle(color: AppColors.grey,fontSize:14,
                fontWeight: FontWeight.w600
                 ),),
              ),

              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => TapBarScreen(),));
                },
                child: ListTile(
                  leading: Icon(Icons.add_shopping_cart,color: AppColors.grey,),
                  title: Text('Order',style: TextStyle(color: AppColors.grey,fontSize:14,
                  fontWeight: FontWeight.w600
                 ),),
                ),
              ),

              ListTile(
                leading: Icon(Icons.favorite_border,color: AppColors.grey,),
                title: Text('Favorite',style: TextStyle(color: AppColors.grey,fontSize:14,
                fontWeight: FontWeight.w600
                 ),),
              ),

              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => OfferScreen(),));
                },
                child: ListTile(
                  leading: Image.asset('asetimage/hammenu.png',height: 25,width: 25,),
                  title: Text('Offer',style: TextStyle(color: AppColors.grey,fontSize:14,
                  fontWeight: FontWeight.w600
                   ),),
                ),
              ),

              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Suport(),));
                },
                child: ListTile(
                  leading: Icon(Icons.info_outline,color: AppColors.grey,),
                  title: Text('Support',style: TextStyle(color: AppColors.grey,fontSize:14,
                  fontWeight: FontWeight.w600
                   ),),
                ),
              ),

              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsScreen(),));
                },
                child: ListTile(
                  leading: Image.asset('asetimage/settings_icon.png',height: 25,width: 25,),
                  title: Text('Settings',style: TextStyle(color: AppColors.grey,fontSize:14,
                  fontWeight: FontWeight.w600
                   ),),
                ),
              ),

              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder:(context) => TermsAndCon(),));
                },
                child: ListTile(
                  leading:Image.asset('asetimage/trems_and_conditions.png',height: 25,width: 25,),
                  title: Text('Terms \$ Conditions',style: TextStyle(color: AppColors.grey,fontSize:14,
                  fontWeight: FontWeight.w600
                   ),),
                ),
              ),

              ListTile(
                leading: Image.asset('asetimage/logout.png',height: 25,width: 25,),
                title: Text('Logout',style: TextStyle(color: AppColors.grey,fontSize:14,
                fontWeight: FontWeight.w600
                 ),),
              ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
        
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Good Morning ,User',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.grey,
                  fontSize: 20,
                ),
                textAlign: TextAlign.start,
              ),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'search for your favourite, food',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none
                  ),
                  enabled: true,
                  focusColor: AppColors.grey,
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20),borderSide: BorderSide.none),
                  fillColor: Colors.grey.shade300,
                  filled: true,
                  prefixIcon: Icon(Icons.search, color: AppColors.text),
                  suffixIcon: Icon(Icons.mic_none_outlined, color: AppColors.text),
                ),
              ),
              SizedBox(height: 30),
        
              Container(
                height: 153,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.orenge,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            'Get up to\n20% off on\nAll food Orders',
                            style: TextStyle(
                              color: AppColors.bgcolor,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Container(
                            height: 40,
                            width: 151,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.white,
                            ),
                            child: Center(
                              child: Text(
                                'Order now',
                                style: TextStyle(
                                  color: AppColors.orenge,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Image.asset(
                      'asetimage/ice_cream.png',
                      width: 151,
                      height: 153,
                      
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Categories',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'see all',
                    style: TextStyle(
                      color: AppColors.grey,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              SizedBox(
                height: 200,
                child: ListView.separated(
                  itemCount: 3,
                  physics: AlwaysScrollableScrollPhysics(),
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final data=menu_data[index];
                    return SizedBox(
                      height: 168,
                      child: Column(
                        children: [
                          Container(
                            height: 124,
                            width: 124,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: AppColors.grey,
                              image: DecorationImage(
                                image: NetworkImage(
                                  data.photo.toString(),
                                ),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Center(
                            child: Container(
                              height: 37,
                              width: 89,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.grey.shade200,
                              ),
                              child: Center(
                                child: Text(
                                  data.item_type,
                                  style: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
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
                    return SizedBox(width: 10);
                  },
                ),
              ),
        SizedBox(height: 10,),
              Text(
                'New Launch',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 20,),
              ListView.separated(
                itemCount: 3,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                
                itemBuilder: (context, index) {
                  final data =menu_data[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Datapassing(screen:data),));
                    },
                    child: Container(
                      height: 270,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: AppColors.grey,
                        image: DecorationImage(image: NetworkImage(data.photo.toString()),
                        fit: BoxFit.fill
                        )
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 10);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
