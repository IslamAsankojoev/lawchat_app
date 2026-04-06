import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:lawchat_app/data/chat_items.dart';
import 'package:lawchat_app/widgets/suggestion_button.dart';

import 'package:flutter/cupertino.dart';

class GeminiAdvancedHomeScreen extends StatefulWidget {
  const GeminiAdvancedHomeScreen({super.key});

  @override
  State<GeminiAdvancedHomeScreen> createState() =>
      _GeminiAdvancedHomeScreenState();
}

class _GeminiAdvancedHomeScreenState extends State<GeminiAdvancedHomeScreen> {
  final FocusNode _chatFieldFocus = FocusNode();

  int selectedChatIndex = 0;

  @override
  void dispose() {
    _chatFieldFocus.dispose();
    super.dispose();
  }

  void _openProfileBottomSheet() {
    FocusManager.instance.primaryFocus?.unfocus();
    _chatFieldFocus.canRequestFocus = false;
    HapticFeedback.lightImpact();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return Focus(
          autofocus: true,
          child: const SizedBox(
            height: 300,
            child: Center(
              child: Text(
                "Настройки профиля",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        );
      },
    ).whenComplete(_onProfileSheetFullyClosed);
  }

  void _onProfileSheetFullyClosed() {
    FocusManager.instance.primaryFocus?.unfocus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      FocusManager.instance.primaryFocus?.unfocus();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        FocusManager.instance.primaryFocus?.unfocus();
        _chatFieldFocus.canRequestFocus = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          surface: Color(0x00000000),
          onSurface: Colors.white,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        onDrawerChanged: (isOpened) {
          if (isOpened) {
            FocusManager.instance.primaryFocus?.unfocus();
          }
        },
        drawer: NavigationDrawer(
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
          onDestinationSelected: (int index) =>
              setState(() => selectedChatIndex = index),
          selectedIndex: selectedChatIndex,
          indicatorColor: Theme.of(context).colorScheme.primary,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 16, 16, 10),
              child: Text(
                'Header',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            ...chatItemsList.map((ChatItem chatItem) {
              return NavigationDrawerDestination(
                label: SizedBox(
                  width: 220, // подбери под свой дизайн
                  child: Text(
                    chatItem.label,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    softWrap: false,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
                selectedIcon: chatItem.selectedIcon,
                icon: chatItem.icon,
                // selectedIcon: chatItem.selectedIcon,
              );
            }),
            // const Padding(
            //   padding: EdgeInsets.fromLTRB(28, 16, 28, 10),
            //   child: Divider(),
            // ),
          ],
        ),
        appBar: AppBar(
          backgroundColor: Colors.black, // Прозрачный AppBar
          elevation: 0, // Без тени
          centerTitle: true,
          title: const Text(
            "LawChat",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w400, // Стиль Gemini
              fontSize: 20,
            ),
          ),
          leading: Builder(
            builder: (context) => IconButton(
              onPressed: () {
                HapticFeedback.lightImpact();
                Scaffold.of(context).openDrawer();
              },
              icon: const Icon(Icons.menu),
            ),
          ),
          actions: [
            // Круглый аватар профиля (как на скриншоте)
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: GestureDetector(
                onTap: _openProfileBottomSheet,
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.surfaceContainerHigh,
                  child: const Text("I", style: TextStyle(color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
        body: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                behavior: HitTestBehavior.opaque,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),
                      const Text(
                        "Здравствуйте, Islam!",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),

                      const Text(
                        "С чего начнем?",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 30),
                      const SuggestionButton(
                        emoji: "🖼️",
                        text: "Как поменять Имя в паспорте",
                      ),
                      const SuggestionButton(
                        emoji: "🎸",
                        text: "Как получить паспорт",
                      ),
                      const SuggestionButton(
                        emoji: "📚",
                        text: "Как получить ID карту",
                      ),
                      const SuggestionButton(
                        emoji: "✨",
                        text: "Как открыть ИП",
                      ),
                      const SuggestionButton(
                        emoji: "📄",
                        text: "Напишите что-нибудь",
                      ),

                      const SizedBox(height: 200),
                    ],
                  ),
                ),
              ),
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 5,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(25)),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: TextField(
                        focusNode: _chatFieldFocus,
                        onTap: () {
                          HapticFeedback.lightImpact();
                        },
                        keyboardType: TextInputType.text,
                        keyboardAppearance: Brightness.dark,
                        decoration: const InputDecoration(
                          hintText: 'Спросите LawChat',
                          border: InputBorder.none,
                          hintStyle: TextStyle(color: Colors.white54),
                          contentPadding: EdgeInsets.zero,
                        ),
                        cursorColor: Colors.white,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.add, color: Colors.white70),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.tune_outlined,
                            color: Colors.white70,
                          ),
                        ),
                        const Spacer(),
                        TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.white.withOpacity(0.05),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text("Быстрая"),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.mic_none,
                            color: Colors.white70,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.blur_on_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
