import 'package:material_ui/material_ui.dart';
import 'package:wori/core/theme.dart';
import 'package:wori/features/chat/presentation/widgets/message_tile.dart';
import 'package:wori/features/chat/presentation/widgets/recent_contact.dart';

class MessagePage extends StatelessWidget {
  final String name;
  const MessagePage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Messages", style: Theme.of(context).textTheme.titleLarge),
        centerTitle: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 70,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text('Recent', style: Theme.of(context).textTheme.bodySmall),
          ),
          Container(
            height: 100,
            padding: EdgeInsets.all(5),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                BuildRecentContact(name: name),
                BuildRecentContact(name: name),
                BuildRecentContact(name: name),
                BuildRecentContact(name: name),
                BuildRecentContact(name: name),
                BuildRecentContact(name: name),
              ],
            ),
          ),

          SizedBox(height: 15),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: DefaultColors.messageListPage,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50),
                  topRight: Radius.circular(50),
                ),
              ),
              child: ListView(
                children: [
                  BuildMessageTile(name: name, message: "Hola", time: "15:34"),
                  BuildMessageTile(name: name, message: "Hola", time: "15:34"),
                  BuildMessageTile(name: name, message: "Hola", time: "15:34"),
                  BuildMessageTile(name: name, message: "Hola", time: "15:34"),
                  BuildMessageTile(name: name, message: "Hola", time: "15:34"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
