import 'package:flutter/material.dart';
import '../widgets/customCard.dart';
import '../widgets/financeCard.dart';
import '../widgets/transactionsCard.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
                      CircleAvatar(
                        radius: 25,
                        backgroundImage: NetworkImage(
                          "https://i.pinimg.com/736x/0b/97/6f/0b976f0a7aa1aa43870e1812eee5a55d.jpg",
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
                children: const [
                  Text(
                    "CARDS",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey,
                    ),
                  ),
                  Row(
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
                    cardNumber: '*** 4433',
                    date: '02/30',
                    gradientColors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                    cardType: 'VISA',
                  ),
                  CustomCard(
                    title: "Credit card",
                    amount: "\$2,400",
                    cardNumber: "*** 4567",
                    date: "05/30",
                    gradientColors: [Color(0xFF000000), Color(0xFF434343)],
                    cardType: 'VISA',
                  ),
                  CustomCard(
                    title: "Credit card",
                    amount: "\$2,400",
                    cardNumber: "*** 4567",
                    date: "05/30",
                    gradientColors: [Colors.indigo, Colors.lightBlueAccent],
                    cardType: 'VISA',
                  ),
                  CustomCard(
                    title: "Credit card",
                    amount: "\$2,400",
                    cardNumber: "*** 4567",
                    date: "05/30",
                    gradientColors: [Colors.cyan, Colors.blueAccent],
                    cardType: 'VISA',
                  ),
                  CustomCard(
                    title: "Credit card",
                    amount: "\$2,400",
                    cardNumber: "*** 4567",
                    date: "05/30",
                    gradientColors: [Colors.pink, Colors.purpleAccent],
                    cardType: 'VISA',
                  ),
                  CustomCard(
                    title: "Credit card",
                    amount: "\$2,400",
                    cardNumber: "*** 4567",
                    date: "05/30",
                    gradientColors: [Colors.green, Colors.teal],
                    cardType: 'VISA',
                  ),
                  CustomCard(
                    title: "Credit card",
                    amount: "\$2,400",
                    cardNumber: "*** 4567",
                    date: "05/30",
                    gradientColors: [Colors.blue, Colors.purple],
                    cardType: 'VISA',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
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
                    title: 'Finance analysis',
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
                  FinanceCard(
                    title: 'Bills',
                    logo: 'bills.png',
                    color: 0xFFf7971e,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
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
