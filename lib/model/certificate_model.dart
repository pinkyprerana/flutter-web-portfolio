class CertificateModel {
  final String name;
  final String organization;
  final String date;
  final String skills;
  final String credential;

  CertificateModel({
    required this.name,
    required this.organization,
    required this.date,
    required this.skills,
    required this.credential,
  });
}

List<CertificateModel> certificateList = [
  CertificateModel(
    name: 'Top Performer in Flutter',
    organization: 'WebSkitters (CMMI Level-3)',
    date: 'JUN 2025',
    skills: 'Flutter . Leadership . Delivery Excellence',
    credential:  '#',
  ),
  CertificateModel(
    name: 'Gold Medalist - MCA',
    organization: 'Vinoba Bhave University',
    date: '2022',
    skills: 'University Topper . Computer Applications',
    credential:  '#',
  ),
  CertificateModel(
    name: 'Gold Medalist - BCA',
    organization: 'Sido Kanhu Murmu University',
    date: '2019',
    skills: 'University Topper . Computer Applications',
    credential:  '#',
  ),
  CertificateModel(
    name: 'State Level Achievement',
    organization: 'District & State Level Competitions',
    date: '2017-2022',
    skills: 'Anchoring . Speech . Debate . Dance',
    credential:  '#',
  ),
];
