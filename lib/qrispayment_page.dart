import 'package:flutter/material.dart';

class QrispaymentPage extends StatelessWidget {
    QrispaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title:   Center(
          child: Text(
            "QRIS Payment",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding:   EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Bagian nominal pembayaran
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children:   [
                    Text(
                      "Payment Amount",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Rp 105.000",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                  ],
                ),
                  SizedBox(height: 30),

                // QRIS Container
                Container(
                  height: 250,
                  width: 250,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.grey[200],
                  ),
                  child: Center(
                    child: Image.asset(
                      "assets/icons/q.png",
                      height: 200,
                      width: 200,
                    ),
                  ),
                ),
                  SizedBox(height: 30),

                // Instruksi pembayaran
                Column(
                  children:   [
                    Text(
                      "Scan To Pay",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Point your camera at the QR code",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Open your mobile banking or e-wallet app and scan the QR code above to complete your payment",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                  SizedBox(height: 30),

                // Tombol "I Have Paid"
                Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.black,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/icons/chaked.png",
                        width: 15,
                        height: 15,
                      ),
                        SizedBox(width: 10),
                        Text(
                        "I Have Paid",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                  SizedBox(height: 15),

                // Tombol Share & Save
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          "assets/icons/share.png",
                          width: 15,
                          height: 15,
                        ),
                          SizedBox(width: 10),
                          Text(
                          "Share",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                      SizedBox(width: 30),
                    Row(
                      children: [
                        Image.asset(
                          "assets/icons/save.png",
                          width: 15,
                          height: 15,
                        ),
                          SizedBox(width: 10),  
                          Text(
                          "Save",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
