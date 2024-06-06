import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_collage/image_collage.dart';
import 'package:jaanor/api/order/order_call.dart';
import 'package:jaanor/common/app_enums.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/invoice_item.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/ui/basket/order_util.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/app_progress_indicator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';

class InvoicesPage extends StatefulWidget {
  const InvoicesPage({Key? key}) : super(key: key);

  @override
  State<InvoicesPage> createState() => _InvoicesPageState();
}

class _InvoicesPageState extends State<InvoicesPage> {
  final OrderCall orderCall = GetIt.instance.get<OrderCall>();
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  late UserItem? userItem;
  bool isLoading = false;
  List<InvoiceItem> invoices = [];
  String nextUrl = "";
  List<String> loadedPages = [];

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
    _allOrders(AppResourses.appStrings.orderInvoicesUrl, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.subBar(
        leadingAction: () {
          Navigator.of(context).pop();
        },
        title: "My Invoices",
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
        _invoicesView()
      ],
    ));
  }

  Widget _invoicesView() {
    return Container(
        margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
        child: ListView.separated(
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            return _invoiveItemView(index);
          },
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(
              height: 16,
              color: Colors.transparent,
            );
          },
          itemCount: invoices.length,
        ));
  }

  void _invoiceDetail(InvoiceItem invoiceItem) {
    AppPopupDialog(buildContext: context)
        .presentInvoiceDetailView(invoiceItem, () {});
  }

  Widget _invoiveItemView(int index) {
    InvoiceItem invoiceItem = invoices[index];
    return GestureDetector(
      onTap: () {
        _invoiceDetail(invoiceItem);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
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
                      images: invoiceItem.orderItem!.items
                          .map((item) => Img(image: item.imageUrl!))
                          .toList(),
                      onClick: (clickedImage, images) {},
                    )),
              ),
              Expanded(
                  child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Text.rich(
                  TextSpan(
                    text: '${invoiceItem.orderItem!.name}\n',
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                          text:
                              'Invoice #${invoiceItem.invoiceNumber} - ${OrderUtil.parseOrderDate(invoiceItem.orderItem!.createdDate!)}',
                          style: GoogleFonts.montserrat(
                            fontSize: 14,
                            color: AppResourses.appColors.grayColor,
                          )),
                    ],
                  ),
                ),
              )),
              Container(
                padding: const EdgeInsets.all(12),
                child: Text.rich(
                  TextSpan(
                    text:
                        '${invoiceItem.currency} ${invoiceItem.totalAmount}\n',
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                          text: invoiceItem.status,
                          style: GoogleFonts.montserrat(
                            fontSize: 14,
                            color: invoiceItem.status!.toLowerCase() ==
                                    InvoiceStatus.paid.name
                                ? Colors.green
                                : Colors.red,
                          )),
                    ],
                  ),
                ),
              ),
            ]),
      ),
    );
  }

  void _allOrders(String url, bool isMore) {
    var request = ApiRequest(url: url, data: {"search_text": ""});
    setState(() {
      isLoading = true;
    });
    orderCall.invoices(request).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((value) {
      setState(() {
        invoices.addAll(value.list ?? []);
        nextUrl = value.nextUrl ?? "";
      });
    }).onError((error, stackTrace) {});
  }
}
