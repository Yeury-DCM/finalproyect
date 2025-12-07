import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:finalproyect/data/models/transaction_model.dart';
import 'package:intl/intl.dart';

class PdfGenerator {
  static Future<void> generateTransactionReport(List<Transaction> transactions) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Header(
                level: 0,
                child: pw.Text('Reporte de Transacciones', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
              ),
              pw.SizedBox(height: 20),
              pw.Table.fromTextArray(
                context: context,
                data: <List<String>>[
                  <String>['Fecha', 'Categoría', 'Tipo', 'Monto', 'Nota'],
                  ...transactions.map((t) => [
                    DateFormat('yyyy-MM-dd').format(t.date),
                    t.categoryId, // TODO: Get category name
                    t.type == 'income' ? 'Ingreso' : 'Gasto',
                    '\$${t.amount.toStringAsFixed(2)}',
                    t.note ?? '',
                  ]),
                ],
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }
}
