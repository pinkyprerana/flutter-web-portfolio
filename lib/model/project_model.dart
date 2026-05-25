class Project {
  final String name;
  final String description;
  final String image;
  final String link;
  Project(this.name, this.description, this.image, this.link);
}

List<Project> projectList = [
  Project(
    'Smart Laundry (Otee Apps)',
    'A comprehensive end-to-end laundry service solution consisting of three apps: Customer, Driver, and Station. Features include dynamic theming, multilingual support (Arabic, Kurdish, English), real-time communication via WebSockets and Twilio, order management with dynamic pricing, and integration with international payment gateways.',
    'assets/images/laundry.png',
    '#',
  ),
  Project(
    'For The Table',
    'A food-centric social media application with advanced engagement features. Built with Flutter, it includes a user follow system, real-time chat, posts, likes, comments, and restaurant discovery. Successfully published on the Apple App Store.',
    'assets/images/forthetable.png',
    'https://apps.apple.com/us/app/for-the-table/id670897116',
  ),
  Project(
    'Pubbuzzy (Mariposa Magazine)',
    'A business-focused application for magazine advertisement placements. Implemented In-App Purchases for multiple subscription plans and a custom advertisement size editor. Published on both Google Play and Apple App Store.',
    'assets/images/pubbuzzy.png',
    'https://apps.apple.com/in/app/pubbuzzy/id6755033086',
  ),
  Project(
    'Doctor App',
    'Healthcare application for appointment booking, online consultation, and medical record management. Designed with a focus on usability and accessibility, integrating RESTful APIs for real-time data handling.',
    'assets/images/doctor.png',
    '#',
  ),
  Project(
    'Self Insured App',
    'A US-based financial management application. Contributed to resolving critical bugs, improving performance on iOS/Android, and managing build processes and deployments.',
    'assets/images/financial.png',
    'https://apps.apple.com/in/app/sir-financials/id1606003753',
  ),
  Project(
    'Stock Option Superking',
    'Stock trading education app with asynchronous real-time market data streaming via WebSockets. Designed intuitive UI for enhanced learning and integrated multiple RESTful APIs.',
    'assets/images/trading.png',
    '#',
  ),
  Project(
    'Value IT Support',
    'Service support application for ship captains and onshore supervisors. Features a ticket management system and WebSocket-based real-time chat and notifications.',
    'assets/images/support.png',
    '#',
  ),
  Project(
    'What\'s In It',
    'E-commerce app with barcode scanning and ingredient analysis module to deliver detailed product insights and enhance user awareness.',
    'assets/images/ecommerce.png',
    '#',
  ),
  Project(
    'Green Quest',
    'Task management app promoting eco-friendly activities. Includes image upload verification, a reward system with gift vouchers, and leaderboard functionality.',
    'assets/images/green.png',
    '#',
  ),
  Project(
    'Player Leagues',
    'Sports management app with live score updates, full CRUD operations for teams/leagues, and push notifications for match events.',
    'assets/images/sports.png',
    '#',
  ),
  Project(
    'Felz-House',
    'Industrial management solution developed in React-Native, featuring record keeping, document management, and invoice downloads.',
    'assets/images/industrial.png',
    '#',
  ),
  Project(
    'Project-J',
    'R&D and development of an AI-powered reel (video) editing application using React-Native.',
    'assets/images/ai.png',
    '#',
  ),
];
