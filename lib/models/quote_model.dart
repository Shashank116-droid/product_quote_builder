class ClientInfo {
  String name;
  String address;
  String reference;
  DateTime quoteDate;

  ClientInfo({
    required this.name,
    required this.address,
    required this.reference,
    required this.quoteDate,
  });

  ClientInfo.empty()
      : name = '',
        address = '',
        reference = '',
        quoteDate = DateTime.now();
}

class QuoteItem {
  String productName;
  int quantity;
  double rate;
  double discount;
  double taxPercent;
  bool isTaxInclusive;

  QuoteItem({
    required this.productName,
    required this.quantity,
    required this.rate,
    this.discount = 0.0,
    this.taxPercent = 0.0,
    this.isTaxInclusive = false,
  });

  double get itemTotal {
    double baseAmount = (rate - discount) * quantity;
    if (isTaxInclusive) {
      return baseAmount;
    } else {
      return baseAmount + (baseAmount * taxPercent / 100);
    }
  }

  double get itemSubtotal {
    return (rate - discount) * quantity;
  }

  double get itemTax {
    if (isTaxInclusive) {
      return itemSubtotal * taxPercent / (100 + taxPercent);
    } else {
      return itemSubtotal * taxPercent / 100;
    }
  }
}

class Quote {
  ClientInfo clientInfo;
  List<QuoteItem> items;
  bool isTaxInclusive;
  QuoteStatus status;

  Quote({
    required this.clientInfo,
    required this.items,
    this.isTaxInclusive = false,
    this.status = QuoteStatus.draft,
  });

  double get subtotal {
    return items.fold(0.0, (sum, item) => sum + item.itemSubtotal);
  }

  double get totalTax {
    return items.fold(0.0, (sum, item) => sum + item.itemTax);
  }

  double get grandTotal {
    return subtotal + totalTax;
  }
}

enum QuoteStatus {
  draft,
  sent,
  accepted,
}
