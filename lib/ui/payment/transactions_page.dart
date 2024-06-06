import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_collage/image_collage.dart';
import 'package:jaanor/api/order/order_call.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/transaction_item.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/ui/basket/order_util.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/app_progress_indicator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';

class TransactionsPage extends StatefulWidget {
  const TransactionsPage({Key? key}) : super(key: key);

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  final OrderCall orderCall = GetIt.instance.get<OrderCall>();
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  late UserItem? userItem;
  bool isLoading = false;
  List<TransactionItem> transactions = [];
  List<String> loadedPages = [];
  String nextUrl = "";

  @override
  void initState() {
    userItem = null;
    userItemProvider.list().then((value) {
      setState(() {
        userItem = value.first;
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
    super.initState();
  }

  void _uiReady(BuildContext buildContext) {
    _allTransactions(AppResourses.appStrings.orderTransactionUrl, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.subBar(
        leadingAction: () {
          Navigator.of(context).pop();
        },
        title: "Transactions",
      ),
      body: _parentView(),
    );
  }

  Widget _parentView() {
    return SingleChildScrollView(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AppProgressIndicator().inderminateProgress(isLoading),
        _transactionsView()
      ],
    ));
  }

  Widget _transactionsView() {
    return Container(
        margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
        child: ListView.separated(
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            return _transactionItemView(index);
          },
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(
              height: 16,
              color: Colors.transparent,
            );
          },
          itemCount: transactions.length,
        ));
  }

  void _transactionDetail(TransactionItem item) {
    AppPopupDialog(buildContext: context)
        .presentTransactionDetailView(item, () {});
  }

  Widget _transactionItemView(int index) {
    TransactionItem transactionItem = transactions[index];
    return GestureDetector(
      onTap: () {
        _transactionDetail(transactionItem);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration:
            BoxDecoration(border: Border.all(color: Colors.grey.withAlpha(40))),
        child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                    height: 50,
                    width: 50,
                    child: ImageCollage(
                      showMoreTextStyle: GoogleFonts.montserrat(
                          color: Colors.white, fontSize: 12),
                      noImageTextStyle: GoogleFonts.montserrat(
                          color: Colors.black, fontSize: 12),
                      images: transactionItem.invoiceItem!.orderItem!.items
                          .map((item) => Img(image: item.imageUrl!))
                          .toList(),
                      onClick: (clickedImage, images) {},
                    )),
              ),
              Expanded(
                  child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                child: Text.rich(
                  TextSpan(
                    text: "${transactionItem.invoiceItem?.orderItem?.name}\n",
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                          text:
                              "INV#.${transactionItem.invoiceItem?.invoiceNumber}",
                          style: GoogleFonts.montserrat(
                            fontSize: 12,
                            color: AppResourses.appColors.grayColor,
                          )),
                    ],
                  ),
                ),
              )),
              Container(
                padding: const EdgeInsets.all(8),
                child: Text.rich(
                  textAlign: TextAlign.end,
                  TextSpan(
                    text:
                        "${transactionItem.currency} ${transactionItem.debitAmount}\n",
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                          text: OrderUtil.parseFullOrderDate(
                              transactionItem.date ?? ""),
                          style: GoogleFonts.montserrat(
                            fontSize: 12,
                            color: AppResourses.appColors.grayColor,
                          )),
                    ],
                  ),
                ),
              ),
            ]),
      ),
    );
  }

  void _allTransactions(String url, bool isMore) {
    loadedPages.add(url);
    var request = ApiRequest(url: url, data: {"search_text": ""});
    setState(() {
      isLoading = true;
    });
    orderCall.transactions(request).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((value) {
      setState(() {
        transactions.addAll(value.list ?? []);
        nextUrl = value.nextUrl ?? "";
      });
    }).onError((error, stackTrace) {});
  }
}
