import 'models.dart';

// DATA YA MFANO. Itabadilishwa na API ya backend.

List<StudyGroup> seedGroups() => [
  StudyGroup(
    id: 'g1',
    name: 'Database Wizards',
    course: 'Database Systems',
    institution: 'UDOM',
    type: InstitutionType.university,
    goal: 'Kujiandaa na mtihani wa mwisho wa SQL na normalization',
    members: 14,
    joined: true,
    messages: [
      const Message(
        'Asha',
        'Nani anaweza kueleza tofauti ya 2NF na 3NF?',
        '09:12',
        authorInfo: 'UDOM · BSc Computer Science · Mwaka 2',
      ),
      const Message(
        'Juma',
        '3NF inaondoa transitive dependency. Nitaweka notes.',
        '09:15',
        authorInfo: 'UDOM · BSc Information Systems · Mwaka 3',
      ),
    ],
  ),
  StudyGroup(
    id: 'g2',
    name: 'Umeme wa Majumbani',
    course: 'Electrical Installation',
    institution: 'VETA Chang’ombe',
    type: InstitutionType.veta,
    goal: 'Mazoezi ya wiring na usalama kazini',
    members: 9,
    joined: true,
  ),
  StudyGroup(
    id: 'g3',
    name: 'Networking Hub',
    course: 'Computer Networks',
    institution: 'DIT',
    type: InstitutionType.college,
    goal: 'Subnetting na routing kwa vitendo',
    members: 21,
  ),
  StudyGroup(
    id: 'g4',
    name: 'Magari na Injini',
    course: 'Motor Vehicle Mechanics',
    institution: 'VETA Mwanza',
    type: InstitutionType.vocational,
    goal: 'Utambuzi wa hitilafu za injini',
    members: 7,
  ),
];

List<StudySession> seedSessions() {
  final now = DateTime.now();
  DateTime at(int days, int hour) =>
      DateTime(now.year, now.month, now.day + days, hour);
  return [
    StudySession('g1', 'Marudio: SQL Joins', at(1, 18), 'Mtandaoni'),
    StudySession('g2', 'Mchoro wa saketi', at(3, 10), 'Ana kwa ana'),
  ];
}

const resources = [
  Resource(
    'Normalization kwa mifano',
    'Database Systems',
    ResourceKind.notes,
    'Juma M.',
    12,
  ),
  Resource(
    'Mwongozo wa Wiring',
    'Electrical Installation',
    ResourceKind.book,
    'Neema K.',
    84,
  ),
  Resource(
    'Subnetting hatua kwa hatua',
    'Computer Networks',
    ResourceKind.notes,
    'Ali S.',
    9,
  ),
  Resource(
    'Database Systems, Semester II',
    'Database Systems',
    ResourceKind.pastPaper,
    'Mfano',
    6,
  ),
  Resource(
    'Computer Networks, Semester I',
    'Computer Networks',
    ResourceKind.pastPaper,
    'Mfano',
    5,
  ),
];

const quizzes = [
  Quiz('Misingi ya SQL', 'Database Systems', [
    Question(
      'Amri ipi hutumika kusoma data?',
      ['INSERT', 'SELECT', 'DROP', 'ALTER'],
      1,
      'SELECT husoma data bila kuibadilisha.',
    ),
    Question(
      'PRIMARY KEY inaweza kuwa NULL?',
      ['Ndiyo', 'Hapana'],
      1,
      'Primary key lazima iwe ya kipekee na isiwe NULL.',
    ),
    Question(
      'JOIN ipi hurudisha rekodi zinazolingana tu?',
      ['LEFT JOIN', 'INNER JOIN', 'FULL JOIN'],
      1,
      'INNER JOIN hurudisha zinazolingana pande zote mbili.',
    ),
  ]),
  Quiz('Usalama wa Umeme', 'Electrical Installation', [
    Question(
      'Kifaa kipi hukata umeme kukiwa na leakage?',
      ['RCD', 'Switch', 'Socket'],
      0,
      'RCD hugundua mkondo unaovuja na kukata umeme.',
    ),
    Question(
      'Kitengo cha ukinzani (resistance) ni?',
      ['Volt', 'Ampere', 'Ohm'],
      2,
      'Ukinzani hupimwa kwa Ohm.',
    ),
  ]),
];

const weeklyHours = <String, double>{
  'Jtt': 1.5,
  'Jnn': 2,
  'Jtn': 0.5,
  'Alh': 3,
  'Iju': 1,
  'Jms': 2.5,
  'Jpl': 1,
};

List<Goal> seedGoals() => [
  Goal('Kumaliza marudio ya normalization', 'Database Systems'),
  Goal('Kufanya past paper moja', 'Computer Networks'),
];

List<AppNotice> seedNotices() => [
  AppNotice('Kipindi kesho', 'Database Wizards: Marudio ya SQL Joins.', 'Leo'),
  AppNotice('Ujumbe mpya', 'Juma ameandika kwenye Database Wizards.', 'Jana'),
];

const sampleMembers = ['Asha', 'Juma', 'Neema', 'Ali', 'Rehema'];
