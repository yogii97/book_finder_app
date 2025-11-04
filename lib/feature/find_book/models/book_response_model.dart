import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'book_response_model.g.dart';

@JsonSerializable()
class BookResponse extends Equatable {
  BookResponse({
    required this.kind,
    required this.totalItems,
    required this.items,
  });

  final String? kind;
  static const String kindKey = "kind";

  final int? totalItems;
  static const String totalItemsKey = "totalItems";

  final List<Item>? items;
  static const String itemsKey = "items";


  BookResponse copyWith({
    String? kind,
    int? totalItems,
    List<Item>? items,
  }) {
    return BookResponse(
      kind: kind ?? this.kind,
      totalItems: totalItems ?? this.totalItems,
      items: items ?? this.items,
    );
  }

  factory BookResponse.fromJson(Map<String, dynamic> json) => _$BookResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BookResponseToJson(this);

  @override
  List<Object?> get props => [
    kind, totalItems, items, ];
}

@JsonSerializable()
class Item extends Equatable {
  Item({
    required this.kind,
    required this.id,
    required this.etag,
    required this.selfLink,
    required this.volumeInfo,
    required this.saleInfo,
    required this.accessInfo,
    required this.searchInfo,
  });

  final String? kind;
  static const String kindKey = "kind";

  final String? id;
  static const String idKey = "id";

  final String? etag;
  static const String etagKey = "etag";

  final String? selfLink;
  static const String selfLinkKey = "selfLink";

  final VolumeInfo? volumeInfo;
  static const String volumeInfoKey = "volumeInfo";

  final SaleInfo? saleInfo;
  static const String saleInfoKey = "saleInfo";

  final AccessInfo? accessInfo;
  static const String accessInfoKey = "accessInfo";

  final SearchInfo? searchInfo;
  static const String searchInfoKey = "searchInfo";


  Item copyWith({
    String? kind,
    String? id,
    String? etag,
    String? selfLink,
    VolumeInfo? volumeInfo,
    SaleInfo? saleInfo,
    AccessInfo? accessInfo,
    SearchInfo? searchInfo,
  }) {
    return Item(
      kind: kind ?? this.kind,
      id: id ?? this.id,
      etag: etag ?? this.etag,
      selfLink: selfLink ?? this.selfLink,
      volumeInfo: volumeInfo ?? this.volumeInfo,
      saleInfo: saleInfo ?? this.saleInfo,
      accessInfo: accessInfo ?? this.accessInfo,
      searchInfo: searchInfo ?? this.searchInfo,
    );
  }

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);

  Map<String, dynamic> toJson() => _$ItemToJson(this);

  @override
  List<Object?> get props => [
    kind, id, etag, selfLink, volumeInfo, saleInfo, accessInfo, searchInfo, ];
}

@JsonSerializable()
class AccessInfo extends Equatable {
  AccessInfo({
    required this.country,
    required this.viewability,
    required this.embeddable,
    required this.publicDomain,
    required this.textToSpeechPermission,
    required this.epub,
    required this.pdf,
    required this.webReaderLink,
    required this.accessViewStatus,
    required this.quoteSharingAllowed,
  });

  final String? country;
  static const String countryKey = "country";

  final String? viewability;
  static const String viewabilityKey = "viewability";

  final bool? embeddable;
  static const String embeddableKey = "embeddable";

  final bool? publicDomain;
  static const String publicDomainKey = "publicDomain";

  final String? textToSpeechPermission;
  static const String textToSpeechPermissionKey = "textToSpeechPermission";

  final Epub? epub;
  static const String epubKey = "epub";

  final Epub? pdf;
  static const String pdfKey = "pdf";

  final String? webReaderLink;
  static const String webReaderLinkKey = "webReaderLink";

  final String? accessViewStatus;
  static const String accessViewStatusKey = "accessViewStatus";

  final bool? quoteSharingAllowed;
  static const String quoteSharingAllowedKey = "quoteSharingAllowed";


  AccessInfo copyWith({
    String? country,
    String? viewability,
    bool? embeddable,
    bool? publicDomain,
    String? textToSpeechPermission,
    Epub? epub,
    Epub? pdf,
    String? webReaderLink,
    String? accessViewStatus,
    bool? quoteSharingAllowed,
  }) {
    return AccessInfo(
      country: country ?? this.country,
      viewability: viewability ?? this.viewability,
      embeddable: embeddable ?? this.embeddable,
      publicDomain: publicDomain ?? this.publicDomain,
      textToSpeechPermission: textToSpeechPermission ?? this.textToSpeechPermission,
      epub: epub ?? this.epub,
      pdf: pdf ?? this.pdf,
      webReaderLink: webReaderLink ?? this.webReaderLink,
      accessViewStatus: accessViewStatus ?? this.accessViewStatus,
      quoteSharingAllowed: quoteSharingAllowed ?? this.quoteSharingAllowed,
    );
  }

  factory AccessInfo.fromJson(Map<String, dynamic> json) => _$AccessInfoFromJson(json);

  Map<String, dynamic> toJson() => _$AccessInfoToJson(this);

  @override
  List<Object?> get props => [
    country, viewability, embeddable, publicDomain, textToSpeechPermission, epub, pdf, webReaderLink, accessViewStatus, quoteSharingAllowed, ];
}

@JsonSerializable()
class Epub extends Equatable {
  Epub({
    required this.isAvailable,
    required this.acsTokenLink,
  });

  final bool? isAvailable;
  static const String isAvailableKey = "isAvailable";

  final String? acsTokenLink;
  static const String acsTokenLinkKey = "acsTokenLink";


  Epub copyWith({
    bool? isAvailable,
    String? acsTokenLink,
  }) {
    return Epub(
      isAvailable: isAvailable ?? this.isAvailable,
      acsTokenLink: acsTokenLink ?? this.acsTokenLink,
    );
  }

  factory Epub.fromJson(Map<String, dynamic> json) => _$EpubFromJson(json);

  Map<String, dynamic> toJson() => _$EpubToJson(this);

  @override
  List<Object?> get props => [
    isAvailable, acsTokenLink, ];
}

@JsonSerializable()
class SaleInfo extends Equatable {
  SaleInfo({
    required this.country,
    required this.saleability,
    required this.isEbook,
    required this.listPrice,
    required this.retailPrice,
    required this.buyLink,
    required this.offers,
  });

  final String? country;
  static const String countryKey = "country";

  final String? saleability;
  static const String saleabilityKey = "saleability";

  final bool? isEbook;
  static const String isEbookKey = "isEbook";

  final SaleInfoListPrice? listPrice;
  static const String listPriceKey = "listPrice";

  final SaleInfoListPrice? retailPrice;
  static const String retailPriceKey = "retailPrice";

  final String? buyLink;
  static const String buyLinkKey = "buyLink";

  final List<Offer>? offers;
  static const String offersKey = "offers";


  SaleInfo copyWith({
    String? country,
    String? saleability,
    bool? isEbook,
    SaleInfoListPrice? listPrice,
    SaleInfoListPrice? retailPrice,
    String? buyLink,
    List<Offer>? offers,
  }) {
    return SaleInfo(
      country: country ?? this.country,
      saleability: saleability ?? this.saleability,
      isEbook: isEbook ?? this.isEbook,
      listPrice: listPrice ?? this.listPrice,
      retailPrice: retailPrice ?? this.retailPrice,
      buyLink: buyLink ?? this.buyLink,
      offers: offers ?? this.offers,
    );
  }

  factory SaleInfo.fromJson(Map<String, dynamic> json) => _$SaleInfoFromJson(json);

  Map<String, dynamic> toJson() => _$SaleInfoToJson(this);

  @override
  List<Object?> get props => [
    country, saleability, isEbook, listPrice, retailPrice, buyLink, offers, ];
}

@JsonSerializable()
class SaleInfoListPrice extends Equatable {
  SaleInfoListPrice({
    required this.amount,
    required this.currencyCode,
  });

  final double? amount;
  static const String amountKey = "amount";

  final String? currencyCode;
  static const String currencyCodeKey = "currencyCode";


  SaleInfoListPrice copyWith({
    double? amount,
    String? currencyCode,
  }) {
    return SaleInfoListPrice(
      amount: amount ?? this.amount,
      currencyCode: currencyCode ?? this.currencyCode,
    );
  }

  factory SaleInfoListPrice.fromJson(Map<String, dynamic> json) => _$SaleInfoListPriceFromJson(json);

  Map<String, dynamic> toJson() => _$SaleInfoListPriceToJson(this);

  @override
  List<Object?> get props => [
    amount, currencyCode, ];
}

@JsonSerializable()
class Offer extends Equatable {
  Offer({
    required this.finskyOfferType,
    required this.listPrice,
    required this.retailPrice,
  });

  final int? finskyOfferType;
  static const String finskyOfferTypeKey = "finskyOfferType";

  final OfferListPrice? listPrice;
  static const String listPriceKey = "listPrice";

  final OfferListPrice? retailPrice;
  static const String retailPriceKey = "retailPrice";


  Offer copyWith({
    int? finskyOfferType,
    OfferListPrice? listPrice,
    OfferListPrice? retailPrice,
  }) {
    return Offer(
      finskyOfferType: finskyOfferType ?? this.finskyOfferType,
      listPrice: listPrice ?? this.listPrice,
      retailPrice: retailPrice ?? this.retailPrice,
    );
  }

  factory Offer.fromJson(Map<String, dynamic> json) => _$OfferFromJson(json);

  Map<String, dynamic> toJson() => _$OfferToJson(this);

  @override
  List<Object?> get props => [
    finskyOfferType, listPrice, retailPrice, ];
}

@JsonSerializable()
class OfferListPrice extends Equatable {
  OfferListPrice({
    required this.amountInMicros,
    required this.currencyCode,
  });

  final int? amountInMicros;
  static const String amountInMicrosKey = "amountInMicros";

  final String? currencyCode;
  static const String currencyCodeKey = "currencyCode";


  OfferListPrice copyWith({
    int? amountInMicros,
    String? currencyCode,
  }) {
    return OfferListPrice(
      amountInMicros: amountInMicros ?? this.amountInMicros,
      currencyCode: currencyCode ?? this.currencyCode,
    );
  }

  factory OfferListPrice.fromJson(Map<String, dynamic> json) => _$OfferListPriceFromJson(json);

  Map<String, dynamic> toJson() => _$OfferListPriceToJson(this);

  @override
  List<Object?> get props => [
    amountInMicros, currencyCode, ];
}

@JsonSerializable()
class SearchInfo extends Equatable {
  SearchInfo({
    required this.textSnippet,
  });

  final String? textSnippet;
  static const String textSnippetKey = "textSnippet";


  SearchInfo copyWith({
    String? textSnippet,
  }) {
    return SearchInfo(
      textSnippet: textSnippet ?? this.textSnippet,
    );
  }

  factory SearchInfo.fromJson(Map<String, dynamic> json) => _$SearchInfoFromJson(json);

  Map<String, dynamic> toJson() => _$SearchInfoToJson(this);

  @override
  List<Object?> get props => [
    textSnippet, ];
}

@JsonSerializable()
class VolumeInfo extends Equatable {
  VolumeInfo({
    required this.title,
    required this.authors,
    required this.publisher,
    required this.publishedDate,
    required this.description,
    required this.industryIdentifiers,
    required this.readingModes,
    required this.pageCount,
    required this.printType,
    required this.categories,
    required this.maturityRating,
    required this.allowAnonLogging,
    required this.contentVersion,
    required this.panelizationSummary,
    required this.imageLinks,
    required this.language,
    required this.previewLink,
    required this.infoLink,
    required this.canonicalVolumeLink,
    required this.subtitle,
    required this.averageRating,
    required this.ratingsCount,
  });

  final String? title;
  static const String titleKey = "title";

  final List<String>? authors;
  static const String authorsKey = "authors";

  final String? publisher;
  static const String publisherKey = "publisher";

  final DateTime? publishedDate;
  static const String publishedDateKey = "publishedDate";

  final String? description;
  static const String descriptionKey = "description";

  final List<IndustryIdentifier>? industryIdentifiers;
  static const String industryIdentifiersKey = "industryIdentifiers";

  final ReadingModes? readingModes;
  static const String readingModesKey = "readingModes";

  final int? pageCount;
  static const String pageCountKey = "pageCount";

  final String? printType;
  static const String printTypeKey = "printType";

  final List<String>? categories;
  static const String categoriesKey = "categories";

  final String? maturityRating;
  static const String maturityRatingKey = "maturityRating";

  final bool? allowAnonLogging;
  static const String allowAnonLoggingKey = "allowAnonLogging";

  final String? contentVersion;
  static const String contentVersionKey = "contentVersion";

  final PanelizationSummary? panelizationSummary;
  static const String panelizationSummaryKey = "panelizationSummary";

  final ImageLinks? imageLinks;
  static const String imageLinksKey = "imageLinks";

  final String? language;
  static const String languageKey = "language";

  final String? previewLink;
  static const String previewLinkKey = "previewLink";

  final String? infoLink;
  static const String infoLinkKey = "infoLink";

  final String? canonicalVolumeLink;
  static const String canonicalVolumeLinkKey = "canonicalVolumeLink";

  final String? subtitle;
  static const String subtitleKey = "subtitle";

  final int? averageRating;
  static const String averageRatingKey = "averageRating";

  final int? ratingsCount;
  static const String ratingsCountKey = "ratingsCount";


  VolumeInfo copyWith({
    String? title,
    List<String>? authors,
    String? publisher,
    DateTime? publishedDate,
    String? description,
    List<IndustryIdentifier>? industryIdentifiers,
    ReadingModes? readingModes,
    int? pageCount,
    String? printType,
    List<String>? categories,
    String? maturityRating,
    bool? allowAnonLogging,
    String? contentVersion,
    PanelizationSummary? panelizationSummary,
    ImageLinks? imageLinks,
    String? language,
    String? previewLink,
    String? infoLink,
    String? canonicalVolumeLink,
    String? subtitle,
    int? averageRating,
    int? ratingsCount,
  }) {
    return VolumeInfo(
      title: title ?? this.title,
      authors: authors ?? this.authors,
      publisher: publisher ?? this.publisher,
      publishedDate: publishedDate ?? this.publishedDate,
      description: description ?? this.description,
      industryIdentifiers: industryIdentifiers ?? this.industryIdentifiers,
      readingModes: readingModes ?? this.readingModes,
      pageCount: pageCount ?? this.pageCount,
      printType: printType ?? this.printType,
      categories: categories ?? this.categories,
      maturityRating: maturityRating ?? this.maturityRating,
      allowAnonLogging: allowAnonLogging ?? this.allowAnonLogging,
      contentVersion: contentVersion ?? this.contentVersion,
      panelizationSummary: panelizationSummary ?? this.panelizationSummary,
      imageLinks: imageLinks ?? this.imageLinks,
      language: language ?? this.language,
      previewLink: previewLink ?? this.previewLink,
      infoLink: infoLink ?? this.infoLink,
      canonicalVolumeLink: canonicalVolumeLink ?? this.canonicalVolumeLink,
      subtitle: subtitle ?? this.subtitle,
      averageRating: averageRating ?? this.averageRating,
      ratingsCount: ratingsCount ?? this.ratingsCount,
    );
  }

  factory VolumeInfo.fromJson(Map<String, dynamic> json) => _$VolumeInfoFromJson(json);

  Map<String, dynamic> toJson() => _$VolumeInfoToJson(this);

  @override
  List<Object?> get props => [
    title, authors, publisher, publishedDate, description, industryIdentifiers, readingModes, pageCount, printType, categories, maturityRating, allowAnonLogging, contentVersion, panelizationSummary, imageLinks, language, previewLink, infoLink, canonicalVolumeLink, subtitle, averageRating, ratingsCount, ];
}

@JsonSerializable()
class ImageLinks extends Equatable {
  ImageLinks({
    required this.smallThumbnail,
    required this.thumbnail,
  });

  final String? smallThumbnail;
  static const String smallThumbnailKey = "smallThumbnail";

  final String? thumbnail;
  static const String thumbnailKey = "thumbnail";


  ImageLinks copyWith({
    String? smallThumbnail,
    String? thumbnail,
  }) {
    return ImageLinks(
      smallThumbnail: smallThumbnail ?? this.smallThumbnail,
      thumbnail: thumbnail ?? this.thumbnail,
    );
  }

  factory ImageLinks.fromJson(Map<String, dynamic> json) => _$ImageLinksFromJson(json);

  Map<String, dynamic> toJson() => _$ImageLinksToJson(this);

  @override
  List<Object?> get props => [
    smallThumbnail, thumbnail, ];
}

@JsonSerializable()
class IndustryIdentifier extends Equatable {
  IndustryIdentifier({
    required this.type,
    required this.identifier,
  });

  final String? type;
  static const String typeKey = "type";

  final String? identifier;
  static const String identifierKey = "identifier";


  IndustryIdentifier copyWith({
    String? type,
    String? identifier,
  }) {
    return IndustryIdentifier(
      type: type ?? this.type,
      identifier: identifier ?? this.identifier,
    );
  }

  factory IndustryIdentifier.fromJson(Map<String, dynamic> json) => _$IndustryIdentifierFromJson(json);

  Map<String, dynamic> toJson() => _$IndustryIdentifierToJson(this);

  @override
  List<Object?> get props => [
    type, identifier, ];
}

@JsonSerializable()
class PanelizationSummary extends Equatable {
  PanelizationSummary({
    required this.containsEpubBubbles,
    required this.containsImageBubbles,
  });

  final bool? containsEpubBubbles;
  static const String containsEpubBubblesKey = "containsEpubBubbles";

  final bool? containsImageBubbles;
  static const String containsImageBubblesKey = "containsImageBubbles";


  PanelizationSummary copyWith({
    bool? containsEpubBubbles,
    bool? containsImageBubbles,
  }) {
    return PanelizationSummary(
      containsEpubBubbles: containsEpubBubbles ?? this.containsEpubBubbles,
      containsImageBubbles: containsImageBubbles ?? this.containsImageBubbles,
    );
  }

  factory PanelizationSummary.fromJson(Map<String, dynamic> json) => _$PanelizationSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$PanelizationSummaryToJson(this);

  @override
  List<Object?> get props => [
    containsEpubBubbles, containsImageBubbles, ];
}

@JsonSerializable()
class ReadingModes extends Equatable {
  ReadingModes({
    required this.text,
    required this.image,
  });

  final bool? text;
  static const String textKey = "text";

  final bool? image;
  static const String imageKey = "image";


  ReadingModes copyWith({
    bool? text,
    bool? image,
  }) {
    return ReadingModes(
      text: text ?? this.text,
      image: image ?? this.image,
    );
  }

  factory ReadingModes.fromJson(Map<String, dynamic> json) => _$ReadingModesFromJson(json);

  Map<String, dynamic> toJson() => _$ReadingModesToJson(this);

  @override
  List<Object?> get props => [
    text, image, ];
}
