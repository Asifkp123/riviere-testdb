import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Models/newProductModel.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';

class AddOtherProductDropDown extends StatelessWidget {
  String region, from;

  AddOtherProductDropDown(
      {super.key, required this.region, required this.from});

  @override
  Widget build(BuildContext context) {
    print(region);
    print("regionregion");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<CustomerCareWebMainProvider>(
        builder: (context2, admin, child) {
      return Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider, child) {
          print(provider.couponsListNewForPhoneOrder.toString() +
              "sdadsdewdfwedw");
          return from == "phoneorder" ||
                  from == "new connection" ||
                  from == "shift location" ||
                  from == "edit customer" ||
                  from == "existing customer" ||
                  from == "new customer" ||
                  from == ""
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Products",
                          fontSize: 12,
                          fontweight: wt500,
                          color: blue3F9D,
                        ),
                        const SizedBox(
                          width: 250,
                        ),
                        InkWell(
                          onTap: () {
                            provider.toggleAddOtherProducts();
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text_Widget(
                                text: provider.showAddOtherProducts
                                    ? "View Less"
                                    : "View More",
                                fontSize: 12,
                                fontweight: wt500,
                                color: blue3F9D,
                              ),
                              Icon(
                                provider.showAddOtherProducts
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                size: 16,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (provider.showAddOtherProducts)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sizedBoxHT10,
                          _buildCategory(
                              'five gallon bottle',
                              provider.fiveGallonListNew,
                              width,
                              height,
                              context),
                          sizedBoxHT10,
                          _buildCategoryForPhoneOrder(
                              "Coupons",
                              provider.couponsListNewForPhoneOrder,
                              width,
                              height,
                              context),
                          sizedBoxHT10,
                          _buildCategory(
                              "Pet Bottles",
                              provider.petBottlesListNew,
                              width,
                              height,
                              context),
                          sizedBoxHT10,
                          _buildCategory(
                              "Accessories",
                              provider.accessoriesListNew,
                              width,
                              height,
                              context),
                          sizedBoxHT10,
                          _buildCategory("Others", provider.othersListNew,
                              width, height, context),
                        ],
                      ),
                  ],
                )
              : Column(
                  children: [
                    provider.isDropdownVisible
                        ? Container(
                            width: provider.isDropdownVisible ? width : 150,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding:
                                  const EdgeInsets.only(left: 18, bottom: 18),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: "Select Product",
                                        fontSize: font14,
                                        color: blue3F9D,
                                        fontweight: wt600,
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          Icons.close,
                                          color: Colors.black,
                                          size: 16,
                                        ),
                                        onPressed: provider.toggleDropdown,
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT10,
                                  // _buildCategory(
                                  //     "Coupons",
                                  //     [
                                  //       '28 bottle + Cooler',
                                  //       '28 bottle',
                                  //       '58 bottle',
                                  //       '11 bottle'
                                  //       // "Buy 28 Bottle Cooler",
                                  //       // "Buy 58 Bottle",
                                  //       // "Buy 28 Bottle"
                                  //     ],
                                  //     width,
                                  //     height,
                                  //     context),
                                  // _buildCouponCategory("Coupons", context),

                                  sizedBoxHT10,
                                  _buildCategory(
                                      "Accessories",
                                      provider.accessoriesListNew,
                                      width,
                                      height,
                                      context),
                                  // _buildCategory("Accessories", admin.accessoriesNames, width, height, context),
                                  sizedBoxHT10,
                                  _buildCategory(
                                      "Pet Bottles",
                                      provider.petBottlesListNew,
                                      width,
                                      height,
                                      context),
                                  sizedBoxHT10,
                                  _buildCategory(
                                      "Others",
                                      provider.othersListNew,
                                      width,
                                      height,
                                      context),
                                ],
                              ),
                            ),
                          )
                        : InkWell(
                            onTap: provider.toggleDropdown,
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                    text: "Add other product",
                                    fontSize: font13,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                  sizedBoxWT5,
                                  Icon(
                                    Icons.add,
                                    color: blue3F9D,
                                    size: 14,
                                  ),
                                  sizedBoxWT10,
                                ],
                              ),
                            ),
                          ),
                  ],
                );
        },
      );
    });
  }

  Widget _buildCategory(
    String title,
    List<NewProduct> items,
    double width,
    double height,
    BuildContext context,
  ) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(
              text: title,
              fontSize: font12,
              color: black1111,
              fontweight: wt400,
            ),
            sizedBoxHT3,
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children:
              items
                  .where((item) => !(title == "Accessories" &&
                  (item.productName.toLowerCase() == 'filled five gallon bottle' ||
                      item.productName.toLowerCase() == 'serviced hot and cool dispenser' ||
                      item.productName.toLowerCase() == 'damaged hot and cool dispenser')))
              // items
              //     .where((item) => !(title == "Accessories" &&
              //         item.productName.toLowerCase() ==
              //             'filled five gallon bottle'))
                  .map((item) {
                bool isSelected = provider.isProductSelected(item.productId);

                // Get price based on region
                final priceData = item.productPrices[region] ??
                    ProductPrice(price: 0.0, offerPrice: 0.0, offPrice: 0.0);
                final price = priceData.price;

                return InkWell(
                  onTap: () {
                    print("jdhkjdfjk" + price.toString());
                    provider.addProductForCC(
                      item.productId,
                      item.productName,
                      title,
                      region,
                    );

                    provider.toggleDropdown();
                  },
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 50),
                    width: 270,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color:
                          isSelected ? const Color(0xFFE9F6FF) : Colors.white,
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF0A84FF)
                            : Colors.grey.shade300,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                            height: 36,
                            width: 36,
                            decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.grey,
                                      blurRadius: 2,
                                      blurStyle: BlurStyle.outer)
                                ],
                                color: Colors.white,
                                border: Border.all(color: Colors.black26),
                                borderRadius: BorderRadius.circular(15)),
                            child: Image.network(
                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${item.productImage}",
                                width: 30,
                                height: 30)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: item.productName,
                                fontSize: font12,
                                fontweight: wt500,
                                color: black1111,
                                maxLine: 2,
                                textOverflow: TextOverflow.ellipsis,
                              ),
                              if (provider.isProductOutOfStock(
                                  item.productId, item.productName)) ...[
                                const SizedBox(height: 2),
                                Text_Widget(
                                  text: "Out of Stock",
                                  fontSize: 10,
                                  fontweight: wt600,
                                  color: Colors.red,
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text_Widget(
                          text: '${price % 1 == 0 ? price.toStringAsFixed(0) : price.toStringAsFixed(2)} AED',
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCategoryForPhoneOrder(
    String title,
    List<CouponModelNew> items,
    double width,
    double height,
    BuildContext context,
  ) {
    final sortedItems = List<CouponModelNew>.from(items)
      ..sort((a, b) => a.index.compareTo(b.index));

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(
              text: title,
              fontSize: font12,
              color: black1111,
              fontweight: wt400,
            ),
            sizedBoxHT3,
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: sortedItems.map((item) {
                bool isSelected =
                    provider.isCoupenProductSelected(item.couponId);

                // // Get price based on region
                // final priceData = item.productPrices[region] ?? ProductPrice(price: 0.0, offerPrice: 0.0, offPrice: 0.0);
                // final price =  priceData.price;

                return InkWell(
                  onTap: () {
                    print("hksjkd");
                    provider.addCoupenProductForCC(
                      item.couponId,
                      item.name,
                      "coupons",
                    );

                    provider.toggleDropdown();
                  },
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 50),
                    width: 270,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color:
                          isSelected ? const Color(0xFFE9F6FF) : Colors.white,
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF0A84FF)
                            : Colors.grey.shade300,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                            height: 36,
                            width: 36,
                            decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.grey,
                                      blurRadius: 2,
                                      blurStyle: BlurStyle.outer)
                                ],
                                color: Colors.white,
                                border: Border.all(color: Colors.black26),
                                borderRadius: BorderRadius.circular(15)),
                            child: Image.network(
                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${item.couponImage}",
                                width: 30,
                                height: 30)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: item.name,
                                fontSize: font12,
                                fontweight: wt500,
                                color: black1111,
                                maxLine: 2,
                                textOverflow: TextOverflow.ellipsis,
                              ),
                              if (provider.isProductOutOfStock(
                                  item.couponId, item.name)) ...[
                                const SizedBox(height: 2),
                                Text_Widget(
                                  text: "Out of Stock",
                                  fontSize: 10,
                                  fontweight: wt600,
                                  color: Colors.red,
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text_Widget(
                          text: '${item.couponPrice % 1 == 0 ? item.couponPrice.toStringAsFixed(0) : item.couponPrice.toStringAsFixed(2)} AED',
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }
}
