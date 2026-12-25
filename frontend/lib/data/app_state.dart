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
    notifyListeners();
  }

  void updateProfile(Student student) {
    user = student;
    notifyListeners();
  }

  void addResource(Resource resource) {
    library.insert(0, resource);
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
    notifyListeners();
  }

  void createGroup(String name, String course, String goal) {
    final me = user!;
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
      ),
    );
    notifyListeners();
  }

  void addSession(StudyGroup group, String title, DateTime when) {
    sessions.add(StudySession(group.id, title, when, 'Mtandaoni'));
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
