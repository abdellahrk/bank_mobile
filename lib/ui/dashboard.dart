import 'package:bank/main.dart';
import 'package:bank/service/api_service.dart';
import 'package:bank/service/user_service.dart';
import 'package:bank/util/colors.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:signals/signals_flutter.dart';

class Dashboard extends StatefulWidget {
  const new({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  void initState() {
    _loadData();
    super.initState();
  }

  Future<void> _loadData() async {
    await Future.wait([
      getIt<ApiService>().healthCheck(),
      getIt<UserService>().getProfile(),
      getIt<UserService>().getTransactions(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.fromLTRB(13, 0, 13, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SignalBuilder(
                      builder: (context) {
                        if (getIt<UserService>().loading.value) {
                          return Text("Loading...");
                        }
                        if (getIt<UserService>().profile.value == null) {
                          return Text("Loading...");
                        }
                        return Row(
                          children: [
                            CircleAvatar(),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  getIt<UserService>().profile.value!.fullName,
                                ),
                                Text(
                                  "Current Account",
                                  style: TextStyle(fontSize: 7),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                    Row(children: [Icon(Icons.notifications)]),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  "Hello,",
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: colorPrimary,
                  ),
                ),
                SignalBuilder(
                  builder: (context) {
                    return Text(
                      getIt<UserService>().profile.value!.fullName.split(
                        " ",
                      )[0],
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: colorPrimary,
                      ),
                    );
                  },
                ),
                SizedBox(height: 19),
                Center(
                  child: Column(
                    children: [
                      Text(
                        "Total Balance",
                        style: TextStyle(
                          fontSize: 15,
                          fontFamily: "Roboto",
                          color: colorPrimary,
                        ),
                      ),
                      SignalBuilder(
                        builder: (context) {
                          if (getIt<UserService>().loading.value) {
                            return Text("Loading...");
                          }
                          return Text(
                            "\$ ${getIt<UserService>().profile.value!.balance}",
                            style: TextStyle(
                              fontSize: 45,
                              fontWeight: FontWeight.bold,
                              color: colorPrimary,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 19),
                quickLinks(),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Recent Transactions",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "View all",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                for (int i = 0; i < 3; i++) _transactionCard(),
                SizedBox(height: 20),
                SizedBox(
                  height: 100,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Card(
                        semanticContainer: true,
                        clipBehavior: Clip.antiAlias,
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Column(
                            mainAxisSize: .min,
                            children: [
                              Icon(Icons.credit_card),
                              SizedBox(height: 10),
                              Text(
                                "Credit Card",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: colorPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(width: 10);
                    },
                    itemCount: 4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget quickLinks() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      Card(
        color: pureYellow,
        elevation: 2.0,
        margin: EdgeInsets.all(5),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Icon(Icons.money, color: pureGreen),
              SizedBox(width: 5),
              Text("Top up", style: TextStyle(fontSize: 17, color: black)),
            ],
          ),
        ),
      ),
      Card(
        color: pureYellow,
        elevation: 2.0,
        margin: EdgeInsets.all(5),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Icon(Icons.call_made),
              SizedBox(width: 3),
              Text("Send", style: TextStyle(fontSize: 17)),
            ],
          ),
        ),
      ),
      Card(
        color: pureYellow,
        elevation: 2.0,
        margin: EdgeInsets.all(5),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Icon(Icons.payment),
              SizedBox(width: 3),
              Text("Receive", style: TextStyle(fontSize: 17)),
            ],
          ),
        ),
      ),
    ],
  );
}

Widget _transactionCard() {
  return Card(
    color: colorPrimary,
    borderOnForeground: true,
    elevation: 2.0,
    margin: EdgeInsets.all(5),
    child: Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(),
              SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Money Transfer", style: TextStyle(color: white)),
                  Text("22, Aug 2026", style: TextStyle(color: white)),
                ],
              ),
            ],
          ),
          Text("\$12,000", style: TextStyle(color: white)),
        ],
      ),
    ),
  );
}
