class OnboardingModel {
  final String title;
  final String description;
  final String imagePath;

  const OnboardingModel({
    required this.title,
    required this.description,
    required this.imagePath
  });

  static const List<OnboardingModel> pages =[
    OnboardingModel(
      description: 'Explore a variety of beautiful plants from differnt nurseries, all in on place',
      imagePath: 'assets/images/plantLink_page1.jpg',
      title:'Discover Your Favourites Plants'
    ),
    OnboardingModel(
      description: 'Browse plant detials, compare prices, add your favourites to your cart and order with ease',
      imagePath: 'assets/images/plantLink_greenhouse_page2.jpg',
      title:'Plant Shopping made easy'
    ),
    OnboardingModel(
      description: 'Discover different nurseries, connect with nusery owners and find the right plants for your space',
      imagePath: 'assets/images/plantLink_page3.jpg',
      title:'Connect with Local Nurseries'
    ),
  ];
}