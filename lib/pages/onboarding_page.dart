
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/models/onboarding_model.dart';
import 'package:plant_link/pages/login_page.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';
import 'package:plant_link/widgets/onboarding_contetn_widget.dart';

class OnboardingPage extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  final List<OnboardingModel> _pages = OnboardingModel.pages;
  bool get _isLastpage => _currentPage == _pages.length - 1;

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }

  void _goToLogin(){
    Navigator.pushReplacement(
      context, 
      MaterialPageRoute(builder: (_) => LoginPage())
    );
  }

  void _onNext(){
    if(_isLastpage){
      _goToLogin();
    }else{
      _controller.nextPage(
        curve: Curves.easeInOut, 
        duration: Duration(milliseconds: 300)
        );
    }
  }

  Widget _buildBots(){
    return Row(
      mainAxisAlignment: .center,
      children: List.generate(_pages.length, (index){
        final isActive = index ==_currentPage;

        return AnimatedContainer(
          duration: Duration(milliseconds: 250),
          margin: .symmetric(horizontal: 4),
          height: 8,
          width: isActive
            ? 24
            : 8,// Acive dot is wider
            decoration: BoxDecoration(
              color: isActive
              ? AppColorsWidget.primary
              : AppColorsWidget.primary.withOpacity(0.25),
            borderRadius: BorderRadius.circular(4)
            ),
        );
      }
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: .centerRight,
              child: Padding(
                padding: .only(right: 12, top: 8),
                child: TextButton(
                  onPressed: _goToLogin, 
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: AppColorsWidget.textMuted,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  )
                ),
              ),
            ),
            
            //Swip Pages
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: ((context, index) {
                  return OnboardingContetnWidget(
                    item: _pages[index]
                  );
                }
              )
              ),
              ),

              //Dots
              _buildBots(),

              SizedBox(height: 24,),

              Padding(
                padding: .symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _onNext, 
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColorsWidget.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: .circular(10)
                      )
                    ),
                    child: Text(
                      _isLastpage
                        ? 'Get Started'
                        :'Next',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700
                      )
                      ),
                    )
                  ),
                ),
                SizedBox(height: 24),
          ],
        )
      ),
    );
  }
}