import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:inkleaf/core/services/file_storage.dart';
import 'package:inkleaf/features/calendar/presentation/cubit/calendar_cubit.dart';
import 'package:inkleaf/features/folders/domain/entities/folder.dart';
import 'package:inkleaf/features/home/presentation/home_sections.dart';
import 'package:inkleaf/features/notes/domain/entities/note.dart';
import 'package:inkleaf/features/notes/domain/entities/note_sort.dart';
import 'package:inkleaf/features/notes/presentation/cubit/sketch_cubit.dart';
import 'package:inkleaf/features/security/domain/repositories/security_repository.dart';
import 'package:inkleaf/features/security/domain/usecases/security_usecases.dart';
import 'package:inkleaf/features/security/presentation/cubit/pin_cubit.dart';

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
      expect(s.summary, '4 notes · 1 due today');
      expect(s.lockedFolderIds, {'secret'});
    });

    test('filters by folder and ignores a filter for a deleted folder', () {
      final work = HomeSections.from(notes: notes, folders: folders, folderFilter: 'work', sort: NoteSort.title);
      expect([...work.pinned, ...work.others].map((n) => n.id), ['p']);

      final stale = HomeSections.from(notes: notes, folders: folders, folderFilter: 'gone', sort: NoteSort.title);
      expect(stale.activeFolderId, isNull);
      expect(stale.pinned.length + stale.others.length, notes.length);
    });
  });
}
