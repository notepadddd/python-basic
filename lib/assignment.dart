import 'package:flutter/material.dart';

class Assignment extends StatelessWidget {
  const Assignment({super.key});

  Widget menuTitle(IconData icon,String title){
    return ListTile(
      leading: Icon(icon, color: Colors.green,),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 10,),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: 1500,
        width: 300,
        child: SingleChildScrollView(
          child: Center(
            child : Container(
              width: 300,
              color: const Color.fromARGB(255, 255, 255, 255),
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/profile_picture.png'),
              ),
              const SizedBox(height: 20),
              Text(
                "Note Pad",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              Text("California, USA", style: TextStyle(fontSize: 10)),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 41, 224, 28),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(children: [Text("Balace"), Text("0000")]),
                    Expanded(child: VerticalDivider(thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0),
                      child: Column(children: [Text("Orders"), Text("10")]),
                    ),
                    Expanded(child: Divider(thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0),
                      child: Column(
                        children: [Text("Total Spent"), Text("0000")],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 5,),
              menuTitle(Icons.person,"Personal information"),
              menuTitle(Icons.shopping_bag, "Your Order"),
              menuTitle(Icons.favorite, "Your Favourite"),
              menuTitle(Icons.payment, "Payment"),
              menuTitle(Icons.store, "Recommended Shops"),
              menuTitle(Icons.location_on,"Nearest Shop"),
              menuTitle(Icons.logout,"Logout"),
            ],
          ),
        ),
      ),
      ),
    ),
  );
  }
}
