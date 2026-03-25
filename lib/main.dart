import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
// Для использования кастомных шрифтов, если нужно, но здесь используем системные
// для соответствия скриншоту.

void main() {
  runApp(const MaterialApp(home: GeminiAdvancedHomeScreen()));
}

class GeminiAdvancedHomeScreen extends StatelessWidget {
  const GeminiAdvancedHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Настраиваем темную тему для всего экрана
    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black, // Чистый черный фон
        colorScheme: const ColorScheme.dark(
          surface: Color(0xFF202124), // Чуть светлее для AppBar и BottomAppBar
          onSurface: Colors.white,
          // Цвет для "парящей" панели ввода
          surfaceVariant: Color(0xFF1E1E1E),
        ),
      ),
      child: Scaffold(
        drawer: Drawer(
          child: Center(child: Text("Это ваше меню")),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(0),
              bottomRight: Radius.circular(0),
            ),
          ),
        ),
        appBar: AppBar(
          backgroundColor: Colors.black, // Прозрачный AppBar
          elevation: 0, // Без тени
          centerTitle: true,
          title: const Text(
            "Gemini",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w400, // Стиль Gemini
              fontSize: 20,
            ),
          ),
          actions: [
            // Круглый аватар профиля (как на скриншоте)
            IconButton(
              icon: const Icon(Icons.menu_rounded, color: Colors.white),
              onPressed: () {
                showCupertinoModalBottomSheet(
                  expand: false, // Чтобы не на весь экран
                  context: context,
                  backgroundColor: const Color(
                    0xFF1E1E1E,
                  ), // Цвет из вашего скриншота
                  builder: (context) => Container(
                    height:
                        MediaQuery.of(context).size.height *
                        0.6, // 60% высоты экрана
                    child: Column(
                      children: [
                        // Полоска сверху для закрытия (как в Gemini)
                        const SizedBox(height: 12),
                        Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),

                        // Содержимое профиля
                        ListTile(
                          leading: const CircleAvatar(child: Text("I")),
                          title: const Text("Islam"),
                          subtitle: const Text("islam@gmail.com"),
                          trailing: const Icon(
                            Icons.check_circle,
                            color: Colors.blue,
                          ),
                        ),
                        const Divider(),
                        ListTile(
                          leading: const Icon(Icons.person_add_alt_1),
                          title: const Text("Добавить аккаунт"),
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            // Padding(
            //   padding: const EdgeInsets.only(right: 16.0),
            //   child: CircleAvatar(
            //     radius: 18,
            //     backgroundColor: Colors.grey[700],
            //     child: const Text("I", style: TextStyle(color: Colors.white)),
            //     // Чтобы использовать изображение:
            //     // backgroundImage: NetworkImage('https://...'),
            //   ),
            // ),
          ],
        ),
        body: Stack(
          children: [
            // 1. ОСНОВНОЙ КОНТЕНТ (Приветствие и Кнопки)
            Positioned.fill(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 30), // Отступ сверху
                    // Заголовок "Здравствуйте, Islam!"
                    const Text(
                      "Здравствуйте, Islam!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Подзаголовок "С чего начнем?"
                    const Text(
                      "С чего начнем?",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 30), // Отступ перед списком
                    // 2. СПИСОК "БЫСТРЫХ" КНОПОК
                    _buildSuggestionButton(
                      context,
                      "🖼️",
                      "Создать изображение",
                    ),
                    _buildSuggestionButton(context, "🎸", "Создать музыку"),
                    _buildSuggestionButton(context, "📚", "Научи меня"),
                    _buildSuggestionButton(context, "✨", "Улучши мой день"),
                    _buildSuggestionButton(
                      context,
                      "📄",
                      "Напишите что-нибудь",
                    ),

                    // Добавляем пустой отступ снизу, чтобы контент не перекрывался панелью ввода
                    const SizedBox(height: 200),
                  ],
                ),
              ),
            ),

            // 3. ПАРЯЩАЯ ПАНЕЛЬ ВВОДА GEMINI ADVANCED
            // Positioned(
            //   left: 16,
            //   right: 16,
            //   bottom: 16,
            //   child: Container(
            //     padding: const EdgeInsets.all(16),
            //     decoration: BoxDecoration(
            //       // Используем surfaceVariant для цвета панели
            //       color: Theme.of(context).colorScheme.surfaceVariant,
            //       borderRadius: BorderRadius.circular(0),
            //       // Добавляем легкую тень для эффекта парения
            //       boxShadow: [
            //         BoxShadow(
            //           color: Colors.black.withOpacity(0.3),
            //           blurRadius: 10,
            //           offset: const Offset(0, 5),
            //         ),
            //       ],
            //     ),
            //     child: Column(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         // СТРОКА 1: Поле ввода
            //         TextField(
            //           decoration: const InputDecoration(
            //             hintText: 'Спросите Gemini',
            //             border: InputBorder.none, // Нет видимой рамки
            //             hintStyle: TextStyle(color: Colors.white54),
            //             contentPadding: EdgeInsets.zero, // Без отступов
            //           ),
            //           style: const TextStyle(color: Colors.white),
            //         ),
            //         const SizedBox(height: 16), // Разделитель

            //         // СТРОКА 2: Ряд кнопок
            //         Row(
            //           children: [
            //             // Левые иконки (+ и Настройки)
            //             IconButton(onPressed: () {}, icon: const Icon(Icons.add, color: Colors.white70)),
            //             IconButton(onPressed: () {}, icon: const Icon(Icons.tune_outlined, color: Colors.white70)),
            //             const Spacer(), // Заполняет пространство

            //             // Правые кнопки
            //             // Кнопка "Быстрая" с фоном
            //             Container(
            //               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            //               decoration: BoxDecoration(
            //                 // Тонкий прозрачный фон
            //                 color: Colors.white.withOpacity(0.05),
            //                 borderRadius: BorderRadius.circular(20),
            //               ),
            //               child: const Text("Быстрая", style: TextStyle(color: Colors.white70)),
            //             ),
            //             const SizedBox(width: 8),
            //             // Микрофон и Live
            //             IconButton(onPressed: () {}, icon: const Icon(Icons.mic_none, color: Colors.white70)),
            //             IconButton(onPressed: () {}, icon: const Icon(Icons.blur_on_rounded, color: Colors.white)),
            //           ],
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  // Вспомогательный метод для создания кнопок "С чего начнем"
  Widget _buildSuggestionButton(
    BuildContext context,
    String emoji,
    String text,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          // Цвет для кнопок-капсул из темы
          color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.2),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min, // Кнопка сжимается под контент
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 12),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
