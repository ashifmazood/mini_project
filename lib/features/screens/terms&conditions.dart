import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';

class TermsAndCon extends StatefulWidget {
  const TermsAndCon({super.key});

  @override
  State<TermsAndCon> createState() => _TermsAndConState();
}

class _TermsAndConState extends State<TermsAndCon> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          SizedBox(height: 20,),
                        Row(
                          children: [
                            InkWell(
                              onTap: () {
                                
                                Navigator.pop(context);
                              },
                              child: Icon(Icons.arrow_back_ios,size: 30,color:AppColors.orenge,)),
                               SizedBox(width: 20,),
                              Text('Terms & Conditions',style: TextStyle(
                                fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.text
                              ),)
                          ],
                        ),
        
                        SizedBox(height: 20,),
                        Text('Please read these and conditions carefully\n     before using this mobile application',style: TextStyle(
                              fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.grey
                        ),),
        
                        Expanded(
                          child: ListView(
                            children: [
                              Center(
                                child: Text('                 1. Acceptance of Terms \n By using the App, you confirm that you are at  \n least 18 years old or have obtained parental/ \n     guardian consent and are fully able and \n      competent to enter into and comply \n                    with these Terms.',
                                style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey ),
                                ),
                              ),
                   SizedBox(height: 20,),
                              Center(
                                child: Text('                 2. Use of the App \n The App is provided solely for personal   \n and non-commercial use.\n     You agree not to use the App for any  \n     illegal or unauthorized purpose. \n         You agree not to modify, reproduce,\n     distribute, or exploit the App’s\n                   content in any way.',
                                style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey ),
                                ),
                              ),
        
        
                               SizedBox(height: 20,),
                              Center(
                                child: Text('                 3. User Accounts \n You may be required to create an account \n to access certain features.\n You are responsible for maintaining the \n confidentiality of your login credentials.\n The App is not responsible for any \n unauthorized access or activities on your \n                            account.',
                                style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey ),
                                ),
                              ),
        
                               SizedBox(height: 20,),
                              Center(
                                child: Text('                 4. Privacy PolicyYour \n use of the App is also governed by our \n Privacy Policy. By using the App, you consent \n  to the collection, storage, and use of your \n information as described in the Privacy \n                           Policy.',
                                style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey ),
                                ),
                              ),
        
                               SizedBox(height: 20,),
                              Center(
                                child: Text(' 5. Intellectual Property RightsAll \n content on the App, including but not \n limited to text, graphics, logos, and software,\n  is owned by [Your Company Name] or its \n licensors and is protected by intellectual \n property laws. You agree not to use this \n content without prior written consent.',
                                style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey ),
                                ),
                              ),
        
                               SizedBox(height: 20,),
                              Center(
                                child: Text('                6. Limitations of Liability \n The App is provided on an "as-is" and "as- \n                  available" basis.\n  [Your Company Name] is not liable for \n any errors, interruptions, or losses \n resulting from your use of the App. \n To the fullest extent permitted by law, \n  [Your Company Name] disclaims\n  all warranties, express or implied.',
                                style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey ),
                                ),
                              ),
                               
                            ],
                          ),
                        )
        ],),
      ),
    );
  }
}