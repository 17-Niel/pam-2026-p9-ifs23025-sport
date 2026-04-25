import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../providers/motivation_provider.dart';
import '../../core/theme/theme_notifier.dart';

class MotivationScreen extends StatefulWidget {
  @override
  State<MotivationScreen> createState() => _MotivationScreenState();
}

class _MotivationScreenState extends State<MotivationScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    final provider = context.read<MotivationProvider>();
    provider.fetchMotivations();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        provider.fetchMotivations();
      }
    });
  }

  String formatDate(String date) {
    try {
      final parsed = DateTime.parse(date);
      return DateFormat("dd MMM yyyy, HH:mm").format(parsed);
    } catch (e) {
      return date;
    }
  }

  void showGenerateDialog() {
    final brandController = TextEditingController();
    final totalController = TextEditingController();
    totalController.text = "1";

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Consumer<MotivationProvider>(
          builder: (context, provider, _) {
            return AlertDialog(
              backgroundColor: const Color(0xFF121212),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
                side: const BorderSide(color: Color(0xFFE31C25), width: 1),
              ),
              title: const Row(
                children: [
                  Icon(Icons.speed, color: Color(0xFFE31C25)),
                  SizedBox(width: 8),
                  Text(
                    "Generate Hypercar",
                    style: TextStyle(color: Color(0xFFE31C25)),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: brandController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: "Brand (Ferrari, Lamborghini, Porsche, dll)",
                      labelStyle: const TextStyle(color: Colors.white60),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: const BorderSide(color: Color(0xFF3A3A3A)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: const BorderSide(color: Color(0xFFE31C25)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: totalController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: "Jumlah Mobil",
                      labelStyle: const TextStyle(color: Colors.white60),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: const BorderSide(color: Color(0xFF3A3A3A)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: const BorderSide(color: Color(0xFFE31C25)),
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: provider.isGenerating
                      ? null
                      : () => Navigator.pop(dialogContext),
                  child: const Text("Batal", style: TextStyle(color: Colors.white54)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE31C25),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  onPressed: provider.isGenerating
                      ? null
                      : () async {
                    await provider.generate(
                      brandController.text,
                      int.parse(totalController.text),
                    );
                    Navigator.pop(dialogContext);
                  },
                  child: provider.isGenerating
                      ? const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 10),
                      Text("Memproses..."),
                    ],
                  )
                      : const Text("Generate"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MotivationProvider>();
    final theme = context.watch<ThemeNotifier>();

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        title: const Text(
          "🔥 GARAGE OF LEGENDS 🔥",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFE31C25),
            letterSpacing: 2,
          ),
        ),
        backgroundColor: const Color(0xFF0A0A0A),
        elevation: 4,
        shadowColor: Colors.black,
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: showGenerateDialog,
        icon: const Icon(Icons.add_road),
        label: const Text("Add Car"),
        backgroundColor: const Color(0xFFE31C25),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.only(bottom: 120),
              itemCount: provider.motivations.length + 1,
              itemBuilder: (context, index) {
                if (index < provider.motivations.length) {
                  final item = provider.motivations[index];
                  final number = index + 1;

                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF121212),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: const Color(0xFFE31C25), width: 0.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "🏎️ Sports Car #$number",
                              style: const TextStyle(
                                color: Color(0xFFE31C25),
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  formatDate(item.createdAt),
                                  style: const TextStyle(
                                    color: Colors.white38,
                                    fontSize: 11,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(Icons.directions_car, color: Color(0xFFE31C25), size: 18),
                              ],
                            ),
                          ],
                        ),
                        const Divider(color: Color(0xFF333333), height: 24, thickness: 1),
                        Text(
                          item.text,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  return provider.isLoading
                      ? const Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        CircularProgressIndicator(color: Color(0xFFE31C25)),
                        SizedBox(height: 8),
                        Text("Loading more cars...", style: TextStyle(color: Colors.white54)),
                      ],
                    ),
                  )
                      : const SizedBox();
                }
              },
            ),
          ),
          if (provider.isGenerating)
            Container(
              color: Colors.black.withOpacity(0.7),
              child: const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(color: Color(0xFFE31C25)),
                    SizedBox(height: 16),
                    Text(
                      "Menggambar hypercar dari pabrikan legendaris...",
                      style: TextStyle(
                        color: Color(0xFFE31C25),
                        fontStyle: FontStyle.italic,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}