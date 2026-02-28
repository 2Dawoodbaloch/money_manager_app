enum TransactionType{
  inflow,outflow
}

enum ItemCategoryType{
  payments,grocery,fashion
}

class UserInfo {
  final String userName;
  final String totalBalance;
  final String inflow;
  final String outflow;
  final List<Transactions> transactions;

  const UserInfo({required this.userName,
    required this.totalBalance,
    required this.inflow,
    required this.outflow,
    required this.transactions});

}


class Transactions {
  final ItemCategoryType categoryType;
  final TransactionType transactionType;
  final String itemImage;
  final String itemCategoryName;
  final String itemName;
  final String amount;
  final String date;

  const Transactions({
    required this.categoryType,
    required this.transactionType,
    required this.itemImage,
    required this.itemCategoryName,
    required this.itemName,
    required this.amount,
    required this.date});

}


List<Transactions> transaction1 = [
  Transactions(
      categoryType: ItemCategoryType.fashion,
      transactionType: TransactionType.outflow,
      itemImage: "assets/images/shoes.png",
      itemCategoryName: "Shoes",
      itemName: "Nike",
      amount: "\$40.00",
      date: "Aug 26"),
  Transactions(
      categoryType: ItemCategoryType.fashion,
      transactionType: TransactionType.outflow,
      itemImage: "assets/images/car.png",
      itemCategoryName: "bag",
      itemName: "gucci",
      amount: "\$20.00",
      date: "March 26"),
];

List<Transactions> transaction2 = [
  Transactions(
      categoryType: ItemCategoryType.payments,
      transactionType: TransactionType.inflow,
      itemImage: "assets/images/trousers.png",
      itemCategoryName: "Payment",
      itemName: "transfer from eden",
      amount: "\$9000.00",
      date: "july 26"),
  Transactions(
      categoryType: ItemCategoryType.grocery,
      transactionType: TransactionType.outflow,
      itemImage: "assets/images/tshirt.png",
      itemCategoryName: "food",
      itemName: "chicken",
      amount: "\$60.00",
      date: "April 26"),
];


final userData = UserInfo(
    userName: "Jacob",
    totalBalance: "\$6070",
    inflow: "\$4000",
    outflow: "\$2000",
    transactions: transaction1);




