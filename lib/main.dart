import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:print_web/resources.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:qz/qz.dart';

void main() {
  runApp(const MyApp());
}

class PrinterWrapper {
  final String title;
  final String? name;

  const PrinterWrapper({required this.title, this.name});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrinterWrapper &&
          runtimeType == other.runtimeType &&
          name == other.name;

  @override
  int get hashCode => name?.hashCode ?? 0;
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _qzWebPlugin = Qz(
    backendMode: false,
    certificateString: '''-----BEGIN CERTIFICATE-----
MIIECzCCAvOgAwIBAgIGAZiDec6bMA0GCSqGSIb3DQEBCwUAMIGiMQswCQYDVQQG
EwJVUzELMAkGA1UECAwCTlkxEjAQBgNVBAcMCUNhbmFzdG90YTEbMBkGA1UECgwS
UVogSW5kdXN0cmllcywgTExDMRswGQYDVQQLDBJRWiBJbmR1c3RyaWVzLCBMTEMx
HDAaBgkqhkiG9w0BCQEWDXN1cHBvcnRAcXouaW8xGjAYBgNVBAMMEVFaIFRyYXkg
RGVtbyBDZXJ0MB4XDTI1MDgwNjA3NDA1NFoXDTQ1MDgwNjA3NDA1NFowgaIxCzAJ
BgNVBAYTAlVTMQswCQYDVQQIDAJOWTESMBAGA1UEBwwJQ2FuYXN0b3RhMRswGQYD
VQQKDBJRWiBJbmR1c3RyaWVzLCBMTEMxGzAZBgNVBAsMElFaIEluZHVzdHJpZXMs
IExMQzEcMBoGCSqGSIb3DQEJARYNc3VwcG9ydEBxei5pbzEaMBgGA1UEAwwRUVog
VHJheSBEZW1vIENlcnQwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQC5
jfKJLcNJz88JNtC73LFB/qvPNKE9NqT7y/idB1jS6cDhl+qE3jj0/3SqYVXPZecw
oDTanXPqzLFMDOgtblJfHsp6Wpsc7h5tixRlYzTpxiysFu5jOnEWbg/h5fV6Wy2g
axQy0c+aAmj+PsSD14+GLv1wf9jkePtSQ55Y8nFhwe90gFrdaB8zXJfQizK36SS7
ZRRJzieUZVqsFj/EnEzr8ZwAvf5GIEAZngmNlQlFfvy1zpJgf+vmqfZPKKko2PkQ
LXceuMdesT+4cErKCP4QszPXhWU1pmOC68rwdXhqiLObmHDDyMthttAoB6jZRGVV
Pdb+v3yB6awJvW66dyktAgMBAAGjRTBDMBIGA1UdEwEB/wQIMAYBAf8CAQEwDgYD
VR0PAQH/BAQDAgEGMB0GA1UdDgQWBBSc6VFev1Q53reIAMzD7AhP5uGRrzANBgkq
hkiG9w0BAQsFAAOCAQEArgHPZU9wutYATvowkTJMM0nZqjmzM/ODWg0+AkB/XD5P
CxF9ucU+YTus0Pfk2lSD98W0THblB7dUxqi3UFQzWgeCfL1xO9SIYioESLXSp0Q/
AWEFcQONo7IerSNb4S3a1PxYiRjNNMaetWAKS9P3MFimxbUiffmnOCgrosyP0AQS
qk+wAt0QnHHmcQUP2CjnFkjHbhsdBS3XOQEUqzLxDWeTmyGYoUN8BxKM3FWY2gLu
NioNhKZ2M802Hwhl7wce2ADnniGkxIuu2PB9j9S0ED3K2j1YvhvTsCI/nzvV2PZD
1iXa6+JyRVdbd4EH1U0DlHgd1EBX/b0ksilmqBsRFg==
-----END CERTIFICATE-----''',
    signatureString: '''-----BEGIN PRIVATE KEY-----
MIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQC5jfKJLcNJz88J
NtC73LFB/qvPNKE9NqT7y/idB1jS6cDhl+qE3jj0/3SqYVXPZecwoDTanXPqzLFM
DOgtblJfHsp6Wpsc7h5tixRlYzTpxiysFu5jOnEWbg/h5fV6Wy2gaxQy0c+aAmj+
PsSD14+GLv1wf9jkePtSQ55Y8nFhwe90gFrdaB8zXJfQizK36SS7ZRRJzieUZVqs
Fj/EnEzr8ZwAvf5GIEAZngmNlQlFfvy1zpJgf+vmqfZPKKko2PkQLXceuMdesT+4
cErKCP4QszPXhWU1pmOC68rwdXhqiLObmHDDyMthttAoB6jZRGVVPdb+v3yB6awJ
vW66dyktAgMBAAECggEAA7CJojldenyBTKWniWP2R1s2lEU8fPCqLHj64NGqVIlO
3n1/k/RHDcIXOKMWV0X0Tqbed8fG0nEPCA8/cTw4f/xnM/8hhsLKXcz0uYTICTgs
uVN8Z082CMDkz0Eo4pQcQf+wrcdqJh3gDUj3IRSadz8JQMeRN8I0sLpRx5ZMjSnK
2IVFe/DDdLrm5wb0/IkpypJaEZffHKuncoP2w6sifelyD78agsMDYj1lfN+T68Nh
qz+nLwtFoNoncH+iZwGoTv5m/kA+fXv9vWLyH/nNjAePFUSDviN3UZuJGYWaxphh
BRS9HdIR1ld38HBsHkt+yFFMTSuPLsa0ikbbEIyvOQKBgQD7PUcIGHoGeYexwonM
OiqVPnkKp+kTFvaHHOL/Gu1pTXN4DgJy/KqEk6IaQ0DOCWu9oUJKD1KWUI3dwoIx
+KoUyWvNyzpNNU0gk3PhhJyc1XgmKL6DPaBrl34Hlq8lcVXKFaj2+JHDV0cEdWPm
Nw95FC7/QwkSRJETW9+OQIRBqQKBgQC9Egr9h04Z2M9Np7k0EIygzshp8QkT84ii
06tsWKYgJSZc/3qi9LAyL8b3mJ60oYKYmudUT44mHDU+Jhwqqf+BdplaYhy6FHkg
fpkf515tdrGs7+jMGAXW3N8F8dz5lInYzbcsrTrj2l1ugHb/k/Oq50uZnPTnfMBx
52+zgjMl5QKBgAI0TG4+wLtTz6P4n/rhu8Ppc2hrhrj7J5iR4U/5rYGSA2RXQyA9
JUXagb6XPndQT9ivFITP05qsBEKg1UGY++0Iw2Bf2xgYUp/pi0e8QR+DI/W5v8oo
/UJUZu+sG8dJUkZeoEficGz1VBMu8HxxmTonui3VKbw2S8uOr8xwtnhZAoGAHZIW
2fQxiOVZ9uFGnBgChpwQyFEEhHRQaHcGlpl+0gQ9bcofWiE+9Xp3ef4KxGGGVWvU
xmDy8I703NWFDj8sUQlFjtdNeuT81NI4DL9ZC3HG9C9Jj7IqJ6K/1uQvFXHf5WK3
RWuKjFx4xHGfKvXu5Ensjwf3XcUrLCVwWPkCGukCgYAjZ3p3X53FqVu7XYAtW49X
nLdIAzrU5QT4C7rl+BR4TRZgKnj2JeZh+CpsY7lrTHlqr/vkvSrjtGi5laS6qE8a
qtocWqiKZYHb+8/HgyeXbwyoAtedBF51SU+Kbqyiu6LGQ3pl09lCZvVai3Jq2v4c
txAzx490CnhvBKoT+UF93Q==
-----END PRIVATE KEY-----
    ''',
  );

  static const defaultPrinter = PrinterWrapper(title: 'Use default printer');
  PrinterWrapper? printer = defaultPrinter;
  String? pdfBase64Input;
  String zplSample = '''JCCRUZ''';

  String? errorText;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text('Running QZ Tray ${_qzWebPlugin.version}'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  FutureBuilder(
                    future: _qzWebPlugin.getAllPrinters().timeout(
                      const Duration(seconds: 5),
                    ),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        final List<PrinterWrapper> printers = [
                          defaultPrinter,
                          ...snapshot.data
                                  ?.map(
                                    (item) =>
                                        PrinterWrapper(title: item, name: item),
                                  )
                                  .toList() ??
                              [],
                        ];
                        return DropdownButtonFormField<PrinterWrapper>(
                          value: printer,
                          items: printers
                              .map(
                                (printer) => DropdownMenuItem(
                                  value: printer,
                                  child: Text(printer.title),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              printer = value;
                            });
                          },
                        );
                      }
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const LinearProgressIndicator();
                      }
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (snapshot.hasError) ...[
                            Text(
                              '${snapshot.error?.toString()}\n Check you are using the correct "certificateString" and "signatureString" when building QZ plugin.',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                            ),
                            const SizedBox(height: 8),
                          ],
                          ElevatedButton(
                            onPressed: () {
                              setState(() {});
                            },
                            child: const Text('Reload printers'),
                          ),
                        ],
                      );
                    },
                  ),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Base64 string pdf',
                      errorText: errorText,
                    ),
                    onChanged: (value) {
                      pdfBase64Input = value;
                    },
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      if (pdfBase64Input?.isEmpty ?? true) {
                        errorText = 'Base 64 PDF input can not be empty';
                        setState(() {});
                        return;
                      } else {
                        errorText = null;
                        setState(() {});
                      }
                      _qzWebPlugin.printPDF(
                        printerName: printer?.name,
                        base64: pdfBase64Input,
                      );
                    },
                    child: const Text('Print PDF From Base64 Input'),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () async {
                      final doc = pw.Document();
                      const double labelWidth = 38 * PdfPageFormat.mm;
                      const double labelHeight = 80 * PdfPageFormat.mm;
                      doc.addPage(
                        pw.Page(
                          orientation: pw.PageOrientation.landscape,
                          margin: pw.EdgeInsets.all(8),
                          pageFormat: const PdfPageFormat(
                            labelWidth,
                            labelHeight,
                            // It's good practice to also define margins in mm for consistency.
                            // Here, we're setting a 2mm margin on all sides.
                            marginAll: 2 * PdfPageFormat.mm,
                          ),
                          build: (pw.Context context) {
                            return pw.Center(
                              child: pw.Column(
                                mainAxisAlignment: pw.MainAxisAlignment.center,
                                crossAxisAlignment:
                                    pw.CrossAxisAlignment.center,
                                children: [
                                  pw.Text(
                                    'Hello World',
                                    style: pw.TextStyle(
                                      fontSize: 24,
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                                  ),
                                  pw.Text('This is a test'),
                                  pw.Text('Printing from Flutter'),
                                ],
                              ),
                            ); // Center,
                          },
                        ),
                      ); //

                      _qzWebPlugin.printRaw(
                        printerName: printer?.name,
                        blob: List<int>.from(await doc.save()),
                      );
                    },
                    child: const Text('Print PDF FROM GENERATED CONTENT'),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      _qzWebPlugin.printPDF(
                        printerName: printer?.name,
                        base64: pdfBase64Sample,
                      );
                    },
                    child: const Text('Print PDF Bas64 Sample'),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      _qzWebPlugin.printPDF(
                        printerName: printer?.name,
                        uri: Uri.tryParse('assets/ticket.pdf'),
                      );
                    },
                    child: const Text('Print PDF File Sample'),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      _qzWebPlugin.printRaw(
                        printerName: printer?.name,
                        base64: pdfBase64Sample,
                      );
                    },
                    child: const Text('Print PDF Base64 Sample Raw'),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      _qzWebPlugin.printRaw(
                        printerName: printer?.name,
                        uri: Uri.tryParse('assets/ticket.pdf'),
                      );
                    },
                    child: const Text('Print PDF File Sample Raw'),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      _qzWebPlugin.printZPL(
                        printerName: printer?.name,
                        zpl: zplSample,
                      );
                    },
                    child: const Text('Print ZPL Sample'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
