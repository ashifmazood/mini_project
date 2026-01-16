import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/models/language_model.dart';

class SettingsLang extends StatefulWidget {
  const SettingsLang({super.key});

  @override
  State<SettingsLang> createState() => _SettingsLangState();
}

class _SettingsLangState extends State<SettingsLang> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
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
                          Text('Setting',style: TextStyle(
                            fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.text
                          ),)
                      ],
                    ),

                    SizedBox(height: 20,),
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
        SizedBox(height: 20,),
        
        
                Expanded(
                  child: ListView.separated(
                    itemCount: langModel.length,
                  
                    physics: AlwaysScrollableScrollPhysics(),
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    
                    itemBuilder: (context, index) {
                      final data =langModel[index];
                      return  Container(
                        height:64 ,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black,width: 1),
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(data.flag.toString(),height: 25,width: 25,),
                              Text(data.name,style: TextStyle(
                                fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.text
                              ),),
                                  SizedBox(width: MediaQuery.of(context).size.width*0.3,),
                              Icon(Icons.check,size: 30,color: AppColors.text,)
                            ],
                          ),
                        ),
                      );
                    },
                  
                  
                   separatorBuilder:(context, index) {
                    return SizedBox(height: 20,);
                  },),
                )
          ],
        ),
      ),
    );
  }
}