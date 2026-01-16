import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';

class OfferScreen extends StatefulWidget {
  const OfferScreen({super.key});

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             SizedBox(height: 10,),
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back_ios,size: 30,color:AppColors.orenge,)),
                           SizedBox(width: 20,),
                          Text('Offer Details',style: TextStyle(
                            fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.text
                          ),)
                      ],
                    ),

                    Image.asset('asetimage/offer_pic.png',height:MediaQuery.of(context).size.height*0.4, width: 346,),

                    Text('Use this code and get 40% off\n              on any Order',style: TextStyle(
                      fontSize: 16,fontWeight: FontWeight.w500,color:AppColors.grey
                    ),),

                    Text('Special  Promotion on your first order',style: TextStyle(
                      fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.grey
                    ),),

                    Text('*Offer End in 5 Days',style: TextStyle(
                      fontSize: 12,fontWeight: FontWeight.w500,color: AppColors.grey
                    ),),
                    SizedBox(height: MediaQuery.of(context).size.height*0.2,),

                     Container(
                  height: 49,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.orenge,
                  ),
                  child: Center(
                    child: Text(
                      'Done',
                      style: TextStyle(
                        color: AppColors.bgcolor,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height*0.1,)

                    
          ],
        ),
      ),
    );
  }
}