import 'package:flutter/material.dart';

import 'mock_data.dart';
import 'models.dart';

/// Hali ya app (kwenye memory). Backend ikiwa tayari, badilisha method hizi tu.
class AppState extends ChangeNotifier {
  Student? user;
  final List<StudyGroup> groups = seedGroups();
  final List<StudySession> sessions = seedSessions();

  final List<Resource> library = [...resources];
  final List<Goal> goals = seedGoals();
  final List<AppNotice> notices = seedNotices();

  int get unread => notices.where((n) => !n.read).length;

  /// Kumbukumbu za mtumiaji aliyeingia, mpya kwanza.
  final List<Activity> activities = [];

  void _log(String action, String detail) =>
      activities.insert(0, Activity(action, detail, DateTime.now()));

  // Ukaguzi huu ni wa UI tu: server lazima ikague tena kila ombi.
  bool get verified => user?.verified ?? false;

  void submitVerification(Attachment idCard) {
    user = user!.withStatus(VerificationStatus.pending);
    _log('Umetuma kitambulisho', idCard.name);
    notifyListeners();
  }

  /// Onyesho tu: kwenye mfumo halisi msimamizi ndiye anayeidhinisha.
  void approveForDemo() {
    user = user!.withStatus(VerificationStatus.verified);
    notifyListeners();
  }

  /// Alama bora ya kila quiz (0..1), kwa jina la quiz.
  final Map<String, double> scores = {};

  List<StudyGroup> get myGroups => groups.where((g) => g.joined).toList();

  List<StudySession> get mySessions {
    final ids = myGroups.map((g) => g.id).toSet();
    return sessions.where((s) => ids.contains(s.groupId)).toList()
      ..sort((a, b) => a.when.compareTo(b.when));
  }

  void signIn(Student student) {
    user = student;
    notifyListeners();
  }

  void signOut() {
    user = null;
    activities.clear();
    notifyListeners();
  }

  void updateProfile(Student student) {
    user = student;
    notifyListeners();
  }

  void addResource(Resource resource) {
    library.insert(0, resource);
    final names = resource.files.map((f) => f.name).join(', ');
    _log('Umeshiriki ${resource.kind.label}', '${resource.title} ($names)');
    notifyListeners();
  }

  void addGoal(String title, String subject) {
    goals.add(Goal(title, subject));
    notifyListeners();
  }

  void setGoalDone(Goal goal, bool done) {
    goal.done = done;
    notifyListeners();
  }

  void removeGoal(Goal goal) {
    goals.remove(goal);
    notifyListeners();
  }

  void markAllRead() {
    for (final n in notices) {
      n.read = true;
    }
    notifyListeners();
  }

  void toggleJoin(StudyGroup group) {
    group.joined = !group.joined;
    group.members += group.joined ? 1 : -1;
    _log(
      group.joined ? 'Umejiunga na kikundi' : 'Umeondoka kikundini',
      group.name,
    );
    notifyListeners();
  }

  void createGroup(String name, String course, String goal) {
    final me = user!;
    _log('Umeunda kikundi', name);
    groups.insert(
      0,
      StudyGroup(
        id: 'g${DateTime.now().microsecondsSinceEpoch}',
        name: name,
        course: course,
        institution: me.institution,
        type: me.type,
        goal: goal,
        members: 1,
        joined: true,
      ),
    );
    notifyListeners();
  }

  void sendMessage(StudyGroup group, String text) {
    final time = TimeOfDay.now();
    String two(int n) => n.toString().padLeft(2, '0');
    group.messages.add(
      Message(
        user!.name,
        text,
        '${two(time.hour)}:${two(time.minute)}',
        mine: true,
        authorInfo: user!.summary,
      ),
    );
    _log('Umetuma ujumbe ${group.name}', text);
    notifyListeners();
  }

  void sendFiles(StudyGroup group, List<Attachment> files) {
    final now = TimeOfDay.now();
    String two(int n) => n.toString().padLeft(2, '0');
    for (final file in files) {
      group.messages.add(
        Message(
          user!.name,
          '',
          '${two(now.hour)}:${two(now.minute)}',
          mine: true,
          file: file,
          authorInfo: user!.summary,
        ),
      );
      _log('Umetuma faili ${group.name}', file.name);
    }
    notifyListeners();
  }

  void addSession(StudyGroup group, String title, DateTime when) {
    sessions.add(StudySession(group.id, title, when, 'Mtandaoni'));
    _log('Umepanga kipindi ${group.name}', title);
    notifyListeners();
  }

  void saveScore(String quiz, double score) {
    if (score >= (scores[quiz] ?? 0)) scores[quiz] = score;
    notifyListeners();
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
