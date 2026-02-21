import 'package:flutter/material.dart';
import 'package:portfolio_flutter/styles/style.dart';
import 'package:portfolio_flutter/widgets/site_logo.dart';

class HeaderMobile extends StatelessWidget {
  const HeaderMobile({super.key, this.onLogoTap, this.onMenuTap});
  final VoidCallback? onLogoTap;
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: EdgeInsets.fromLTRB(20, 15, 20, 5),
      padding: EdgeInsets.only(left: 20),
      decoration: kHeaderDecoration,
      child: Row(
        children: [
          SiteLogo(onTap: onLogoTap),
          const Spacer(),
          IconButton(onPressed: onMenuTap, icon: const Icon(Icons.menu)),
          SizedBox(width: 15),
        ],
      ),
    );
  }
}
