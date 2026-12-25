enum InstitutionType {
  university('Chuo Kikuu'),
  college('Chuo cha Kati'),
  veta('VETA'),
  vocational('Ufundi Stadi');

  const InstitutionType(this.label);
  final String label;
}

class Student {
  const Student({
    required this.name,
    required this.institution,
    required this.type,
    required this.programme,
  });
  final String name;
  final String institution;
  final InstitutionType type;
  final String programme;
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
  const Message(this.author, this.text, this.time, {this.mine = false});
  final String author;
  final String text;
  final String time;
  final bool mine;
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
  const Resource(this.title, this.course, this.kind, this.author, this.pages);
  final String title;
  final String course;
  final ResourceKind kind;
  final String author;
  final int pages;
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
