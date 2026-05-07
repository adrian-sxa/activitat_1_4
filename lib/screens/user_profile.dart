import 'package:activitat_1_4/models/user.dart';
import 'package:activitat_1_4/styles/app_styles.dart';
import 'package:activitat_1_4/widgets/info_item.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  bool isLoading = true;
  final randomUserUrl = "https://randomuser.me/api";
  User? user;

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  @override
  Widget build(BuildContext context) {
    // Muestra al usuario una pantalla de carga mientras se espera obtener datos de la api
    if (isLoading || user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final currentUser = user!.results.first;
    final date = currentUser.registered.date;
    final formattedDate = DateFormat('MMMM yyyy').format(date);

    return Scaffold(
      appBar: AppBar(title: Text("Perfil")),
      backgroundColor: Color(0xFFF5F5F5),
      body: Column(
        children: [
          SizedBox(height: 40),
          // Foto de perfil
          CircleAvatar(
            radius: 80,
            backgroundImage: NetworkImage(currentUser.picture.large),
          ),
          SizedBox(height: 12),
          // Nombre
          Text(
            "${currentUser.name.first} ${currentUser.name.last}",
            style: AppStyles.h1,
          ),
          SizedBox(height: 4),
          // Ubicacion
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(LucideIcons.mapPin300, size: 18, color: AppStyles.grey),
              SizedBox(width: 6),
              Text(
                "${currentUser.location.city}, ${currentUser.location.country}",
                style: AppStyles.caption,
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(LucideIcons.userRoundPlus),
                label: const Text("Seguir"),
              ),
              SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(LucideIcons.send),
                label: const Text("Mensaje"),
              ),
            ],
          ),
          SizedBox(height: 20),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Información",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    InfoItem(
                      icon: LucideIcons.mail300,
                      title: "Email",
                      value: currentUser.email,
                    ),
                    InfoItem(
                      icon: LucideIcons.phone300,
                      title: "Telefono",
                      value: currentUser.cell,
                    ),
                    InfoItem(
                      icon: LucideIcons.calendar300,
                      title: "Miembro desde",
                      value: formattedDate,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: getUserData,
        child: Icon(Icons.refresh),
      ),
    );
  }

  Future<void> getUserData() async {
    setState(() {
      isLoading = true;
    });

    try {
      http.Response response = await http.get(Uri.parse(randomUserUrl));
      if (response.statusCode == 200) {
        final data = userFromJson(response.body);
        setState(() {
          user = data;
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("ERROR: $e");
      setState(() {
        isLoading = false;
      });
    }
  }
}
