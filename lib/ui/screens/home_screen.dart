import 'package:flutter/material.dart';
import 'add_cards_screen.dart';
import '../widgets/customCard.dart';
import '../widgets/financeCard.dart';
import '../widgets/transactionsCard.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> userCards = [];

  String _maskCardNumber(String number) {
    if (number.length <= 4) return number;
    String last4 = number.substring(number.length - 4);
    return '***$last4';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 25,
                        backgroundImage: NetworkImage(
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4YreOWfDX3kK-QLAbAL4ufCPc84ol2MA8Xg&s",
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        "Hello, Arafath",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 23,
                        ),
                      ),
                    ],
                  ),
                  Image.asset("assets/notification.png", height: 25),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Total balance",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    "\$8,260",
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "CARDS",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey,
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      final newCard = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddCardScreen(),
                        ),
                      );

                      if (newCard != null) {
                        setState(() {
                          userCards.add(newCard);
                        });
                      }
                    },
                    child: const Row(
                      children: [
                        Text(
                          "Add",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff9B79F1),
                          ),
                        ),
                        Icon(Icons.add, size: 19, color: Color(0xff9B79F1)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  CustomCard(
                    title: 'Credit card',
                    amount: '\$5,230',
                    cardNumber: _maskCardNumber('1234567812344433'),
                    date: '02/30',
                    gradientColors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                    cardType: 'VISA',
                  ),
                  const SizedBox(width: 10),

                  for (var card in userCards)
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: CustomCard(
                        title: card["title"] ?? '',
                        amount: "\$${card["amount"] ?? '0'}",
                        cardNumber: _maskCardNumber(card["cardNumber"] ?? ''),
                        date: card["date"] ?? '',
                        gradientColors: card["gradientColors"] != null
                            ? List<Color>.from(card["gradientColors"])
                            : [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                        cardType: card["cardType"] ?? 'VISA',
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: const [
                  Text(
                    "FINANCE",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: const [
                  FinanceCard(
                    title: 'My Bonuses',
                    logo: 'bonuses.png',
                    color: 0xff9B79F1,
                  ),
                  FinanceCard(
                    title: 'Finance',
                    logo: 'finance.png',
                    color: 0xFF667eea,
                  ),
                  FinanceCard(
                    title: 'Payment',
                    logo: 'payment.png',
                    color: 0xFF6dd5ed,
                  ),
                  FinanceCard(
                    title: 'Offers',
                    logo: 'offers.png',
                    color: 0xFFff416c,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.1),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
              ),
              child: Column(
                children: const [
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "LAST TRANSACTIONS",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Colors.grey,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              "See all",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff9B79F1),
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 19,
                              color: Color(0xff9B79F1),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  TransactionsCard(
                    title: 'Supermarket',
                    date: 'Oct 4, 15:37',
                    logo: 'shoping.png',
                    amount: "-50",
                    status: 'payment',
                  ),
                  TransactionsCard(
                    title: "ABCD Bank",
                    date: "Oct 3, 10:29",
                    logo: "add_money.png",
                    amount: "+100",
                    status: "deposit",
                  ),
                  TransactionsCard(
                    title: "Netflix Subscription",
                    date: "Oct 3, 10:20",
                    logo: "netflix.png",
                    amount: "-20",
                    status: "Paid",
                  ),
                  TransactionsCard(
                    title: "Salary Deposit",
                    date: "Oct 1, 16:30",
                    logo: "salary.png",
                    amount: "+500",
                    status: "Received",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
