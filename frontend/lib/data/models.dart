import 'dart:typed_data';

enum InstitutionType {
  university('Chuo Kikuu'),
  college('Chuo cha Kati'),
  veta('VETA'),
  vocational('Ufundi Stadi');

  const InstitutionType(this.label);
  final String label;
}

enum VerificationStatus {
  unverified('Haijathibitishwa'),
  pending('Inasubiri uhakiki'),
  verified('Mwanachuo aliyethibitishwa');

  const VerificationStatus(this.label);
  final String label;
}

class Student {
  const Student({
    required this.name,
    required this.institution,
    required this.type,
    required this.programme,
    required this.year,
    required this.regNumber,
    this.status = VerificationStatus.unverified,
  });
  final String name;
  final String institution;
  final InstitutionType type;
  final String programme;
  final int year;
  final String regNumber;
  final VerificationStatus status;

  bool get verified => status == VerificationStatus.verified;

  /// Utambulisho mfupi unaoonekana kwa wengine (bila namba ya usajili).
  String get summary => '$institution · $programme · Mwaka $year';

  Student withStatus(VerificationStatus status) => Student(
    name: name,
    institution: institution,
    type: type,
    programme: programme,
    year: year,
    regNumber: regNumber,
    status: status,
  );
}

/// Rekodi ya kitu alichofanya mtumiaji. Backend ndiyo itaweka muda rasmi.
class Activity {
  const Activity(this.action, this.detail, this.at);
  final String action;
  final String detail;
  final DateTime at;
}

class StudyGroup {
  StudyGroup({
    required this.id,
    required this.name,
    required this.course,
    required this.institution,
    required this.type,
    required this.goal,
    required this.members,
    this.joined = false,
    List<Message>? messages,
  }) : messages = messages ?? [];

  final String id;
  final String name;
  final String course;
  final String institution;
  final InstitutionType type;
  final String goal;
  int members;
  bool joined;
  final List<Message> messages;
}

class Message {
  const Message(
    this.author,
    this.text,
    this.time, {
    this.mine = false,
    this.file,
    this.authorInfo,
  });
  final String author;
  final String text;
  final String time;
  final bool mine;
  final Attachment? file;
  final String? authorInfo;
}

class StudySession {
  const StudySession(this.groupId, this.title, this.when, this.mode);
  final String groupId;
  final String title;
  final DateTime when;
  final String mode;
}

enum ResourceKind {
  notes('Notes'),
  book('Kitabu'),
  pastPaper('Past Paper');

  const ResourceKind(this.label);
  final String label;
}

class Resource {
  const Resource(
    this.title,
    this.course,
    this.kind,
    this.author,
    this.pages, {
    this.files = const [],
  });
  final String title;
  final String course;
  final ResourceKind kind;
  final String author;
  final int pages;
  final List<Attachment> files;
}

class Question {
  const Question(this.text, this.options, this.answer, this.explanation);
  final String text;
  final List<String> options;
  final int answer;
  final String explanation;
}

class Quiz {
  const Quiz(this.title, this.course, this.questions);
  final String title;
  final String course;
  final List<Question> questions;
}

/// Lengo binafsi la kitaaluma.
class Goal {
  Goal(this.title, this.subject, {this.done = false});
  final String title;
  final String subject;
  bool done;
}

class AppNotice {
  AppNotice(this.title, this.body, this.time);
  final String title;
  final String body;
  final String time;
  bool read = false;
}

/// Faili lililochaguliwa (linakaa kwenye memory hadi backend iwepo).
class Attachment {
  const Attachment(this.name, this.bytes);
  final String name;
  final Uint8List bytes;
  String get extension => name.split('.').last.toLowerCase();
}
