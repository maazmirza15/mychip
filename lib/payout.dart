

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class payout extends StatefulWidget {
  const payout({super.key});

  @override
  State<payout> createState() => _payoutState();
}

class _payoutState extends State<payout> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Column(
          children: [
            Stack(
              children: [
              Container(
                height: 200,
                width: 400,
                color: Colors.blue,
                child: Padding(
                  padding: const EdgeInsets.only(top:8.0,left: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.arrow_back,color: Colors.white,),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top:8.0,left: 16),
                        child: Row(
                          children: [
                            Text("Check Your",style: TextStyle(fontSize: 30,color: Colors.white),),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: Row(
                          children: [
                            Text("Payout",style: TextStyle(fontSize: 30,color: Colors.white),),
                          ],
                        ),
                      )
                    ],
                  ),
                ),

              ),
                Positioned(
                  top: 42,
                  height: 160,
                    right: 0,
                    child: Image.network("https://attic.sh/dxs2lj3awusrvhpzjpps7izb298m"))
              ],
            ),
            SizedBox(
              height: 2,
            ),
            Column(
              children: [
                Text("Partner ID:28700",style: TextStyle(color: Colors.blue,fontSize: 18),)
              ],
            ),
            Divider(),
            TabBar(
             labelStyle:TextStyle(fontSize: 20),
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.blue,
              tabs: [
                Tab( text: "Daily",height:30,),
                Tab( text: "Weekly"),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20.0,right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container( height: 30,
                      width: 30,

                      decoration: BoxDecoration(
                          color: Colors.white,
                          border:null ,
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(8),
                              topLeft: Radius.circular(8),
                              bottomRight: Radius.circular(8),
                              bottomLeft: Radius.circular(8)
                          )
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left:4),
                        child: Icon(Icons.arrow_back_ios,color: Colors.blue,size: 16,),
                      )),
                  Text("05 February 2024",style: TextStyle(fontSize: 20),),
                  Container( height: 30,
                      width: 30,

                      decoration: BoxDecoration(
                          color: Colors.white,
                          border:null ,
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(8),
                              topLeft: Radius.circular(8),
                              bottomRight: Radius.circular(8),
                              bottomLeft: Radius.circular(8)
                          )
                      ),
                      child: Center(
                          child: Icon(Icons.arrow_forward_ios,color: Colors.blue,size: 16,))),
                ],
              ),
            ),
            Divider(
              height: 40,
            ),
            Padding(padding: EdgeInsets.zero),
            Padding(
              padding: const EdgeInsets.only(left:14.0,right: 14),
              child: Container(
                height: 55,
                decoration:
                BoxDecoration(
                    color: Colors.white,
                    border:null ,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(8),
                        topLeft: Radius.circular(8),
                        bottomRight: Radius.circular(8),
                        bottomLeft: Radius.circular(8)
                    )
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Row(
                    children: [
                      Image.asset("assets/audio/bar-graph.png",height: 25,),
                      Padding(
                        padding: const EdgeInsets.only(left:20.0),
                        child: Text("check incentive slab",style: TextStyle(fontSize: 20),),
                      ),
                    ],
                  ),
                ),
                 Padding(
                   padding: const EdgeInsets.only(right: 20.0),
                   child: Icon(Icons.arrow_forward_ios,size: 16,),
                 )
                           ],
                ),
              ),
            ),
            Row(
              children: [
                Text("Daily Statics")
              ],
            ),
            Card(
              child: Column(
                children: [ListTile(
                  leading: Icon(Icons.currency_rupee_outlined),
                  title: Text("Trip Earning"),
                  trailing: Text("+ 2398.0"),
                )],
              ),
            )
          ],
        ),
      ),
    );
  }
}
