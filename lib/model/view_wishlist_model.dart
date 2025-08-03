// To parse this JSON data, do
//
//     final viewWishlistsModel = viewWishlistsModelFromJson(jsonString);

import 'dart:convert';

List<ViewWishlistsModel> viewWishlistsModelFromJson(String str) => List<ViewWishlistsModel>.from(json.decode(str).map((x) => ViewWishlistsModel.fromJson(x)));

String viewWishlistsModelToJson(List<ViewWishlistsModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ViewWishlistsModel {
  int? id;
  int? customerId;
  int? productId;
  DateTime? createdAt;
  DateTime? updatedAt;
  ProductFullInfo? productFullInfo;
  ProductFullInfoClass? viewWishlistsModelProductFullInfo;

  ViewWishlistsModel({
    this.id,
    this.customerId,
    this.productId,
    this.createdAt,
    this.updatedAt,
    this.productFullInfo,
    this.viewWishlistsModelProductFullInfo,
  });

  ViewWishlistsModel copyWith({
    int? id,
    int? customerId,
    int? productId,
    DateTime? createdAt,
    DateTime? updatedAt,
    ProductFullInfo? productFullInfo,
    ProductFullInfoClass? viewWishlistsModelProductFullInfo,
  }) =>
      ViewWishlistsModel(
        id: id ?? this.id,
        customerId: customerId ?? this.customerId,
        productId: productId ?? this.productId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        productFullInfo: productFullInfo ?? this.productFullInfo,
        viewWishlistsModelProductFullInfo: viewWishlistsModelProductFullInfo ?? this.viewWishlistsModelProductFullInfo,
      );

  factory ViewWishlistsModel.fromJson(Map<String, dynamic> json) => ViewWishlistsModel(
    id: json["id"],
    customerId: json["customer_id"],
    productId: json["product_id"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    productFullInfo: json["productFullInfo"] == null ? null : ProductFullInfo.fromJson(json["productFullInfo"]),
    viewWishlistsModelProductFullInfo: json["product_full_info"] == null ? null : ProductFullInfoClass.fromJson(json["product_full_info"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "customer_id": customerId,
    "product_id": productId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "productFullInfo": productFullInfo?.toJson(),
    "product_full_info": viewWishlistsModelProductFullInfo?.toJson(),
  };
}

class ProductFullInfo {
  int? id;
  String? addedBy;
  int? userId;
  String? name;
  String? slug;
  String? productType;
  List<CategoryId>? categoryIds;
  int? categoryId;
  int? subCategoryId;
  int? subSubCategoryId;
  int? brandId;
  String? unit;
  int? minQty;
  int? refundable;
  dynamic digitalProductType;
  String? digitalFileReady;
  dynamic digitalFileReadyStorageType;
  List<Image>? images;
  List<dynamic>? colorImage;
  String? thumbnail;
  String? thumbnailStorageType;
  String? previewFile;
  String? previewFileStorageType;
  dynamic featured;
  dynamic flashDeal;
  String? videoProvider;
  dynamic videoUrl;
  List<dynamic>? colors;
  int? variantProduct;
  List<dynamic>? attributes;
  List<dynamic>? choiceOptions;
  List<dynamic>? variation;
  List<dynamic>? digitalProductFileTypes;
  List<dynamic>? digitalProductExtensions;
  int? published;
  int? unitPrice;
  int? purchasePrice;
  int? tax;
  String? taxType;
  String? taxModel;
  int? discount;
  String? discountType;
  int? currentStock;
  int? minimumOrderQty;
  String? details;
  int? freeShipping;
  dynamic attachment;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? status;
  int? featuredStatus;
  String? metaTitle;
  String? metaDescription;
  dynamic metaImage;
  int? requestStatus;
  dynamic deniedNote;
  int? shippingCost;
  int? multiplyQty;
  dynamic tempShippingCost;
  dynamic isShippingCostUpdated;
  int? winter;
  int? spring;
  int? summer;
  int? fall;
  String? code;
  int? isReturnable;
  int? isShopTemporaryClose;
  FullUrl? thumbnailFullUrl;
  FullUrl? previewFileFullUrl;
  List<dynamic>? colorImagesFullUrl;
  FullUrl? metaImageFullUrl;
  List<FullUrl>? imagesFullUrl;
  FullUrl? digitalFileReadyFullUrl;
  List<dynamic>? translations;
  List<dynamic>? reviews;
  List<dynamic>? colorsFormatted;

  ProductFullInfo({
    this.id,
    this.addedBy,
    this.userId,
    this.name,
    this.slug,
    this.productType,
    this.categoryIds,
    this.categoryId,
    this.subCategoryId,
    this.subSubCategoryId,
    this.brandId,
    this.unit,
    this.minQty,
    this.refundable,
    this.digitalProductType,
    this.digitalFileReady,
    this.digitalFileReadyStorageType,
    this.images,
    this.colorImage,
    this.thumbnail,
    this.thumbnailStorageType,
    this.previewFile,
    this.previewFileStorageType,
    this.featured,
    this.flashDeal,
    this.videoProvider,
    this.videoUrl,
    this.colors,
    this.variantProduct,
    this.attributes,
    this.choiceOptions,
    this.variation,
    this.digitalProductFileTypes,
    this.digitalProductExtensions,
    this.published,
    this.unitPrice,
    this.purchasePrice,
    this.tax,
    this.taxType,
    this.taxModel,
    this.discount,
    this.discountType,
    this.currentStock,
    this.minimumOrderQty,
    this.details,
    this.freeShipping,
    this.attachment,
    this.createdAt,
    this.updatedAt,
    this.status,
    this.featuredStatus,
    this.metaTitle,
    this.metaDescription,
    this.metaImage,
    this.requestStatus,
    this.deniedNote,
    this.shippingCost,
    this.multiplyQty,
    this.tempShippingCost,
    this.isShippingCostUpdated,
    this.winter,
    this.spring,
    this.summer,
    this.fall,
    this.code,
    this.isReturnable,
    this.isShopTemporaryClose,
    this.thumbnailFullUrl,
    this.previewFileFullUrl,
    this.colorImagesFullUrl,
    this.metaImageFullUrl,
    this.imagesFullUrl,
    this.digitalFileReadyFullUrl,
    this.translations,
    this.reviews,
    this.colorsFormatted,
  });

  ProductFullInfo copyWith({
    int? id,
    String? addedBy,
    int? userId,
    String? name,
    String? slug,
    String? productType,
    List<CategoryId>? categoryIds,
    int? categoryId,
    int? subCategoryId,
    int? subSubCategoryId,
    int? brandId,
    String? unit,
    int? minQty,
    int? refundable,
    dynamic digitalProductType,
    String? digitalFileReady,
    dynamic digitalFileReadyStorageType,
    List<Image>? images,
    List<dynamic>? colorImage,
    String? thumbnail,
    String? thumbnailStorageType,
    String? previewFile,
    String? previewFileStorageType,
    dynamic featured,
    dynamic flashDeal,
    String? videoProvider,
    dynamic videoUrl,
    List<dynamic>? colors,
    int? variantProduct,
    List<dynamic>? attributes,
    List<dynamic>? choiceOptions,
    List<dynamic>? variation,
    List<dynamic>? digitalProductFileTypes,
    List<dynamic>? digitalProductExtensions,
    int? published,
    int? unitPrice,
    int? purchasePrice,
    int? tax,
    String? taxType,
    String? taxModel,
    int? discount,
    String? discountType,
    int? currentStock,
    int? minimumOrderQty,
    String? details,
    int? freeShipping,
    dynamic attachment,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? status,
    int? featuredStatus,
    String? metaTitle,
    String? metaDescription,
    dynamic metaImage,
    int? requestStatus,
    dynamic deniedNote,
    int? shippingCost,
    int? multiplyQty,
    dynamic tempShippingCost,
    dynamic isShippingCostUpdated,
    int? winter,
    int? spring,
    int? summer,
    int? fall,
    String? code,
    int? isReturnable,
    int? isShopTemporaryClose,
    FullUrl? thumbnailFullUrl,
    FullUrl? previewFileFullUrl,
    List<dynamic>? colorImagesFullUrl,
    FullUrl? metaImageFullUrl,
    List<FullUrl>? imagesFullUrl,
    FullUrl? digitalFileReadyFullUrl,
    List<dynamic>? translations,
    List<dynamic>? reviews,
    List<dynamic>? colorsFormatted,
  }) =>
      ProductFullInfo(
        id: id ?? this.id,
        addedBy: addedBy ?? this.addedBy,
        userId: userId ?? this.userId,
        name: name ?? this.name,
        slug: slug ?? this.slug,
        productType: productType ?? this.productType,
        categoryIds: categoryIds ?? this.categoryIds,
        categoryId: categoryId ?? this.categoryId,
        subCategoryId: subCategoryId ?? this.subCategoryId,
        subSubCategoryId: subSubCategoryId ?? this.subSubCategoryId,
        brandId: brandId ?? this.brandId,
        unit: unit ?? this.unit,
        minQty: minQty ?? this.minQty,
        refundable: refundable ?? this.refundable,
        digitalProductType: digitalProductType ?? this.digitalProductType,
        digitalFileReady: digitalFileReady ?? this.digitalFileReady,
        digitalFileReadyStorageType: digitalFileReadyStorageType ?? this.digitalFileReadyStorageType,
        images: images ?? this.images,
        colorImage: colorImage ?? this.colorImage,
        thumbnail: thumbnail ?? this.thumbnail,
        thumbnailStorageType: thumbnailStorageType ?? this.thumbnailStorageType,
        previewFile: previewFile ?? this.previewFile,
        previewFileStorageType: previewFileStorageType ?? this.previewFileStorageType,
        featured: featured ?? this.featured,
        flashDeal: flashDeal ?? this.flashDeal,
        videoProvider: videoProvider ?? this.videoProvider,
        videoUrl: videoUrl ?? this.videoUrl,
        colors: colors ?? this.colors,
        variantProduct: variantProduct ?? this.variantProduct,
        attributes: attributes ?? this.attributes,
        choiceOptions: choiceOptions ?? this.choiceOptions,
        variation: variation ?? this.variation,
        digitalProductFileTypes: digitalProductFileTypes ?? this.digitalProductFileTypes,
        digitalProductExtensions: digitalProductExtensions ?? this.digitalProductExtensions,
        published: published ?? this.published,
        unitPrice: unitPrice ?? this.unitPrice,
        purchasePrice: purchasePrice ?? this.purchasePrice,
        tax: tax ?? this.tax,
        taxType: taxType ?? this.taxType,
        taxModel: taxModel ?? this.taxModel,
        discount: discount ?? this.discount,
        discountType: discountType ?? this.discountType,
        currentStock: currentStock ?? this.currentStock,
        minimumOrderQty: minimumOrderQty ?? this.minimumOrderQty,
        details: details ?? this.details,
        freeShipping: freeShipping ?? this.freeShipping,
        attachment: attachment ?? this.attachment,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        status: status ?? this.status,
        featuredStatus: featuredStatus ?? this.featuredStatus,
        metaTitle: metaTitle ?? this.metaTitle,
        metaDescription: metaDescription ?? this.metaDescription,
        metaImage: metaImage ?? this.metaImage,
        requestStatus: requestStatus ?? this.requestStatus,
        deniedNote: deniedNote ?? this.deniedNote,
        shippingCost: shippingCost ?? this.shippingCost,
        multiplyQty: multiplyQty ?? this.multiplyQty,
        tempShippingCost: tempShippingCost ?? this.tempShippingCost,
        isShippingCostUpdated: isShippingCostUpdated ?? this.isShippingCostUpdated,
        winter: winter ?? this.winter,
        spring: spring ?? this.spring,
        summer: summer ?? this.summer,
        fall: fall ?? this.fall,
        code: code ?? this.code,
        isReturnable: isReturnable ?? this.isReturnable,
        isShopTemporaryClose: isShopTemporaryClose ?? this.isShopTemporaryClose,
        thumbnailFullUrl: thumbnailFullUrl ?? this.thumbnailFullUrl,
        previewFileFullUrl: previewFileFullUrl ?? this.previewFileFullUrl,
        colorImagesFullUrl: colorImagesFullUrl ?? this.colorImagesFullUrl,
        metaImageFullUrl: metaImageFullUrl ?? this.metaImageFullUrl,
        imagesFullUrl: imagesFullUrl ?? this.imagesFullUrl,
        digitalFileReadyFullUrl: digitalFileReadyFullUrl ?? this.digitalFileReadyFullUrl,
        translations: translations ?? this.translations,
        reviews: reviews ?? this.reviews,
        colorsFormatted: colorsFormatted ?? this.colorsFormatted,
      );

  factory ProductFullInfo.fromJson(Map<String, dynamic> json) => ProductFullInfo(
    id: json["id"],
    addedBy: json["added_by"],
    userId: json["user_id"],
    name: json["name"],
    slug: json["slug"],
    productType: json["product_type"],
    categoryIds: json["category_ids"] == null ? [] : List<CategoryId>.from(json["category_ids"]!.map((x) => CategoryId.fromJson(x))),
    categoryId: json["category_id"],
    subCategoryId: json["sub_category_id"],
    subSubCategoryId: json["sub_sub_category_id"],
    brandId: json["brand_id"],
    unit: json["unit"],
    minQty: json["min_qty"],
    refundable: json["refundable"],
    digitalProductType: json["digital_product_type"],
    digitalFileReady: json["digital_file_ready"],
    digitalFileReadyStorageType: json["digital_file_ready_storage_type"],
    images: json["images"] == null ? [] : List<Image>.from(json["images"]!.map((x) => Image.fromJson(x))),
    colorImage: json["color_image"] == null ? [] : List<dynamic>.from(json["color_image"]!.map((x) => x)),
    thumbnail: json["thumbnail"],
    thumbnailStorageType: json["thumbnail_storage_type"],
    previewFile: json["preview_file"],
    previewFileStorageType: json["preview_file_storage_type"],
    featured: json["featured"],
    flashDeal: json["flash_deal"],
    videoProvider: json["video_provider"],
    videoUrl: json["video_url"],
    colors: json["colors"] == null ? [] : List<dynamic>.from(json["colors"]!.map((x) => x)),
    variantProduct: json["variant_product"],
    attributes: json["attributes"] == null ? [] : List<dynamic>.from(json["attributes"]!.map((x) => x)),
    choiceOptions: json["choice_options"] == null ? [] : List<dynamic>.from(json["choice_options"]!.map((x) => x)),
    variation: json["variation"] == null ? [] : List<dynamic>.from(json["variation"]!.map((x) => x)),
    digitalProductFileTypes: json["digital_product_file_types"] == null ? [] : List<dynamic>.from(json["digital_product_file_types"]!.map((x) => x)),
    digitalProductExtensions: json["digital_product_extensions"] == null ? [] : List<dynamic>.from(json["digital_product_extensions"]!.map((x) => x)),
    published: json["published"],
    unitPrice: json["unit_price"],
    purchasePrice: json["purchase_price"],
    tax: json["tax"],
    taxType: json["tax_type"],
    taxModel: json["tax_model"],
    discount: json["discount"],
    discountType: json["discount_type"],
    currentStock: json["current_stock"],
    minimumOrderQty: json["minimum_order_qty"],
    details: json["details"],
    freeShipping: json["free_shipping"],
    attachment: json["attachment"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    status: json["status"],
    featuredStatus: json["featured_status"],
    metaTitle: json["meta_title"],
    metaDescription: json["meta_description"],
    metaImage: json["meta_image"],
    requestStatus: json["request_status"],
    deniedNote: json["denied_note"],
    shippingCost: json["shipping_cost"],
    multiplyQty: json["multiply_qty"],
    tempShippingCost: json["temp_shipping_cost"],
    isShippingCostUpdated: json["is_shipping_cost_updated"],
    winter: json["winter"],
    spring: json["spring"],
    summer: json["summer"],
    fall: json["fall"],
    code: json["code"],
    isReturnable: json["is_returnable"],
    isShopTemporaryClose: json["is_shop_temporary_close"],
    thumbnailFullUrl: json["thumbnail_full_url"] == null ? null : FullUrl.fromJson(json["thumbnail_full_url"]),
    previewFileFullUrl: json["preview_file_full_url"] == null ? null : FullUrl.fromJson(json["preview_file_full_url"]),
    colorImagesFullUrl: json["color_images_full_url"] == null ? [] : List<dynamic>.from(json["color_images_full_url"]!.map((x) => x)),
    metaImageFullUrl: json["meta_image_full_url"] == null ? null : FullUrl.fromJson(json["meta_image_full_url"]),
    imagesFullUrl: json["images_full_url"] == null ? [] : List<FullUrl>.from(json["images_full_url"]!.map((x) => FullUrl.fromJson(x))),
    digitalFileReadyFullUrl: json["digital_file_ready_full_url"] == null ? null : FullUrl.fromJson(json["digital_file_ready_full_url"]),
    translations: json["translations"] == null ? [] : List<dynamic>.from(json["translations"]!.map((x) => x)),
    reviews: json["reviews"] == null ? [] : List<dynamic>.from(json["reviews"]!.map((x) => x)),
    colorsFormatted: json["colors_formatted"] == null ? [] : List<dynamic>.from(json["colors_formatted"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "added_by": addedBy,
    "user_id": userId,
    "name": name,
    "slug": slug,
    "product_type": productType,
    "category_ids": categoryIds == null ? [] : List<dynamic>.from(categoryIds!.map((x) => x.toJson())),
    "category_id": categoryId,
    "sub_category_id": subCategoryId,
    "sub_sub_category_id": subSubCategoryId,
    "brand_id": brandId,
    "unit": unit,
    "min_qty": minQty,
    "refundable": refundable,
    "digital_product_type": digitalProductType,
    "digital_file_ready": digitalFileReady,
    "digital_file_ready_storage_type": digitalFileReadyStorageType,
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
    "color_image": colorImage == null ? [] : List<dynamic>.from(colorImage!.map((x) => x)),
    "thumbnail": thumbnail,
    "thumbnail_storage_type": thumbnailStorageType,
    "preview_file": previewFile,
    "preview_file_storage_type": previewFileStorageType,
    "featured": featured,
    "flash_deal": flashDeal,
    "video_provider": videoProvider,
    "video_url": videoUrl,
    "colors": colors == null ? [] : List<dynamic>.from(colors!.map((x) => x)),
    "variant_product": variantProduct,
    "attributes": attributes == null ? [] : List<dynamic>.from(attributes!.map((x) => x)),
    "choice_options": choiceOptions == null ? [] : List<dynamic>.from(choiceOptions!.map((x) => x)),
    "variation": variation == null ? [] : List<dynamic>.from(variation!.map((x) => x)),
    "digital_product_file_types": digitalProductFileTypes == null ? [] : List<dynamic>.from(digitalProductFileTypes!.map((x) => x)),
    "digital_product_extensions": digitalProductExtensions == null ? [] : List<dynamic>.from(digitalProductExtensions!.map((x) => x)),
    "published": published,
    "unit_price": unitPrice,
    "purchase_price": purchasePrice,
    "tax": tax,
    "tax_type": taxType,
    "tax_model": taxModel,
    "discount": discount,
    "discount_type": discountType,
    "current_stock": currentStock,
    "minimum_order_qty": minimumOrderQty,
    "details": details,
    "free_shipping": freeShipping,
    "attachment": attachment,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "status": status,
    "featured_status": featuredStatus,
    "meta_title": metaTitle,
    "meta_description": metaDescription,
    "meta_image": metaImage,
    "request_status": requestStatus,
    "denied_note": deniedNote,
    "shipping_cost": shippingCost,
    "multiply_qty": multiplyQty,
    "temp_shipping_cost": tempShippingCost,
    "is_shipping_cost_updated": isShippingCostUpdated,
    "winter": winter,
    "spring": spring,
    "summer": summer,
    "fall": fall,
    "code": code,
    "is_returnable": isReturnable,
    "is_shop_temporary_close": isShopTemporaryClose,
    "thumbnail_full_url": thumbnailFullUrl?.toJson(),
    "preview_file_full_url": previewFileFullUrl?.toJson(),
    "color_images_full_url": colorImagesFullUrl == null ? [] : List<dynamic>.from(colorImagesFullUrl!.map((x) => x)),
    "meta_image_full_url": metaImageFullUrl?.toJson(),
    "images_full_url": imagesFullUrl == null ? [] : List<dynamic>.from(imagesFullUrl!.map((x) => x.toJson())),
    "digital_file_ready_full_url": digitalFileReadyFullUrl?.toJson(),
    "translations": translations == null ? [] : List<dynamic>.from(translations!.map((x) => x)),
    "reviews": reviews == null ? [] : List<dynamic>.from(reviews!.map((x) => x)),
    "colors_formatted": colorsFormatted == null ? [] : List<dynamic>.from(colorsFormatted!.map((x) => x)),
  };
}

class CategoryId {
  String? id;
  int? position;

  CategoryId({
    this.id,
    this.position,
  });

  CategoryId copyWith({
    String? id,
    int? position,
  }) =>
      CategoryId(
        id: id ?? this.id,
        position: position ?? this.position,
      );

  factory CategoryId.fromJson(Map<String, dynamic> json) => CategoryId(
    id: json["id"],
    position: json["position"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "position": position,
  };
}

class FullUrl {
  String? key;
  String? path;
  int? status;

  FullUrl({
    this.key,
    this.path,
    this.status,
  });

  FullUrl copyWith({
    String? key,
    String? path,
    int? status,
  }) =>
      FullUrl(
        key: key ?? this.key,
        path: path ?? this.path,
        status: status ?? this.status,
      );

  factory FullUrl.fromJson(Map<String, dynamic> json) => FullUrl(
    key: json["key"],
    path: json["path"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "path": path,
    "status": status,
  };
}

class Image {
  String? imageName;
  String? storage;

  Image({
    this.imageName,
    this.storage,
  });

  Image copyWith({
    String? imageName,
    String? storage,
  }) =>
      Image(
        imageName: imageName ?? this.imageName,
        storage: storage ?? this.storage,
      );

  factory Image.fromJson(Map<String, dynamic> json) => Image(
    imageName: json["image_name"],
    storage: json["storage"],
  );

  Map<String, dynamic> toJson() => {
    "image_name": imageName,
    "storage": storage,
  };
}

class ProductFullInfoClass {
  int? id;
  String? addedBy;
  int? userId;
  String? name;
  String? slug;
  String? productType;
  String? categoryIds;
  int? categoryId;
  int? subCategoryId;
  int? subSubCategoryId;
  int? brandId;
  String? unit;
  int? minQty;
  int? refundable;
  dynamic digitalProductType;
  String? digitalFileReady;
  dynamic digitalFileReadyStorageType;
  String? images;
  String? colorImage;
  String? thumbnail;
  String? thumbnailStorageType;
  String? previewFile;
  String? previewFileStorageType;
  dynamic featured;
  dynamic flashDeal;
  String? videoProvider;
  dynamic videoUrl;
  String? colors;
  int? variantProduct;
  String? attributes;
  String? choiceOptions;
  String? variation;
  List<dynamic>? digitalProductFileTypes;
  List<dynamic>? digitalProductExtensions;
  int? published;
  int? unitPrice;
  int? purchasePrice;
  int? tax;
  String? taxType;
  String? taxModel;
  int? discount;
  String? discountType;
  int? currentStock;
  int? minimumOrderQty;
  String? details;
  int? freeShipping;
  dynamic attachment;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? status;
  int? featuredStatus;
  String? metaTitle;
  String? metaDescription;
  dynamic metaImage;
  int? requestStatus;
  dynamic deniedNote;
  int? shippingCost;
  int? multiplyQty;
  dynamic tempShippingCost;
  dynamic isShippingCostUpdated;
  int? winter;
  int? spring;
  int? summer;
  int? fall;
  String? code;
  int? isReturnable;
  int? isShopTemporaryClose;
  FullUrl? thumbnailFullUrl;
  FullUrl? previewFileFullUrl;
  List<dynamic>? colorImagesFullUrl;
  FullUrl? metaImageFullUrl;
  List<FullUrl>? imagesFullUrl;
  FullUrl? digitalFileReadyFullUrl;
  List<dynamic>? translations;
  List<dynamic>? reviews;

  ProductFullInfoClass({
    this.id,
    this.addedBy,
    this.userId,
    this.name,
    this.slug,
    this.productType,
    this.categoryIds,
    this.categoryId,
    this.subCategoryId,
    this.subSubCategoryId,
    this.brandId,
    this.unit,
    this.minQty,
    this.refundable,
    this.digitalProductType,
    this.digitalFileReady,
    this.digitalFileReadyStorageType,
    this.images,
    this.colorImage,
    this.thumbnail,
    this.thumbnailStorageType,
    this.previewFile,
    this.previewFileStorageType,
    this.featured,
    this.flashDeal,
    this.videoProvider,
    this.videoUrl,
    this.colors,
    this.variantProduct,
    this.attributes,
    this.choiceOptions,
    this.variation,
    this.digitalProductFileTypes,
    this.digitalProductExtensions,
    this.published,
    this.unitPrice,
    this.purchasePrice,
    this.tax,
    this.taxType,
    this.taxModel,
    this.discount,
    this.discountType,
    this.currentStock,
    this.minimumOrderQty,
    this.details,
    this.freeShipping,
    this.attachment,
    this.createdAt,
    this.updatedAt,
    this.status,
    this.featuredStatus,
    this.metaTitle,
    this.metaDescription,
    this.metaImage,
    this.requestStatus,
    this.deniedNote,
    this.shippingCost,
    this.multiplyQty,
    this.tempShippingCost,
    this.isShippingCostUpdated,
    this.winter,
    this.spring,
    this.summer,
    this.fall,
    this.code,
    this.isReturnable,
    this.isShopTemporaryClose,
    this.thumbnailFullUrl,
    this.previewFileFullUrl,
    this.colorImagesFullUrl,
    this.metaImageFullUrl,
    this.imagesFullUrl,
    this.digitalFileReadyFullUrl,
    this.translations,
    this.reviews,
  });

  ProductFullInfoClass copyWith({
    int? id,
    String? addedBy,
    int? userId,
    String? name,
    String? slug,
    String? productType,
    String? categoryIds,
    int? categoryId,
    int? subCategoryId,
    int? subSubCategoryId,
    int? brandId,
    String? unit,
    int? minQty,
    int? refundable,
    dynamic digitalProductType,
    String? digitalFileReady,
    dynamic digitalFileReadyStorageType,
    String? images,
    String? colorImage,
    String? thumbnail,
    String? thumbnailStorageType,
    String? previewFile,
    String? previewFileStorageType,
    dynamic featured,
    dynamic flashDeal,
    String? videoProvider,
    dynamic videoUrl,
    String? colors,
    int? variantProduct,
    String? attributes,
    String? choiceOptions,
    String? variation,
    List<dynamic>? digitalProductFileTypes,
    List<dynamic>? digitalProductExtensions,
    int? published,
    int? unitPrice,
    int? purchasePrice,
    int? tax,
    String? taxType,
    String? taxModel,
    int? discount,
    String? discountType,
    int? currentStock,
    int? minimumOrderQty,
    String? details,
    int? freeShipping,
    dynamic attachment,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? status,
    int? featuredStatus,
    String? metaTitle,
    String? metaDescription,
    dynamic metaImage,
    int? requestStatus,
    dynamic deniedNote,
    int? shippingCost,
    int? multiplyQty,
    dynamic tempShippingCost,
    dynamic isShippingCostUpdated,
    int? winter,
    int? spring,
    int? summer,
    int? fall,
    String? code,
    int? isReturnable,
    int? isShopTemporaryClose,
    FullUrl? thumbnailFullUrl,
    FullUrl? previewFileFullUrl,
    List<dynamic>? colorImagesFullUrl,
    FullUrl? metaImageFullUrl,
    List<FullUrl>? imagesFullUrl,
    FullUrl? digitalFileReadyFullUrl,
    List<dynamic>? translations,
    List<dynamic>? reviews,
  }) =>
      ProductFullInfoClass(
        id: id ?? this.id,
        addedBy: addedBy ?? this.addedBy,
        userId: userId ?? this.userId,
        name: name ?? this.name,
        slug: slug ?? this.slug,
        productType: productType ?? this.productType,
        categoryIds: categoryIds ?? this.categoryIds,
        categoryId: categoryId ?? this.categoryId,
        subCategoryId: subCategoryId ?? this.subCategoryId,
        subSubCategoryId: subSubCategoryId ?? this.subSubCategoryId,
        brandId: brandId ?? this.brandId,
        unit: unit ?? this.unit,
        minQty: minQty ?? this.minQty,
        refundable: refundable ?? this.refundable,
        digitalProductType: digitalProductType ?? this.digitalProductType,
        digitalFileReady: digitalFileReady ?? this.digitalFileReady,
        digitalFileReadyStorageType: digitalFileReadyStorageType ?? this.digitalFileReadyStorageType,
        images: images ?? this.images,
        colorImage: colorImage ?? this.colorImage,
        thumbnail: thumbnail ?? this.thumbnail,
        thumbnailStorageType: thumbnailStorageType ?? this.thumbnailStorageType,
        previewFile: previewFile ?? this.previewFile,
        previewFileStorageType: previewFileStorageType ?? this.previewFileStorageType,
        featured: featured ?? this.featured,
        flashDeal: flashDeal ?? this.flashDeal,
        videoProvider: videoProvider ?? this.videoProvider,
        videoUrl: videoUrl ?? this.videoUrl,
        colors: colors ?? this.colors,
        variantProduct: variantProduct ?? this.variantProduct,
        attributes: attributes ?? this.attributes,
        choiceOptions: choiceOptions ?? this.choiceOptions,
        variation: variation ?? this.variation,
        digitalProductFileTypes: digitalProductFileTypes ?? this.digitalProductFileTypes,
        digitalProductExtensions: digitalProductExtensions ?? this.digitalProductExtensions,
        published: published ?? this.published,
        unitPrice: unitPrice ?? this.unitPrice,
        purchasePrice: purchasePrice ?? this.purchasePrice,
        tax: tax ?? this.tax,
        taxType: taxType ?? this.taxType,
        taxModel: taxModel ?? this.taxModel,
        discount: discount ?? this.discount,
        discountType: discountType ?? this.discountType,
        currentStock: currentStock ?? this.currentStock,
        minimumOrderQty: minimumOrderQty ?? this.minimumOrderQty,
        details: details ?? this.details,
        freeShipping: freeShipping ?? this.freeShipping,
        attachment: attachment ?? this.attachment,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        status: status ?? this.status,
        featuredStatus: featuredStatus ?? this.featuredStatus,
        metaTitle: metaTitle ?? this.metaTitle,
        metaDescription: metaDescription ?? this.metaDescription,
        metaImage: metaImage ?? this.metaImage,
        requestStatus: requestStatus ?? this.requestStatus,
        deniedNote: deniedNote ?? this.deniedNote,
        shippingCost: shippingCost ?? this.shippingCost,
        multiplyQty: multiplyQty ?? this.multiplyQty,
        tempShippingCost: tempShippingCost ?? this.tempShippingCost,
        isShippingCostUpdated: isShippingCostUpdated ?? this.isShippingCostUpdated,
        winter: winter ?? this.winter,
        spring: spring ?? this.spring,
        summer: summer ?? this.summer,
        fall: fall ?? this.fall,
        code: code ?? this.code,
        isReturnable: isReturnable ?? this.isReturnable,
        isShopTemporaryClose: isShopTemporaryClose ?? this.isShopTemporaryClose,
        thumbnailFullUrl: thumbnailFullUrl ?? this.thumbnailFullUrl,
        previewFileFullUrl: previewFileFullUrl ?? this.previewFileFullUrl,
        colorImagesFullUrl: colorImagesFullUrl ?? this.colorImagesFullUrl,
        metaImageFullUrl: metaImageFullUrl ?? this.metaImageFullUrl,
        imagesFullUrl: imagesFullUrl ?? this.imagesFullUrl,
        digitalFileReadyFullUrl: digitalFileReadyFullUrl ?? this.digitalFileReadyFullUrl,
        translations: translations ?? this.translations,
        reviews: reviews ?? this.reviews,
      );

  factory ProductFullInfoClass.fromJson(Map<String, dynamic> json) => ProductFullInfoClass(
    id: json["id"],
    addedBy: json["added_by"],
    userId: json["user_id"],
    name: json["name"],
    slug: json["slug"],
    productType: json["product_type"],
    categoryIds: json["category_ids"],
    categoryId: json["category_id"],
    subCategoryId: json["sub_category_id"],
    subSubCategoryId: json["sub_sub_category_id"],
    brandId: json["brand_id"],
    unit: json["unit"],
    minQty: json["min_qty"],
    refundable: json["refundable"],
    digitalProductType: json["digital_product_type"],
    digitalFileReady: json["digital_file_ready"],
    digitalFileReadyStorageType: json["digital_file_ready_storage_type"],
    images: json["images"],
    colorImage: json["color_image"],
    thumbnail: json["thumbnail"],
    thumbnailStorageType: json["thumbnail_storage_type"],
    previewFile: json["preview_file"],
    previewFileStorageType: json["preview_file_storage_type"],
    featured: json["featured"],
    flashDeal: json["flash_deal"],
    videoProvider: json["video_provider"],
    videoUrl: json["video_url"],
    colors: json["colors"],
    variantProduct: json["variant_product"],
    attributes: json["attributes"],
    choiceOptions: json["choice_options"],
    variation: json["variation"],
    digitalProductFileTypes: json["digital_product_file_types"] == null ? [] : List<dynamic>.from(json["digital_product_file_types"]!.map((x) => x)),
    digitalProductExtensions: json["digital_product_extensions"] == null ? [] : List<dynamic>.from(json["digital_product_extensions"]!.map((x) => x)),
    published: json["published"],
    unitPrice: json["unit_price"],
    purchasePrice: json["purchase_price"],
    tax: json["tax"],
    taxType: json["tax_type"],
    taxModel: json["tax_model"],
    discount: json["discount"],
    discountType: json["discount_type"],
    currentStock: json["current_stock"],
    minimumOrderQty: json["minimum_order_qty"],
    details: json["details"],
    freeShipping: json["free_shipping"],
    attachment: json["attachment"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    status: json["status"],
    featuredStatus: json["featured_status"],
    metaTitle: json["meta_title"],
    metaDescription: json["meta_description"],
    metaImage: json["meta_image"],
    requestStatus: json["request_status"],
    deniedNote: json["denied_note"],
    shippingCost: json["shipping_cost"],
    multiplyQty: json["multiply_qty"],
    tempShippingCost: json["temp_shipping_cost"],
    isShippingCostUpdated: json["is_shipping_cost_updated"],
    winter: json["winter"],
    spring: json["spring"],
    summer: json["summer"],
    fall: json["fall"],
    code: json["code"],
    isReturnable: json["is_returnable"],
    isShopTemporaryClose: json["is_shop_temporary_close"],
    thumbnailFullUrl: json["thumbnail_full_url"] == null ? null : FullUrl.fromJson(json["thumbnail_full_url"]),
    previewFileFullUrl: json["preview_file_full_url"] == null ? null : FullUrl.fromJson(json["preview_file_full_url"]),
    colorImagesFullUrl: json["color_images_full_url"] == null ? [] : List<dynamic>.from(json["color_images_full_url"]!.map((x) => x)),
    metaImageFullUrl: json["meta_image_full_url"] == null ? null : FullUrl.fromJson(json["meta_image_full_url"]),
    imagesFullUrl: json["images_full_url"] == null ? [] : List<FullUrl>.from(json["images_full_url"]!.map((x) => FullUrl.fromJson(x))),
    digitalFileReadyFullUrl: json["digital_file_ready_full_url"] == null ? null : FullUrl.fromJson(json["digital_file_ready_full_url"]),
    translations: json["translations"] == null ? [] : List<dynamic>.from(json["translations"]!.map((x) => x)),
    reviews: json["reviews"] == null ? [] : List<dynamic>.from(json["reviews"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "added_by": addedBy,
    "user_id": userId,
    "name": name,
    "slug": slug,
    "product_type": productType,
    "category_ids": categoryIds,
    "category_id": categoryId,
    "sub_category_id": subCategoryId,
    "sub_sub_category_id": subSubCategoryId,
    "brand_id": brandId,
    "unit": unit,
    "min_qty": minQty,
    "refundable": refundable,
    "digital_product_type": digitalProductType,
    "digital_file_ready": digitalFileReady,
    "digital_file_ready_storage_type": digitalFileReadyStorageType,
    "images": images,
    "color_image": colorImage,
    "thumbnail": thumbnail,
    "thumbnail_storage_type": thumbnailStorageType,
    "preview_file": previewFile,
    "preview_file_storage_type": previewFileStorageType,
    "featured": featured,
    "flash_deal": flashDeal,
    "video_provider": videoProvider,
    "video_url": videoUrl,
    "colors": colors,
    "variant_product": variantProduct,
    "attributes": attributes,
    "choice_options": choiceOptions,
    "variation": variation,
    "digital_product_file_types": digitalProductFileTypes == null ? [] : List<dynamic>.from(digitalProductFileTypes!.map((x) => x)),
    "digital_product_extensions": digitalProductExtensions == null ? [] : List<dynamic>.from(digitalProductExtensions!.map((x) => x)),
    "published": published,
    "unit_price": unitPrice,
    "purchase_price": purchasePrice,
    "tax": tax,
    "tax_type": taxType,
    "tax_model": taxModel,
    "discount": discount,
    "discount_type": discountType,
    "current_stock": currentStock,
    "minimum_order_qty": minimumOrderQty,
    "details": details,
    "free_shipping": freeShipping,
    "attachment": attachment,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "status": status,
    "featured_status": featuredStatus,
    "meta_title": metaTitle,
    "meta_description": metaDescription,
    "meta_image": metaImage,
    "request_status": requestStatus,
    "denied_note": deniedNote,
    "shipping_cost": shippingCost,
    "multiply_qty": multiplyQty,
    "temp_shipping_cost": tempShippingCost,
    "is_shipping_cost_updated": isShippingCostUpdated,
    "winter": winter,
    "spring": spring,
    "summer": summer,
    "fall": fall,
    "code": code,
    "is_returnable": isReturnable,
    "is_shop_temporary_close": isShopTemporaryClose,
    "thumbnail_full_url": thumbnailFullUrl?.toJson(),
    "preview_file_full_url": previewFileFullUrl?.toJson(),
    "color_images_full_url": colorImagesFullUrl == null ? [] : List<dynamic>.from(colorImagesFullUrl!.map((x) => x)),
    "meta_image_full_url": metaImageFullUrl?.toJson(),
    "images_full_url": imagesFullUrl == null ? [] : List<dynamic>.from(imagesFullUrl!.map((x) => x.toJson())),
    "digital_file_ready_full_url": digitalFileReadyFullUrl?.toJson(),
    "translations": translations == null ? [] : List<dynamic>.from(translations!.map((x) => x)),
    "reviews": reviews == null ? [] : List<dynamic>.from(reviews!.map((x) => x)),
  };
}
