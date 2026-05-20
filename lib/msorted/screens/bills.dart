import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:msorted/components/top_bar.dart';
import 'package:msorted/msorted/components/billCard.dart';
import 'package:msorted/msorted/cubits/bills_cubit.dart';
import 'package:msorted/msorted/datasources/bills_remote_datasource.dart';
import 'package:msorted/msorted/models/bills_model.dart';
import 'package:msorted/msorted/screens/add_bill.dart';
import 'package:msorted/msorted/screens/home.dart';
import 'package:msorted/msorted/screens/mobile_recharge.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/error_handling/toaster.dart';
import 'package:msorted/utils/payments/razorpay.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key});

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> {
  List<BillOperator> billOperators = [];
  bool isLoading = false;
  late RazorpayService razorpayService;
  Bills? selectedBill;

  void handlePaymentSuccess(PaymentSuccessResponse response) async {
    print('razorpay response: $response');
    // Call Eko Pay bill API
    final res = await BillsRemoteDatasourceImpl().payBill(
      response.orderId!,
      selectedBill!.amount,
      selectedBill!.utilityAccNo,
      selectedBill!.customerContact,
      selectedBill!.operatorId,
    );

    setState(() {
      selectedBill = null;
    });
    if (res != null && res['success'] == true) {
      Toaster.success("Payment Successful: ${response.paymentId}");
      Navigator.pushNamed(context, mSortedHome.routeName);
    } else {
      Toaster.error("Payment verification failed");
    }
  }

  void handlePaymentError(PaymentFailureResponse response) {
    Toaster.error("Payment Failed: ${response.code} - ${response.message}");
  }

  void handleExternalWallet(ExternalWalletResponse response) {
    Toaster.warning("External Wallet Selected: ${response.walletName}");
  }

  @override
  void initState() {
    super.initState();

    fetchBills() async {
      setState(() {
        isLoading = true;
      });

      final bills = await BillsRemoteDatasourceImpl().listBills();

      if (bills != null && mounted) {
        BlocProvider.of<BillsCubit>(context).setBill(bills);
        setState(() {
          isLoading = false;
        });
      }
    }

    razorpayService = RazorpayService(
      handlePaymentSuccess: handlePaymentSuccess,
      handlePaymentError: handlePaymentError,
      handleExternalWallet: handleExternalWallet,
    );

    fetchBills();
  }

  @override
  void dispose() {
    super.dispose();
    razorpayService.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
          padding: EdgeInsets.only(
              top: AppSizes.appBarHeight, left: AppSizes.defaultSpace, right: AppSizes.defaultSpace),
          decoration: BoxDecoration(
            gradient: ColorPalate.mSortedBG,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TopBar(platformName: 'mSorted'),
              SizedBox(height: 10),

              Text('Bills & Payments', style: Theme.of(context).textTheme.headlineSmall),
              BlocBuilder<BillsCubit, List<Bills>>(
                builder: (context, state) {
                  if (state.isEmpty && !isLoading) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.65,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'No bills found.',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            Text('Click add bill to create one',
                                style: Theme.of(context).textTheme.labelMedium),
                          ],
                        ),
                      ),
                    );
                  }

                  return SizedBox(
                    height: MediaQuery.of(context).size.height * 0.65,
                    width: MediaQuery.of(context).size.width,
                    child: ListView.builder(
                      padding: EdgeInsets.only(top: 0),
                      physics: BouncingScrollPhysics(),
                      itemCount: state.isEmpty ? 6 : state.length,
                      scrollDirection: Axis.vertical,
                      itemBuilder: (context, index) {
                        return Skeletonizer(
                            enabled: isLoading,
                            child: BillCard2(
                                bill: state.isNotEmpty ? state[index] : null,
                                openCheckout: () => {
                                      if (state.isNotEmpty)
                                        razorpayService.createOrder(
                                          int.parse(state[index].amount.split('.').first),
                                          state[index].billerName,
                                          'Payment to ${state[index].billerName}',
                                          state[index].customerContact,
                                        )
                                    }));
                      },
                    ),
                  );
                },
              ),
              // Center(
              //   child: GestureDetector(
              //     onTap: () {
              //       localStorage.removeItem('bill_operators');
              //       setState(() {
              //         billOperators = [];
              //       });
              //       Toaster.success('All billers deleted');
              //     },
              //     child: Text(
              //       'Click to delete all billers',
              //       style: TextStyle(
              //           color: Colors.red, decoration: TextDecoration.underline, decorationColor: Colors.red),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
        floatingActionButton: Stack(
          children: [
            Positioned(
              bottom: 65,
              right: 0,
              child: FloatingActionButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                heroTag: 'mobile_recharge',
                onPressed: () => Navigator.pushNamed(context, MobileRechargeScreen.routeName),
                backgroundColor: ColorPalate.primaryColor,
                tooltip: 'Mobile Recharge',
                child: const Icon(
                  Icons.phone_android_outlined,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: FloatingActionButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                onPressed: () => Navigator.pushNamed(context, AddBillOperatorScreen.routeName),
                backgroundColor: ColorPalate.primaryColor,
                tooltip: 'Add Biller',
                heroTag: 'add_biller',
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ));
  }
}
