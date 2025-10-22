import 'package:cloud_firestore/cloud_firestore.dart';

enum TypeItem { INGRESO, GASTO }

class Item {
  String? id;
  TypeItem? typeItem;
  String? title;
  String? detail;
  String? category;
  double? amount;
  Timestamp? date;

  Item({
    this.id,
    this.typeItem,
    this.title,
    this.detail,
    this.category,
    this.amount,
    this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'detail': detail,
      'category': category,
      'amount': amount,
    };
  }

  Item fromMap(Map<String, dynamic> map, String id, TypeItem type) {
    return Item(
      id: id,
      title: map['title'] as String,
      detail: map['detail'] as String,
      category: map['category'] as String,
      amount: map['amount'] as double,
      date: map['date'] as Timestamp,
      typeItem: type,
    );
  }
}
