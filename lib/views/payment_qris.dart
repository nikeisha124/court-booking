import 'package:court_booking/views/payment_successful.dart';
import 'package:court_booking/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentQris extends StatelessWidget {
  const PaymentQris({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Payment Method",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 2,
        surfaceTintColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Payment Amount",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              Text(
                "Rp 55.000",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 25
              ),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey.shade300,
                ),
                child: Icon(Icons.qr_code, size: 200),
              ),
              SizedBox(
                height: 20,
              ),
              Text("Scan the QR code to complete your payment",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                  )),
                  Text("Point your camera at the QR code to scan and complete your payment",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey.shade500,
                      )),
                      SizedBox(
                        height: 10,                  
                      ),
                      Text(
                        "Open your m-banking or e-wallet app, select the QR code payment option, and scan the code to complete your payment",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: Colors.grey.shade600,
                        ),
                      ),
                      SizedBox( height: 20,),
                      CustomButton(
                        textButton: "I have completed the payment",
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentSuccess(),)
                          );
                        }
                        
                      ),
            ],
          ),
        ),
      ),
    );
  }
}