import 'dart:async';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:inkleaf/core/services/file_storage.dart';
import 'package:inkleaf/features/calendar/presentation/cubit/calendar_cubit.dart';
import 'package:inkleaf/features/auth/domain/entities/app_user.dart';
import 'package:inkleaf/features/auth/domain/repositories/auth_repository.dart';
import 'package:inkleaf/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:inkleaf/features/folders/domain/entities/folder.dart';
import 'package:inkleaf/features/home/presentation/home_sections.dart';
import 'package:inkleaf/features/notes/domain/entities/checklist_item.dart';
import 'package:inkleaf/features/notes/domain/entities/note.dart';
import 'package:inkleaf/features/tasks/presentation/task_groups.dart';
import 'package:inkleaf/features/notes/domain/entities/note_sort.dart';
import 'package:inkleaf/features/notes/presentation/cubit/background_picker_cubit.dart';
import 'package:inkleaf/features/notes/presentation/cubit/sketch_cubit.dart';
import 'package:inkleaf/features/notes/presentation/sketch/sketch_backgrounds.dart';
import 'package:inkleaf/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:inkleaf/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:inkleaf/features/onboarding/presentation/cubit/app_start_cubit.dart';
import 'package:inkleaf/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:inkleaf/features/security/domain/repositories/security_repository.dart';
import 'package:inkleaf/features/security/domain/usecases/security_usecases.dart';
import 'package:inkleaf/features/security/presentation/cubit/pin_cubit.dart';
import 'package:inkleaf/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:inkleaf/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:inkleaf/features/sticky/data/repositories/sticky_board_repository_impl.dart';
import 'package:inkleaf/features/sticky/domain/entities/sticky_placement.dart';
import 'package:inkleaf/features/sticky/domain/repositories/sticky_board_repository.dart';
import 'package:inkleaf/features/sticky/presentation/cubit/sticky_board_cubit.dart';
import 'package:inkleaf/l10n/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeSecurity implements SecurityRepository {
  _FakeSecurity({this.pin, this.biometrics = false});

  String? pin;
  bool biometrics;

  @override
  bool get hasPin => pin != null;
  @override
  Future<void> setPin(String value) async => pin = value;
  @override
  bool verifyPin(String value) => value == pin;
  @override
  Future<bool> canUseBiometrics() async => biometrics;
  @override
  Future<bool> authenticateWithBiometrics() async => biometrics;
}

class _FakeStorage implements FileStorage {
  @override
  Future<String> saveBytes(Uint8List bytes, {String extension = '.png'}) async => '/sketch.png';

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PinCubit _pin(PinMode mode, _FakeSecurity repo) => PinCubit(
      mode: mode,
      verifyPin: VerifyPin(repo),
      setPin: SetPin(repo),
      canUseBiometrics: CanUseBiometrics(repo),
      authenticate: AuthenticateWithBiometrics(repo),
    );

Future<void> _type(PinCubit c, String digits) async {
  for (final d in digits.split('')) {
    await c.digit(d);
  }
}

Note _note(String id, {String? folder, bool pinned = false, DateTime? reminder, DateTime? created}) {
  final at = created ?? DateTime(2026, 12, 1, 8);
  return Note(
    id: id,
    title: id,
    folderId: folder,
    isPinned: pinned,
    reminderAt: reminder,
    createdAt: at,
    updatedAt: at,
  );
}

class _MemoryOnboarding implements OnboardingRepository {
  _MemoryOnboarding({this.isComplete = false});

  @override
  bool isComplete;

  @override
  Future<void> markComplete() async => isComplete = true;
}

class _FakeAuth implements AuthRepository {
  _FakeAuth({this.isAvailable = true, this.next, this.error});

  @override
  final bool isAvailable;
  AppUser? next;
  AuthException? error;
  AppUser? _user;
  final _changes = StreamController<AppUser?>.broadcast();

  @override
  AppUser? get currentUser => _user;
  @override
  Stream<AppUser?> get userChanges => _changes.stream;
  @override
  Future<AppUser?> signInWithGoogle() async {
    if (error != null) throw error!;
    _user = next;
    return next;
  }

  @override
  Future<void> signOut() async {
    _user = null;
    _changes.add(null);
  }
}

void main() {
  group('PinCubit', () {
    test('verifies the right PIN and rejects a wrong one', () async {
      final repo = _FakeSecurity(pin: '1234');
      final cubit = _pin(PinMode.verify, repo);

      await _type(cubit, '0000');
      expect(cubit.state.error, isNotNull);
      expect(cubit.state.entered, isEmpty);
      expect(cubit.state.attempt, 1);

      await _type(cubit, '1234');
      expect(cubit.state.step, PinStep.success);
      await cubit.close();
    });

    test('create flow needs a matching confirmation', () async {
      final repo = _FakeSecurity();
      final cubit = _pin(PinMode.create, repo);

      await _type(cubit, '4321');
      expect(cubit.state.step, PinStep.confirm);
      await _type(cubit, '9999');
      expect(cubit.state.step, PinStep.enter);
      expect(repo.pin, isNull);

      await _type(cubit, '4321');
      await _type(cubit, '4321');
      expect(cubit.state.step, PinStep.success);
      expect(repo.pin, '4321');
      await cubit.close();
    });

    test('backspace removes the last digit', () async {
      final cubit = _pin(PinMode.verify, _FakeSecurity(pin: '1234'));
      await _type(cubit, '12');
      cubit.backspace();
      expect(cubit.state.entered, '1');
      await cubit.close();
    });

    test('offers biometrics only when enabled and available', () async {
      final cubit = _pin(PinMode.verify, _FakeSecurity(pin: '1234', biometrics: true));
      await cubit.init(biometricEnabled: true);
      expect(cubit.state.biometricAvailable, isTrue);
      expect(cubit.state.step, PinStep.success);
      await cubit.close();
    });
  });

  group('SketchCubit', () {
    test('draws, undoes, redoes and clears undoably', () async {
      final cubit = SketchCubit(_FakeStorage());
      cubit
        ..startStroke(Offset.zero)
        ..extendStroke(const Offset(10, 10))
        ..startStroke(const Offset(5, 5));
      expect(cubit.state.strokes, hasLength(2));
      expect(cubit.state.strokes.first.points, hasLength(2));

      cubit.undo();
      expect(cubit.state.strokes, hasLength(1));
      expect(cubit.state.canRedo, isTrue);
      cubit.redo();
      expect(cubit.state.strokes, hasLength(2));

      final before = cubit.state.strokes;
      cubit.clear();
      expect(cubit.state.isEmpty, isTrue);
      cubit
        ..redo()
        ..redo();
      expect(cubit.state.strokes, before);
      await cubit.close();
    });

    test('a new stroke clears the redo stack; eraser widens the brush', () async {
      final cubit = SketchCubit(_FakeStorage())
        ..startStroke(Offset.zero)
        ..undo()
        ..toggleEraser()
        ..setWidth(3)
        ..startStroke(Offset.zero);
      expect(cubit.state.canRedo, isFalse);
      expect(cubit.state.strokes.single.isEraser, isTrue);
      expect(cubit.state.strokes.single.width, 12);

      cubit.selectColor(const Color(0xFFE36414));
      expect(cubit.state.eraser, isFalse);
      expect(await cubit.save(() async => Uint8List(0)), '/sketch.png');
      await cubit.close();
    });
  });

  group('CalendarIndex', () {
    test('lists a note on its creation day and its reminder day, sorted by time', () {
      final index = CalendarIndex([
        _note('a', created: DateTime(2026, 12, 9, 14), reminder: DateTime(2026, 12, 12, 9)),
        _note('b', created: DateTime(2026, 12, 9, 8)),
      ]);
      expect(index.on(DateTime(2026, 12, 9)).map((e) => e.note.id), ['b', 'a']);
      final reminderDay = index.on(DateTime(2026, 12, 12, 23, 59));
      expect(reminderDay.single.isReminder, isTrue);
      expect(index.on(DateTime(2026, 12, 10)), isEmpty);
    });

    test('a reminder on the creation day is listed once', () {
      final index = CalendarIndex([
        _note('a', created: DateTime(2026, 12, 9, 8), reminder: DateTime(2026, 12, 9, 18)),
      ]);
      expect(index.on(DateTime(2026, 12, 9)).single.at, DateTime(2026, 12, 9, 18));
    });
  });

  group('HomeSections', () {
    final now = DateTime(2026, 12, 9, 10);
    final folders = [
      Folder(id: 'work', name: 'Work', createdAt: now),
      Folder(id: 'secret', name: 'Journal', isLocked: true, createdAt: now),
    ];
    final notes = [
      _note('p', pinned: true, folder: 'work'),
      _note('x', folder: 'secret'),
      _note('due', reminder: DateTime(2026, 12, 9, 18)),
      _note('past', reminder: DateTime(2026, 12, 9, 9)),
    ];

    test('splits pinned notes, counts reminders still due today, flags locked folders', () {
      final s = HomeSections.from(notes: notes, folders: folders, folderFilter: null, sort: NoteSort.title, now: now);
      expect(s.pinned.map((n) => n.id), ['p']);
      expect(s.others.map((n) => n.id), ['due', 'past', 'x']);
      expect(s.dueToday, 1);
      expect(s.summary(lookupAppLocalizations(const Locale('en'))), '4 notes · 1 due today');
      expect(s.lockedFolderIds, {'secret'});
    });

    test('to-dos and up next skip locked notes and locked folders', () {
      Note list(String id, List<(String, bool)> items, {String? folder, bool locked = false, int day = 1}) => Note(
            id: id,
            type: NoteType.checklist,
            folderId: folder,
            isLocked: locked,
            checklist: [for (final (t, d) in items) ChecklistItem(id: '$id-$t', text: t, done: d)],
            createdAt: DateTime(2026, 12, day),
            updatedAt: DateTime(2026, 12, day),
          );
      final s = HomeSections.from(
        notes: [
          list('old', [('a', true), ('b', false)]),
          list('new', [('c', false), ('', false)], day: 5),
          list('hidden', [('x', false)], folder: 'secret', day: 9),
          list('locked', [('y', false)], locked: true, day: 9),
          ...notes,
        ],
        folders: folders,
        folderFilter: null,
        sort: NoteSort.title,
        now: now,
      );
      // Open items first, newest note first; blank items don't count.
      expect(s.tasks.map((t) => t.$2.text), ['c', 'b', 'a']);
      expect((s.tasksDone, s.tasksTotal), (1, 3));
      expect(s.upNext?.id, 'due');
    });

    test('task groups bucket items by their note\'s reminder', () {
      Note list(String id, List<(String, bool)> items, {DateTime? reminder, String? folder}) => Note(
            id: id,
            type: NoteType.checklist,
            folderId: folder,
            reminderAt: reminder,
            checklist: [for (final (t, d) in items) ChecklistItem(id: '$id-$t', text: t, done: d)],
            createdAt: now,
            updatedAt: now,
          );
      final all = [
        list('late', [('invoice', false)], reminder: DateTime(2026, 12, 8, 9)),
        list('today', [('roadmap', false), ('reply', true)], reminder: DateTime(2026, 12, 9, 14)),
        list('tmrw', [('blog', false)], reminder: DateTime(2026, 12, 10, 9)),
        list('later', [('trip', false)], reminder: DateTime(2026, 12, 20)),
        list('none', [('milk', false), ('eggs', false)]),
        list('secret', [('diary', false)], folder: 'secret'),
      ];
      List<String> run(TaskFilter f) => [
            for (final (b, items) in TaskGroups.from(notes: all, folders: folders, filter: f, now: now).groups)
              '${b.name}: ${items.map((e) => e.item.text).join(', ')}',
          ];
      expect(run(TaskFilter.all), ['overdue: invoice', 'today: roadmap', 'tomorrow: blog', 'later: trip', 'noDate: milk, eggs']);
      expect(run(TaskFilter.today), ['overdue: invoice', 'today: roadmap']);
      expect(run(TaskFilter.upcoming), ['tomorrow: blog', 'later: trip']);
      expect(run(TaskFilter.done), ['done: reply']);
    });

    test('filters by folder and ignores a filter for a deleted folder', () {
      final work = HomeSections.from(notes: notes, folders: folders, folderFilter: 'work', sort: NoteSort.title);
      expect([...work.pinned, ...work.others].map((n) => n.id), ['p']);

      final stale = HomeSections.from(notes: notes, folders: folders, folderFilter: 'gone', sort: NoteSort.title);
      expect(stale.activeFolderId, isNull);
      expect(stale.pinned.length + stale.others.length, notes.length);
    });
  });

  group('Sketch backgrounds', () {
    test('catalogue ids are unique and every category has templates', () {
      final ids = SketchBackgrounds.all.map((b) => b.id).toList();
      expect(ids.toSet().length, ids.length);
      for (final c in SketchCategory.values) {
        expect(SketchBackgrounds.inCategory(c), isNotEmpty, reason: c.name);
      }
      expect(SketchBackgrounds.byId('missing').id, SketchBackgrounds.blankId);
    });

    test('every template draws in every language and orientation without throwing', () async {
      SketchBackgrounds.useAppFont = false;
      await initializeDateFormatting();
      for (final locale in AppLocalizations.supportedLocales) {
        final labels = lookupAppLocalizations(locale);
        for (final bg in SketchBackgrounds.all) {
          expect(bg.name(labels), isNot(bg.id), reason: '${bg.id} has no ${locale.languageCode} name');
          for (final landscape in [false, true]) {
            final recorder = PictureRecorder();
            bg.paint(Canvas(recorder), const Size(300, 400), landscape: landscape, labels: labels);
            recorder.endRecording().dispose();
          }
        }
      }
    });

    test('SketchCubit rotates the page only while the canvas is untouched', () {
      final cubit = SketchCubit(_FakeStorage())..setBackground('grid', landscape: true);
      expect(cubit.state.backgroundId, 'grid');
      expect(cubit.state.landscape, isTrue);

      cubit
        ..startStroke(Offset.zero)
        ..setBackground('dots', landscape: false);
      expect(cubit.state.backgroundId, 'dots');
      expect(cubit.state.landscape, isTrue, reason: 'ink is laid out for landscape');

      // Undo leaves the stroke on the redo stack, so rotation stays locked.
      cubit.undo();
      expect(cubit.state.canChangeOrientation, isFalse);
    });

    test('BackgroundPickerCubit opens on the current category and respects the lock', () {
      final picker = BackgroundPickerCubit(backgroundId: 'kanban', landscape: false, orientationLocked: true);
      expect(picker.state.category, SketchCategory.work);

      picker
        ..setLandscape(true)
        ..showCategory(SketchCategory.study)
        ..select('cornell');
      expect(picker.state.landscape, isFalse);
      expect(picker.state.background.name(lookupAppLocalizations(const Locale('en'))), 'Cornell notes');
      expect(picker.state.visible.every((b) => b.category == SketchCategory.study), isTrue);
    });
  });

  group('StickyBoardCubit', () {
    test('sticks notes into separate spots and keeps the board unique', () {
      final repo = _MemoryBoard();
      final board = StickyBoardCubit(repo)
        ..stick('a')
        ..stick('b')
        ..stick('a');
      expect(board.state.placements.map((p) => p.noteId), ['a', 'b']);
      final a = board.state.placements[0];
      final b = board.state.placements[1];
      expect((Offset(a.x, a.y) - Offset(b.x, b.y)).distance, greaterThan(0.25));
      expect(repo.saved, board.state.placements);
    });

    test('dragging lifts to the front, clamps to the board and saves on release', () {
      final repo = _MemoryBoard();
      final board = StickyBoardCubit(repo)
        ..stick('a')
        ..stick('b');
      final savesBefore = repo.saves;

      board
        ..startDrag('a')
        ..drag(const Offset(5, -5));
      expect(board.state.placements.last.noteId, 'a', reason: 'dragged sticky is on top');
      expect(board.state.draggingId, 'a');
      expect(board.state.placements.last.x, 1.0);
      expect(board.state.placements.last.y, 0.0);
      expect(repo.saves, savesBefore, reason: 'no disk writes mid-drag');

      board.endDrag();
      expect(board.state.draggingId, isNull);
      expect(repo.saves, savesBefore + 1);
    });

    test('forgets notes that are gone for good but keeps trashed ones', () {
      final board = StickyBoardCubit(_MemoryBoard())
        ..stick('kept')
        ..stick('trashed')
        ..stick('deleted');
      board.forgetMissing({'kept', 'trashed'});
      expect(board.state.placements.map((p) => p.noteId), ['kept', 'trashed']);
    });

    test('repository round-trips placements and survives bad data', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final repo = StickyBoardRepositoryImpl(prefs);
      const placements = [StickyPlacement(noteId: 'a', x: 0.2, y: 0.7)];
      await repo.save(placements);
      expect(repo.load(), placements);

      await prefs.setString('sticky_board_v1', 'not json');
      expect(repo.load(), isEmpty);
    });
  });

  group('Onboarding', () {
    test('first launch goes splash → tour → home and remembers it', () async {
      final repo = _MemoryOnboarding();
      final cubit = AppStartCubit(repo);
      expect(cubit.state, AppStage.splash);

      cubit.splashFinished();
      expect(cubit.state, AppStage.onboarding);

      await cubit.finishOnboarding();
      expect(cubit.state, AppStage.home);
      expect(repo.isComplete, isTrue);
    });

    test('later launches skip the tour', () {
      final cubit = AppStartCubit(_MemoryOnboarding(isComplete: true))..splashFinished();
      expect(cubit.state, AppStage.home);
    });

    test('a second splash callback changes nothing', () async {
      final cubit = AppStartCubit(_MemoryOnboarding())..splashFinished();
      await cubit.finishOnboarding();
      cubit.splashFinished();
      expect(cubit.state, AppStage.home);
    });

    test('page index is clamped and knows the last page', () {
      final cubit = OnboardingCubit(pageCount: 4);
      expect(cubit.isLast, isFalse);
      cubit.pageChanged(9);
      expect(cubit.state, 3);
      expect(cubit.isLast, isTrue);
    });

    test('the flag survives in shared preferences', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      expect(OnboardingRepositoryImpl(prefs).isComplete, isFalse);
      await OnboardingRepositoryImpl(prefs).markComplete();
      expect(OnboardingRepositoryImpl(prefs).isComplete, isTrue);
    });
  });

  group('Localization', () {
    test('the language choice is saved and an empty code follows the device', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final cubit = SettingsCubit(SettingsRepositoryImpl(prefs));
      expect(cubit.state.followsSystemLanguage, isTrue);

      cubit.setLanguage('es');
      await Future<void>.delayed(Duration.zero);
      expect(SettingsCubit(SettingsRepositoryImpl(prefs)).state.languageCode, 'es');

      cubit.setLanguage('');
      await Future<void>.delayed(Duration.zero);
      expect(SettingsCubit(SettingsRepositoryImpl(prefs)).state.followsSystemLanguage, isTrue);
    });

    test('every language in the picker has translations and plurals', () {
      final supported = AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
      for (final language in L10n.languages) {
        expect(supported, contains(language.code));
        final l = lookupAppLocalizations(Locale(language.code));
        expect(l.noteCount(1), isNot(l.noteCount(2)), reason: language.code);
        expect(l.noteCount(5), contains('5'));
      }
      expect(lookupAppLocalizations(const Locale('es')).noteCount(3), '3 notas');
    });
  });

  group('AuthCubit', () {
    const ada = AppUser(id: 'u1', name: 'Ada Lovelace', email: 'ada@example.com');

    test('is hidden where sign-in is not offered', () {
      final cubit = AuthCubit(_FakeAuth(isAvailable: false));
      expect(cubit.state.status, AuthStatus.unavailable);
      expect(cubit.state.isAvailable, isFalse);
    });

    test('signs in with Google, then out again', () async {
      final cubit = AuthCubit(_FakeAuth(next: ada));
      expect(cubit.state.status, AuthStatus.signedOut);
      await cubit.signInWithGoogle();
      expect(cubit.state.status, AuthStatus.signedIn);
      expect(cubit.state.user, ada);
      await cubit.signOut();
      expect(cubit.state.status, AuthStatus.signedOut);
      expect(cubit.state.user, isNull);
    });

    test('closing the picker is not an error', () async {
      final cubit = AuthCubit(_FakeAuth());
      await cubit.signInWithGoogle();
      expect(cubit.state.status, AuthStatus.signedOut);
      expect(cubit.state.failure, isNull);
    });

    test('a failed sign-in reports why, once per attempt', () async {
      final cubit = AuthCubit(_FakeAuth(error: const AuthException(AuthFailure.network)));
      await cubit.signInWithGoogle();
      expect(cubit.state.failure, AuthFailure.network);
      expect(cubit.state.attempt, 1);
      await cubit.signInWithGoogle();
      expect(cubit.state.attempt, 2);
    });

    test('avatar initials fall back sensibly', () {
      expect(ada.initials, 'AL');
      expect(const AppUser(id: 'x', email: 'sam.lee@mail.com').initials, 'SL');
      expect(const AppUser(id: 'y').initials, '?');
    });
  });
}

class _MemoryBoard implements StickyBoardRepository {
  List<StickyPlacement> saved = const [];
  int saves = 0;

  @override
  List<StickyPlacement> load() => saved;

  @override
  Future<void> save(List<StickyPlacement> placements) async {
    saved = placements;
    saves++;
  }
}
