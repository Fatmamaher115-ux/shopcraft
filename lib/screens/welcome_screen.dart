import 'package:flutter/material.dart';
import 'package:shopcraft/colors/colors.dart';
import 'package:shopcraft/screens/sign_in_screen.dart';
import 'package:shopcraft/screens/sign_up_screen.dart';
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool isHovered=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        centerTitle: true,
        toolbarHeight: 110,

        title: Text(
          'ShopCraft',
          style: TextStyle(
            fontSize: 60,
            fontWeight: FontWeight.bold,
            fontFamily: 'Suwannaphum',
          ),
        ),
      ),
      body: ListView(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Your Premium Shopping Experience',
                  style: TextStyle(
                    fontFamily: 'Suwannaphum',
                    fontSize: 20,
                    color: AppColors.text,
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Center(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // first image
                    Image.asset(
                      'assets/images/1.png',
                      fit: BoxFit.contain,
                      height: 400,
                    ),

                    // second image
                    Positioned(
                      bottom: -80,
                      left: 0,
                      right: -250,
                      child: Image.network(
                        'https://i.postimg.cc/pTm077VQ/2.png',
                        fit: BoxFit.contain,
                        height: 350,
                        width: 350,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 100,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: EdgeInsets.symmetric(horizontal: 40,vertical: 15)
                    ),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (_) =>  SignUpScreen(),
                      ));
                    },
                    child:  Text('Sign Up',
                    style: TextStyle(
                      color: AppColors.background,
                      fontFamily: 'Suwannaphum',
                      letterSpacing: 1,
                      fontWeight: FontWeight.w400,
                      fontSize: 20,
                    ),
                    ),
                  ),
                  SizedBox(width: 20,),
                  MouseRegion(
                    onEnter: (_)=>setState(() =>isHovered=true),
                    onExit: (_)=>setState(()=>isHovered=false),


                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(40),

                        
                      ),
                      height: isHovered ? 50 : 45,
                      width: isHovered ? 170 : 155 ,
                      child: InkWell(
                        hoverColor: AppColors.background,

                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(
                            builder: (_) =>  SignInScreen(),
                          ));
                        },
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 200),
                          child:  Center(
                            child: Text('Sign In',
                              style: TextStyle(
                                color: isHovered ?  AppColors.background : AppColors.primary ,
                                fontFamily: 'Suwannaphum',
                                letterSpacing: 1,
                                fontWeight: FontWeight.w400,
                                fontSize: 20,

                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                ],
              ),

            ],
          ),
        ],
      )



    );
  }
}
