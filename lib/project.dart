import 'package:flutter/material.dart';
import 'package:project_129/user_detail_screen.dart';
import 'package:intl/intl.dart';

// ------------------ User Model ------------------
class User {
  String name;
  String address;
  String email;
  String mobile;
  String dob;
  String city;
  String gender;
  List<String> hobbies;
  bool isFavorite;

  User({
    required this.name,
    required this.address,
    required this.email,
    required this.mobile,
    required this.dob,
    required this.city,
    required this.gender,
    required this.hobbies,
    this.isFavorite = false,
  });

  int get age {
    DateTime birth = DateFormat("dd/MM/yyyy").parse(dob);
    DateTime now = DateTime.now();
    int age = now.year - birth.year;
    if (now.month < birth.month ||
        (now.month == birth.month && now.day < birth.day)) {
      age--;
    }
    return age;
  }
}

// ------------------ Global User List ------------------
List<User> userList = [];

// =======================================================
// Dashboard Screen
// =======================================================
class DashboardScreen extends StatelessWidget {
  final List<String> titles = ["Add User", "User List", "Favourite", "About Us"];
  final List<IconData> icons = [
    Icons.person_add,
    Icons.list_alt,
    Icons.favorite,
    Icons.info
  ];
  final List<Color> colors = [
    Colors.blueGrey,
    Colors.blue,
    Colors.pink,
    Colors.green
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Matrimonial Dashboard"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: titles.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.6,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                if (titles[index] == "Add User") {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => RegistrationScreen()));
                } else if (titles[index] == "User List") {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => UserListScreen()));
                } else if (titles[index] == "Favourite") {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => FavouriteScreen()));
                }
                else if (titles[index] == "About Us") {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => AboutUsScreen()));
                }
                else {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text("${titles[index]} screen not ready yet")));
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [colors[index].withOpacity(0.9), colors[index]],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                        color: colors[index].withOpacity(0.4),
                        blurRadius: 8,
                        offset: Offset(2, 4))
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icons[index], size: 55, color: Colors.white),
                    const SizedBox(height: 12),
                    Text(
                      titles[index],
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// =======================================================
// Registration / Edit Screen
// =======================================================
class RegistrationScreen extends StatefulWidget {
  final User? editUser;
  final int? index;
  RegistrationScreen({this.editUser, this.index});

  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final dobController = TextEditingController();

  String? selectedCity;
  String? gender;
  bool reading = false;
  bool music = false;
  bool drawing = false;
  bool genderError = false;

  @override
  void initState() {
    super.initState();
    if (widget.editUser != null) {
      final u = widget.editUser!;
      nameController.text = u.name;
      addressController.text = u.address;
      emailController.text = u.email;
      mobileController.text = u.mobile;
      dobController.text = u.dob;
      selectedCity = u.city;
      gender = u.gender;
      reading = u.hobbies.contains("Reading");
      music = u.hobbies.contains("Music");
      drawing = u.hobbies.contains("Drawing");
    }
  }

  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1945),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      dobController.text = DateFormat('dd/MM/yyyy').format(picked);
    }
  }

  bool isAgeValid(String dobText) {
    try {
      DateTime dob = DateFormat('dd/MM/yyyy').parse(dobText);
      int age = DateTime.now().year - dob.year;
      if (DateTime.now().month < dob.month ||
          (DateTime.now().month == dob.month && DateTime.now().day < dob.day)) {
        age--;
      }
      return age >= 18 && age <= 80;
    } catch (e) {
      return false;
    }
  }

  void saveForm() {
    setState(() {
      genderError = (gender == null);
    });
    if (_formKey.currentState!.validate() && gender != null) {
      List<String> hobbies = [];
      if (reading) hobbies.add("Reading");
      if (music) hobbies.add("Music");
      if (drawing) hobbies.add("Drawing");

      if (hobbies.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Please select at least one hobby")));
        return;
      }

      User u = User(
        name: nameController.text.trim(),
        address: addressController.text.trim(),
        email: emailController.text.trim(),
        mobile: mobileController.text.trim(),
        dob: dobController.text.trim(),
        city: selectedCity ?? "",
        gender: gender!,
        hobbies: hobbies,
      );

      if (widget.editUser == null) {
        userList.add(u);
      } else {
        userList[widget.index!] = u;
      }

      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => UserListScreen()));
    }
  }

  InputDecoration myDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.red),
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(widget.editUser == null ? "Add User" : "Edit User"),
        backgroundColor: Colors.red,
        centerTitle: true,
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: nameController,
              decoration: myDecoration("Full Name", Icons.person),
              validator: (val) =>
              val == null || val.isEmpty ? "Name required" : null,
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: addressController,
              decoration: myDecoration("Address", Icons.home),
              validator: (val) =>
              val == null || val.isEmpty ? "Address required" : null,
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: emailController,
              decoration: myDecoration("Email", Icons.email),
              validator: (val) =>
              val == null || val.isEmpty ? "Email required" : null,
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: mobileController,
              decoration: myDecoration("Mobile", Icons.phone),
              keyboardType: TextInputType.phone,
              validator: (val) =>
              val == null || val.isEmpty ? "Mobile required" : null,
            ),
            SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedCity,
              decoration: myDecoration("Select City", Icons.location_city),
              items: ["Rajkot", "Ahmedabad", "Morbi", "Vadodara"]
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() => selectedCity = v),
              validator: (val) => val == null ? "Select city" : null,
            ),
            SizedBox(height: 12),
            Row(children: [
              Expanded(
                  child: RadioListTile(
                    title: Text("Male"),
                    value: "Male",
                    groupValue: gender,
                    onChanged: (v) => setState(() => gender = v),
                  )),
              Expanded(
                  child: RadioListTile(
                    title: Text("Female"),
                    value: "Female",
                    groupValue: gender,
                    onChanged: (v) => setState(() => gender = v),
                  )),
            ]),
            if (genderError)
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 12.0),
                  child: Text("Please select gender",
                      style: TextStyle(color: Colors.red, fontSize: 12)),
                ),
              ),
            SizedBox(height: 12),
            TextFormField(
              controller: dobController,
              readOnly: true,
              decoration: myDecoration("Choose DOB", Icons.calendar_today),
              onTap: pickDate,
              validator: (val) =>
              val == null || val.isEmpty ? "DOB required" : null,
            ),
            SizedBox(height: 12),
            CheckboxListTile(
              title: Text("Reading"),
              value: reading,
              onChanged: (v) => setState(() => reading = v!),
            ),
            CheckboxListTile(
              title: Text("Music"),
              value: music,
              onChanged: (v) => setState(() => music = v!),
            ),
            CheckboxListTile(
              title: Text("Drawing"),
              value: drawing,
              onChanged: (v) => setState(() => drawing = v!),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
                backgroundColor: Colors.red,
                elevation: 6,
              ),
              onPressed: saveForm,
              child: Text("Save", style: TextStyle(fontSize: 18)),
            )
          ]),
        ),
      ),
    );
  }
}

// =======================================================
// User List with Search, Edit, Delete, Fav
// =======================================================
class UserListScreen extends StatefulWidget {
  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final filtered = userList.where((u) {
      return u.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          u.city.toLowerCase().contains(searchQuery.toLowerCase()) ||
          u.email.toLowerCase().contains(searchQuery.toLowerCase()) ||
          u.mobile.contains(searchQuery) ||
          u.age.toString().contains(searchQuery);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text("User List"),
        backgroundColor: Colors.red,
        elevation: 4,
      ),
      body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Search",
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onChanged: (val) => setState(() => searchQuery = val),
              ),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? Center(child: Text("No User Found"))
                  : ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final user = filtered[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      elevation: 5,
                      margin:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UserDetailScreen(user: user, index: userList.indexOf(user)),
                            ),
                          );
                        },

                        leading: CircleAvatar(
                          backgroundColor: Colors.red.shade200,
                          child: Text(user.name[0].toUpperCase(),
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold)),
                        ),
                        title: Text("${user.name} (${user.gender})",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("City: ${user.city}"),
                              Text("Email: ${user.email}"),
                              Text("Mobile: ${user.mobile}"),
                            ],
                          ),
                        ),

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                                icon: Icon(
                                  user.isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  setState(() {
                                    user.isFavorite = !user.isFavorite;
                                  });
                                }),
                            IconButton(
                                icon: Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => RegistrationScreen(
                                              editUser: user,
                                              index: userList.indexOf(user))))
                                      .then((_) => setState(() {}));
                                }),
                            IconButton(
                                icon: Icon(Icons.delete, color: Colors.grey),
                                onPressed: () {
                                  showDialog(
                                      context: context,
                                      builder: (_) {
                                        return AlertDialog(
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(15)),
                                          title: Text(
                                              "Delete this user permanently?"),
                                          actions: [
                                            TextButton(
                                                onPressed: () =>
                                                    Navigator.pop(context),
                                                child: Text("No")),
                                            TextButton(
                                                onPressed: () {
                                                  setState(() {
                                                    userList.remove(user);
                                                  });
                                                  Navigator.pop(context);
                                                },
                                                child: Text("Yes")),
                                          ],
                                        );
                                      });
                                }),
                          ],
                        ),
                      ),
                    );
                  }),
            ),
          ]),
    );
  }
}

// ===================================================
//                FAVOURITE SCREEN
// ===================================================
class FavouriteScreen extends StatefulWidget {
  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  Widget build(BuildContext context) {
    final favouriteUsers = userList.where((u) => u.isFavorite).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text("Favourite Users"),
        backgroundColor: Colors.red,
        elevation: 4,
      ),
      body: favouriteUsers.isEmpty
          ? Center(child: Text("No favourite users yet"))
          : ListView.builder(
        itemCount: favouriteUsers.length,
        itemBuilder: (context, index) {
          final user = favouriteUsers[index];
          return Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)),
            elevation: 5,
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.pink.shade200,
                child: Text(user.name[0].toUpperCase(),
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              title: Text("${user.name} (${user.gender})",
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Address: ${user.address}"),
                    Text("City: ${user.city}"),
                    Text("Email: ${user.email}"),
                    Text("Mobile: ${user.mobile}"),
                    Text("DOB: ${user.dob} (Age: ${user.age})"),
                    Text("Hobbies: ${user.hobbies.join(", ")}"),
                  ],
                ),
              ),
              trailing: IconButton(
                icon: Icon(Icons.favorite, color: Colors.red),
                onPressed: () {
                  setState(() {
                    user.isFavorite = false;
                  });
                },
              ),
            ),
          );
        },
      ),

    );
  }
}
// ===================================================
//                ABOUT US SCREEN
// ===================================================
class AboutUsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text("About Us"),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // App Logo
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.teal,
              child: Icon(Icons.favorite, size: 50, color: Colors.white),
            ),
            SizedBox(height: 16),

            // App Name
            Text(
              "Matrimonial App",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            SizedBox(height: 8),

            // Small tagline
            Text(
              "Find your perfect match with ease!",
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),

            // Divider
            Divider(color: Colors.grey),

            // Developer / App Info
            ListTile(
              leading: Icon(Icons.info, color: Colors.teal),
              title: Text("Application"),
              subtitle: Text("This is a demo Matrimonial application created using Flutter.\n"
                  "It allows users to register, view, favorite and manage profiles."),
            ),
            ListTile(
              leading: Icon(Icons.person, color: Colors.teal),
              title: Text("Developer"),
              subtitle: Text("Developed by Shivani Bhesdadiya\nASWDC, Darshan University"),
            ),
            ListTile(
              leading: Icon(Icons.email, color: Colors.teal),
              title: Text("Contact"),
              subtitle: Text("shivanibhesdadiya@gmail.com"),
            ),
            ListTile(
              leading: Icon(Icons.web, color: Colors.teal),
              title: Text("Website"),
              subtitle: Text("www.matrimonial.com"),
            ),
            SizedBox(height: 20),

            // Footer text
            Text(
              "© 2025 Matrimonial App\nAll Rights Reserved",
              style: TextStyle(color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

