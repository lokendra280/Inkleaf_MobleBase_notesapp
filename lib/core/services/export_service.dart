import 'dart:io';
import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../features/notes/domain/entities/note.dart';
import '../../l10n/l10n.dart';

class ExportService {
  Future<Uint8List> noteToPdf(Note note) async {
    final images = <pw.MemoryImage>[];
    for (final a in note.visualAttachments) {
      final file = File(a.path);
      if (await file.exists()) images.add(pw.MemoryImage(await file.readAsBytes()));
    }

    final doc = pw.Document(title: note.title, creator: 'Inkleaf');
    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (_) => [
          pw.Text(
            note.title.trim().isEmpty ? L10n.current.untitledNote : note.title,
            style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            DateFormat.yMMMd(L10n.current.localeName).add_jm().format(note.updatedAt),
            style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey600),
          ),
          pw.Divider(color: PdfColors.grey300),
          if (note.type == NoteType.checklist)
            ...note.checklist.map(
              (i) => pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 3),
                child: pw.Row(children: [
                  pw.Text(i.done ? '[x]' : '[ ]'),
                  pw.SizedBox(width: 8),
                  pw.Expanded(child: pw.Text(i.text)),
                ]),
              ),
            )
          else
            pw.Paragraph(text: note.plainText),
          ...images.map(
            (img) => pw.Padding(
              padding: const pw.EdgeInsets.only(top: 12),
              child: pw.Image(img, height: 280, fit: pw.BoxFit.contain),
            ),
          ),
        ],
      ),
    );
    return doc.save();
  }
}
