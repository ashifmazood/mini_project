import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/address_screen.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  int Quantity = 1;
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
            Text('My Cart',style: TextStyle(fontSize: 24,fontWeight: FontWeight.w600,color: AppColors.text),),
            Text('Selected items',style: TextStyle(
              fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.grey
            ),),
            SizedBox(height: 10,),
            Container(
              height:287 ,
              width: MediaQuery.of(context).size.width*0.45,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),
              color: AppColors.bgcolor,
              boxShadow: [
                BoxShadow(
                  color:Colors.black38,
                  spreadRadius: 1,
                  blurRadius: 10,
                  offset: const Offset(0, 0)
                ),
              ]
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(mainAxisAlignment:MainAxisAlignment.spaceBetween ,
                  children: [
                    Container(
                      height: 100,
                      width: 146,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                      color: AppColors.grey,image: DecorationImage(
                        image:NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSf7zvuz1jw97PPUGB5aK40TF6pznqlY4ihMg&s'),
                        fit: BoxFit.fill
                        )
                      ),
                    ),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text('Sandwich',style: TextStyle(
                       fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.text
                
                        ),),
                        SizedBox(width: 30,),
                        Image.asset('asetimage/paid.png',height: 20,width: 20,),
                        SizedBox(width: 5,),
                        Text('230',style: TextStyle(fontSize: 15.9,fontWeight:FontWeight.w700,color: AppColors.grey),)
                      ],
                    ),
                    Text('Grilled Slice beef',style:TextStyle(fontSize: 18,fontWeight: FontWeight.w500,color: AppColors.grey) ,),
                
                    Container(
                      height:60 ,
                      width: 146,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),
                      color: AppColors.white,
                
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                          InkWell(
                            onTap: () {
                              setState(() {
                                if(Quantity>0){
                                    Quantity--;
                                }
                               
                              });
                            },
                            child: Image.asset('asetimage/minus.png',height: 30,width: 30,)),
                        
                            Text(Quantity.toString(),style: TextStyle(fontSize:20,fontWeight: FontWeight.w700,color: AppColors.orenge ),),
                        
                           InkWell (
                            onTap: () {
                              setState(() {
                                Quantity++;
                              });
                            },
                            child: Image.asset('asetimage/add.png',height: 30,width: 30,))
                            
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),

              SizedBox(height: 100,),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text('Sub Total',style: TextStyle(color: AppColors.grey,fontSize:16,fontWeight: FontWeight.w600 ),),
                Row(
                  children: [
                    Image.asset('asetimage/paid.png',height: 20,width: 20),
                    SizedBox(width: 5,),
                    Text('230',style: TextStyle(fontSize: 15.95,fontWeight: FontWeight.w700,color: AppColors.grey),)
                  ],
                ),


              ],
            ),

             Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text('Delivery Charges',style: TextStyle(color: AppColors.grey,fontSize:14,fontWeight: FontWeight.w500 ),),
                Row(
                  children: [
                    Image.asset('asetimage/paid.png',height: 20,width: 20),
                    SizedBox(width: 5,),
                    Text('50',style: TextStyle(fontSize: 15.95,fontWeight: FontWeight.w700,color: AppColors.grey),)
                  ],
                ),
                

              ],
            ),
            SizedBox(height: 10,),
             Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text('Total',style: TextStyle(color: AppColors.text,fontSize:16,fontWeight: FontWeight.w600 ),),
                Row(
                  children: [
                    Image.asset('asetimage/paid.png',height: 20,width: 20),
                    SizedBox(width: 5,),
                    Text('230',style: TextStyle(fontSize: 15.95,fontWeight: FontWeight.w700,color: AppColors.text),)
                  ],
                ),
                

              ],
            ),

            InkWell(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (context) => AddressScreen(),));
              },
              child: Container(
                  height: 49,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.orenge,
                  ),
                  child: Center(
                    child: Text(
                      'Check Out',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize:20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ),
          ],
        ),
      ),
    );
  }
}