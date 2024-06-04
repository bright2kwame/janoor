import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:jaanor/api/order/order_call.dart';
import 'package:jaanor/common/app_enums.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/ui/common/app_fullscreen_progree_view.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MakePaymentPage extends StatefulWidget {
  final String url;
  final String transactionId;
  const MakePaymentPage(
      {super.key, required this.url, required this.transactionId});
  @override
  State<MakePaymentPage> createState() => _MakePaymentPageState();
}

class _MakePaymentPageState extends State<MakePaymentPage> {
  Timer? _timer;
  final OrderCall orderCall = GetIt.instance.get<OrderCall>();
  WebViewController? webViewController;
  @override
  void initState() {
    webViewController = null;
    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
    super.initState();
  }

  void _uiReady(BuildContext buildContext) {
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {
            print("Started: " + url);
          },
          onPageFinished: (String url) {
            print("Ended: " + url);
            _checkPaymentStatus();
          },
          onHttpError: (HttpResponseError error) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
    setState(() {});
    _timer = Timer.periodic(const Duration(seconds: 15), (Timer timer) {
      _checkPaymentStatus();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _checkPaymentStatus() {
    var request = ApiRequest(
        url: AppResourses.appStrings.transactionStatusUrl,
        data: {"transaction_id": widget.transactionId});
    orderCall.checkPaymentStatus(request).whenComplete(() {}).then((value) {
      if (value.result!.toLowerCase() ==
          PaymentStatus.success.name.toLowerCase()) {
        _timer?.cancel();
        _showMessage();
      }
    }).onError((error, stackTrace) {});
  }

  void _showMessage() {
    AppPopupDialog(buildContext: context).presentDailog(
        "Payment made successfully for order with reference: ${widget.transactionId}. If you have any trouble leave us a message in the support section on your profile page ☺.",
        onCompleted: () {
      Navigator.of(context).pop(true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.subBar(
        leadingAction: () {
          Navigator.of(context).pop();
        },
        title: "Make Payment",
      ),
      backgroundColor: AppResourses.appColors.whiteColor,
      body: SafeArea(
        child: _paymentView(),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }

  Widget _paymentView() {
    return webViewController == null
        ? const AppFullScreenProgressView(message: "Just a moment")
        : WebViewWidget(controller: webViewController!);
  }
}
