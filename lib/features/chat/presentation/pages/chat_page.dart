import 'package:material_ui/material_ui.dart';
import 'package:wori/features/chat/presentation/widgets/message_input.dart';
import 'package:wori/features/chat/presentation/widgets/received_message.dart';
import 'package:wori/features/chat/presentation/widgets/sent_message.dart';

class ChatPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage("https://via.placeholder.com/150")),
            SizedBox(width: 10),
            Text("Danny Hopkings", style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                BuildReceivedMessage(message: "hola hola test"),
                BuildSentMessage(message: "hola buen dia"),
              ],
            ),
          ),
          BuildMessageInput(),
        ],
      ),
    );
  }
}
