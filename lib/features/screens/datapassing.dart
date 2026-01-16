import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/models/menu_model.dart';

class Datapassing extends StatefulWidget {
  final MenuModel screen;
  const Datapassing({super.key,required this.screen});

  @override
  State<Datapassing> createState() => _DatapassingState();
}

class _DatapassingState extends State<Datapassing> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             SizedBox(height: 10,),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              
                              Navigator.pop(context);
                            },
                            child: Icon(Icons.arrow_back_ios,size: 30,color:AppColors.orenge,)),
                             SizedBox(width:MediaQuery.of(context).size.width*0.25,),
                            Center(
                              child: Text(widget.screen.item_name.toString(),style: TextStyle(
                                fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.text
                              ),),
                            )
                        ],
                      ),
        
                      SizedBox(height: 20,),
        
                      Container(
                        height: 270,
                        width: double.infinity,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image:NetworkImage(widget.screen.photo.toString()),fit: BoxFit.fill)),
                      ),
        
                      SizedBox(height: 20,),
                      Text(widget.screen.item_name,style: TextStyle(
                        fontSize: 20,fontWeight: FontWeight.w500,color: AppColors.text
                      ),),
                      SizedBox(height: 20,),
        
                      Text(widget.screen.details,style: TextStyle(fontSize: 15,color: AppColors.grey,fontWeight: FontWeight.w400),),
        
         SizedBox(height: 20,),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text('Price',style: TextStyle(color: AppColors.text,fontSize:16,fontWeight: FontWeight.w600 ),),
                Row(
                  children: [
                    Image.asset('asetimage/paid.png',height: 20,width: 20),
                    Text(widget.screen.rs,style: TextStyle(fontSize: 15.95,fontWeight: FontWeight.w700,color: AppColors.text),)
                  ],
                ),
          
              ]
          ),
          SizedBox(height: 20,),

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 50,
                width: MediaQuery.of(context).size.width*0.40,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),color: AppColors.white),
                child: Center(
                  child: Text('Add to Cart',style: TextStyle(
                    fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.text,
                  ),),
                ),
              ),

              Container(
                height: 50,
                width: MediaQuery.of(context).size.width*0.40,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),color: AppColors.orenge),
                child: Center(
                  child: Text('Order now',style: TextStyle(
                    fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.white,
                  ),),
                ),
              ),
            ],
          )
  ]
  )
          )
    );
  }
}