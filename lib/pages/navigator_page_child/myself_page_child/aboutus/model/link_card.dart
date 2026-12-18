// Modified by changan0617 for the independent FlyingKxz fork. See CHANGES.md.
class AboutLinkModel{
  String link;
  String title;
  String subText;
  final String? qqNumber;
  AboutLinkModel(this.link,this.title,this.subText) : qqNumber = null;

  AboutLinkModel.qq(String number, this.title, this.subText)
      : qqNumber = number,
        link = 'mqqapi://card/show_pslcard?src_type=internal&version=1&uin=$number&card_type=person&source=qrcode';
}