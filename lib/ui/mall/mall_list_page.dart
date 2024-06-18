import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/api/product/product_call.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/product_brand_item.dart';
import 'package:jaanor/model/product_category_item.dart';
import 'package:jaanor/model/product_item.dart';
import 'package:jaanor/model/product_variant_item.dart';
import 'package:jaanor/model/selected_order_item.dart';
import 'package:jaanor/ui/basket/order_preview_page.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/app_progress_indicator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/debouncer.dart';
import 'package:simple_toast_message/simple_toast.dart';

class MallListPage extends StatefulWidget {
  final bool includeAppBar;
  const MallListPage({super.key, required this.includeAppBar});

  @override
  State<MallListPage> createState() => _MallListPageState();
}

class _MallListPageState extends State<MallListPage> {
  final TextEditingController _searchController = TextEditingController();
  List<ProductCategoryItem> categories = [
    ProductCategoryItem(id: "", name: "All")
  ];
  List<ProductItem> items = [];
  List<ProductBrandItem> brands = [];
  int currentCategory = 0;
  ProductBrandItem? currentBrand;
  bool isLoading = false;
  var productCall = GetIt.instance.get<ProductCall>();
  List<SelectedOrderItem> selectedItems = [];

  @override
  void initState() {
    super.initState();
    currentBrand = null;
    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
  }

  Future<void> _uiReady(BuildContext buildContext) async {
    _getCategory(AppResourses.appStrings.categoryUrl, "");
    _getBrands(AppResourses.appStrings.brandsUrl, "");
    _getProducts(AppResourses.appStrings.productsUrl, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.includeAppBar
          ? CustomAppBar.blankBar(
              title: "Place Order",
              backgroundColor: Colors.white,
            )
          : null,
      backgroundColor: AppResourses.appColors.whiteColor,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: selectedItems.isEmpty
          ? Container()
          : Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              child: ElevatedButton(
                onPressed: _previewOrder,
                style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(44),
                    shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.zero)),
                    backgroundColor: AppResourses.appColors.secondaryColor),
                child: Text(
                  "Create Basket (${selectedItems.length})",
                  style: GoogleFonts.montserrat(
                      color: AppResourses.appColors.whiteColor),
                ),
              ),
            ),
      body: _mainView(),
    );
  }

  void _previewOrder() {
    AppNavigate(context).navigateWidgetPush(
      OrderPreviewPage(
        items: selectedItems,
        isOnboarding: widget.includeAppBar,
      ),
      callback: (isDone) {
        if (isDone) {
          setState(() {
            selectedItems.clear();
          });
        }
      },
    );
  }

  final _debouncer = Debouncer(milliseconds: 300);

  Widget _mainView() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppProgressIndicator().inderminateProgress(isLoading,
              color: AppResourses.appColors.secondaryColor),
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 12, bottom: 12, left: 12, right: 4),
                  child: TextFormField(
                    controller: _searchController,
                    keyboardType: TextInputType.text,
                    style: GoogleFonts.montserrat(
                        fontSize: 16, color: Colors.black),
                    onChanged: (value) {
                      _debouncer.run(() {
                        _startSearching();
                      });
                    },
                    decoration: AppInputDecorator.searchInputDecoration(
                        "Search Name", _startSearching,
                        trailingIcon: Icons.done),
                  ),
                ),
              ),
              Container(
                height: 48,
                decoration: BoxDecoration(
                    border: Border.all(
                        color: AppResourses.appColors.secondaryColor)),
                margin: const EdgeInsets.only(right: 12),
                child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: brands.isNotEmpty ? _displayBrands : null,
                    icon: Image.asset(
                      AppResourses.appImages.iconMixer,
                      width: 24,
                      color: AppResourses.appColors.secondaryColor,
                    )),
              )
            ],
          ),
          _categoryListView(),
          _itemListView()
        ],
      ),
    );
  }

  void _startSearching() {
    String text = _searchController.text.trim();
    if (text.isNotEmpty) {
      _getProducts(AppResourses.appStrings.productsUrl, false);
    }
  }

  void _getCategory(String url, String text) {
    setState(() {
      isLoading = true;
    });
    var authRequest = ApiRequest(url: url, data: {"search_text": text});
    productCall.categories(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      setState(() {
        categories.addAll(result.list!);
      });
    }).onError((error, stackTrace) {});
  }

  void _getProducts(String url, bool isMore) {
    setState(() {
      isLoading = true;
    });
    var authRequest = ApiRequest(url: url, data: {
      "search_text": _searchController.text.toString(),
      "brand_id": currentBrand?.id ?? "",
      "category_id": categories[currentCategory].id,
      "shop_id": ""
    });
    productCall.products(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      setState(() {
        if (isMore) {
          items.addAll(result.list ?? []);
        } else {
          items = result.list!;
        }
      });
    }).onError((error, stackTrace) {});
  }

  void _getBrands(String url, String text) {
    setState(() {
      isLoading = true;
    });
    var authRequest = ApiRequest(url: url, data: {"search_text": text});
    productCall.brands(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      setState(() {
        brands = result.list!;
      });
    }).onError((error, stackTrace) {});
  }

  Widget _categoryListView() {
    return Container(
        height: 40,
        margin: const EdgeInsets.only(top: 0, left: 12, right: 12),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          primary: false,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            return _categoryItemView(index);
          },
          separatorBuilder: (BuildContext context, int index) {
            return const SizedBox(
              width: 2,
            );
          },
          itemCount: categories.length,
        ));
  }

  Widget _categoryItemView(int index) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: currentCategory == index
              ? AppResourses.appColors.secondaryColor
              : AppResourses.appColors.secondaryColor.withAlpha(100),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          )),
      onPressed: () {
        setState(() {
          currentCategory = index;
        });
        _getProducts(AppResourses.appStrings.productsUrl, false);
      },
      child: Text(
        categories[index].name!,
        style: GoogleFonts.montserrat(
            color: currentCategory == index
                ? AppResourses.appColors.whiteColor
                : Colors.black),
      ),
    );
  }

  void _displayBrands() {
    AppPopupDialog(buildContext: context).presentBrandsFilterView(
        context, brands, actionTaken: (ProductBrandItem item) {
      setState(() {
        currentBrand = item;
      });
      _getProducts(AppResourses.appStrings.productsUrl, false);
    });
  }

  void _displayVariants(ProductItem item) {
    AppPopupDialog(buildContext: context).presentVariantsView(context, item,
        actionTaken: (ProductVariantItem variant) {
      _handleSelection(item, variant);
    });
  }

  void _handleSelection(ProductItem item, ProductVariantItem variant) {
    List<SelectedOrderItem> itemsFound = selectedItems
        .where((product) =>
            product.product.id == item.id && product.variant.id == variant.id)
        .toList();
    if (itemsFound.isEmpty) {
      SelectedOrderItem selectedOrderItem =
          SelectedOrderItem(product: item, variant: variant, quantity: 1.0);
      setState(() {
        selectedItems.add(selectedOrderItem);
      });
    } else {
      double existingItemCount = itemsFound.first.quantity;
      int existingItemPosition = selectedItems.indexOf(itemsFound.first);
      selectedItems[existingItemPosition].quantity =
          selectedItems[existingItemPosition].quantity + existingItemCount;
    }

    SimpleToast.showSuccessToast(context, "Jaanor", "Added to basket");
  }

  Widget _itemListView() {
    return Container(
      margin: const EdgeInsets.only(top: 8, left: 12, right: 12),
      child: GridView.builder(
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        primary: false,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 0.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 1, mainAxisExtent: 250),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return _basketItemWidget(index);
        },
      ),
    );
  }

  Widget _basketItemWidget(int pos) {
    ProductItem productItem = items[pos];
    ProductVariantItem productVariantItem = items[pos].variants!.first;
    ProductBrandItem brandItem = items[pos].brand;
    return Container(
      margin: const EdgeInsets.all(2),
      decoration:
          BoxDecoration(border: Border.all(color: Colors.grey.withAlpha(40))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Image.network(
              productItem.imageUrl ?? "",
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          ListTile(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
            title: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
              child: Text(
                productItem.name ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.montserrat(
                    color: AppResourses.appColors.darkColor, fontSize: 18),
              ),
            ),
            trailing: SizedBox(
              width: 30,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(30, 30),
                    elevation: 0,
                    backgroundColor: AppResourses.appColors.grayColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0),
                    )),
                onPressed: () {
                  _displayVariants(productItem);
                },
                child: Text(
                  "+",
                  style: GoogleFonts.montserrat(
                      color: AppResourses.appColors.whiteColor),
                ),
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
              child: Text.rich(
                TextSpan(
                  text:
                      '${productVariantItem.currency} ${productVariantItem.pricePerItem} / ',
                  style: GoogleFonts.montserrat(
                      fontSize: 15, color: AppResourses.appColors.primaryColor),
                  children: <TextSpan>[
                    TextSpan(
                        text: '${productVariantItem.name}',
                        style: GoogleFonts.montserrat(
                          fontSize: 15,
                          color: AppResourses.appColors.darkColor,
                        )),
                    TextSpan(
                        text: '\nBrand: ${brandItem.name}',
                        style: GoogleFonts.montserrat(
                          fontSize: 14,
                          color: AppResourses.appColors.grayColor,
                        )),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
