import 'package:flutter/material.dart';
import 'package:project_129/project.dart';
import 'package:intl/intl.dart';
import 'main.dart'; // Make sure this imports your User model & userList

class UserDetailScreen extends StatelessWidget {
  final User user;
  final int index;

  UserDetailScreen({required this.user, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("User Details"),
        backgroundColor: Colors.red,
        actions: [
          IconButton(
            icon: Icon(
              user.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
            ),
            onPressed: () {
              userList[index].isFavorite = !user.isFavorite;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(user.isFavorite
                      ? 'Removed from Favourites'
                      : 'Added to Favourites'),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text("Delete this user?"),
                  actions: [
                    TextButton(
                      child: Text("No"),
                      onPressed: () => Navigator.pop(context),
                    ),
                    TextButton(
                      child: Text("Yes"),
                      onPressed: () {
                        userList.removeAt(index);
                        Navigator.pop(context);
                        Navigator.pop(context); // Close detail screen too
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Icon(Icons.account_circle, size: 100, color: Colors.grey),
            SizedBox(height: 10),
            Center(child: Text(user.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
            Divider(thickness: 1.5),
            detailRow("Gender", user.gender),
            detailRow("Date of Birth", user.dob),
            detailRow("Age", user.age.toString()),
            detailRow("City", user.city),
            detailRow("Address", user.address),
            detailRow("Email", user.email),
            detailRow("Mobile", user.mobile),
            detailRow("Hobbies", user.hobbies.join(", ")),
            SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RegistrationScreen(
                        editUser: user,
                        index: index,
                      ),
                    ),
                  );
                },
                icon: Icon(Icons.edit),
                label: Text("Edit"),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  backgroundColor: Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text("$title:", style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 3, child: Text(value)),
        ],
      ),
    );
  }
}
