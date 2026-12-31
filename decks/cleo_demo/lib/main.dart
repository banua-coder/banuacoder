import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:cleo_ui_kit/cleo_ui_kit.dart';

void main() => runApp(
  MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: CleoTheme.light(),
    home: const Gate(check: remaining),
  ),
);

Future<Duration> remaining() async {
  final client = HttpClient();
  final watch = Stopwatch()..start();
  try {
    final uri = Uri.https('banuacoder.com', '/proposal/cleo/demo.php', {
      'check': DateTime.now().microsecondsSinceEpoch.toString(),
    });
    final response = await (await client.getUrl(uri)).close();
    if (response.statusCode != 200) throw const FormatException();
    final seconds =
        jsonDecode(await utf8.decoder.bind(response).join())['seconds'] as int;
    if (seconds < 0 || seconds > 604800) throw const FormatException();
    return Duration(seconds: seconds) - watch.elapsed;
  } finally {
    client.close(force: true);
  }
}

class Gate extends StatefulWidget {
  final Future<Duration> Function() check;
  const Gate({super.key, required this.check});
  @override
  State<Gate> createState() => _GateState();
}

enum Mode { checking, open, expired, offline }

class _GateState extends State<Gate> with WidgetsBindingObserver {
  Mode mode = Mode.checking;
  Timer? timer;
  int generation = 0;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    verify();
  }

  void lock() {
    generation++;
    timer?.cancel();
    if (mode != Mode.expired) setState(() => mode = Mode.checking);
  }

  Future<void> verify() async {
    lock();
    final id = generation;
    try {
      final left = await widget.check().timeout(const Duration(seconds: 8));
      if (!mounted || id != generation) return;
      if (left <= Duration.zero) {
        setState(() => mode = Mode.expired);
        return;
      }
      setState(() => mode = Mode.open);
      timer = Timer(left, () => setState(() => mode = Mode.expired));
    } catch (_) {
      if (mounted && id == generation) setState(() => mode = Mode.offline);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (mode == Mode.expired) return;
    if (state == AppLifecycleState.resumed) {
      verify();
    } else if (state != AppLifecycleState.inactive) {
      lock();
    }
  }

  @override
  void dispose() {
    generation++;
    timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (mode == Mode.open) return const CleoMember();
    if (mode == Mode.checking) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('mascot.png', width: 96),
                const SizedBox(height: 24),
                Text(
                  mode == Mode.expired
                      ? 'Masa demo telah berakhir'
                      : 'Hubungkan ke internet',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 16),
                Text(
                  mode == Mode.expired
                      ? 'Aplikasi ini hanya untuk keperluan demo. Untuk melanjutkan pengembangan Cleo Membership, hubungi Ryan di Banua Coder.'
                      : 'Kami perlu memeriksa masa berlaku demo tujuh hari. Jika kendala berlanjut, hubungi Banua Coder.',
                ),
                const SizedBox(height: 20),
                if (mode == Mode.offline)
                  FilledButton(
                    onPressed: verify,
                    child: const Text('Coba lagi'),
                  ),
                OutlinedButton.icon(
                  onPressed: () => launchUrl(Uri.parse('tel:+6287784808269')),
                  icon: const Icon(Icons.call),
                  label: const Text('+62 877-8480-8269'),
                ),
                TextButton(
                  onPressed: () =>
                      launchUrl(Uri.parse('https://wa.me/6287784808269')),
                  child: const Text('WhatsApp Banua Coder'),
                ),
                const SelectableText('contact@banuacoder.com'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
