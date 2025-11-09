import 'package:flutter/material.dart';
import 'package:starlyte/model/address/address_dto.dart';
import 'package:starlyte/view/helper_widget/address/address_banner.dart';

class AddressListview extends StatelessWidget {
  final List<AddressDto> addressDtoList;
  final bool isCheckOut;
  const AddressListview({
    super.key,
    required this.addressDtoList,
    this.isCheckOut = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(),
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemCount: addressDtoList.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        return AddressBanner(
          addressDto: addressDtoList[index],
          isCheckOut: isCheckOut,
        );
      },
    );
  }
}
