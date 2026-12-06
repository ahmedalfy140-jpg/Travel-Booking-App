class OnboardingModel {
  final String title;
  final String description;
  final String imageUrl;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.imageUrl,
  });
}

final onboardingPages = [
  OnboardingModel(
    title: 'Discover Your Next Adventure',
    description: 'Explore the world\'s most beautiful destinations and hidden gems.',
    imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80',
  ),
  OnboardingModel(
    title: 'Easy Booking Process',
    description: 'Book your favorite hotels and attractions with just a few taps.',
    imageUrl: 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?auto=format&fit=crop&w=800&q=80',
  ),
  OnboardingModel(
    title: 'Travel with Confidence',
    description: 'Get all the information you need for a safe and enjoyable trip.',
    imageUrl: 'https://images.unsplash.com/photo-1488646953014-85cb44e25828?auto=format&fit=crop&w=800&q=80',
  ),
];
