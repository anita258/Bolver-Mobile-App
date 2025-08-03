class AppConstants {
  static const String endPoint = "https://beta.bolverusa.com/api/v1/";

  static const String register = "auth/register";
  static const String verifyOtp = "auth/verify-otp";
  static const String checkPhone = "auth/check-phone";
  static const String login = "auth/login";
  static const String forgotPassword = "auth/forgot-password";
  static const String verifyToken = "auth/verify-token";
  static const String updatePassword = "auth/reset-password?";
  static const String logout = "auth/logout";
  static const String homeCategory = "homepage/categories";
  static const String beautyDiscover = "deals/featured";
  static const String getBanner = "banners";

  static const String beautyBanner = "beauty-deals";
  static const String innerBanner = "banners/inner?published=1";
  static const String featureProduct = "deals/featured";
  static const String seasonProduct = "products/season-list?";
  static const String newArrival = 'products/new-arrival';

  static const String weeklySpecial = "deals/weekly";
  //beauty feature banners
  static const String beautyFeatureBanners = "flash-deals/beauty";
  //search
  static const String searchByText = "products/search";
  static const String suggestion = "products/suggestion-product";

  //policies
  static const String privacyPolicy = 'business-settings/privacy-policy?lang=';
  static const String refundPolicy = 'business-settings/refund-policy?lang=';
  static const String returnPolicy = 'business-settings/return-policy?lang=';
  static const String cancelPolicy =
      'business-settings/cancellation-policy?lang=';
  static const String shippingPolicy = "business-settings/shipping-policy";

  //help center
  static const String youtubeUrl = 'https://www.youtube.com/@bolvercosmetics';
  static const String faceboolUrl =
      'https://www.facebook.com/Bolverusacosmetics';
  static const String intsgramUrl = 'https://www.instagram.com/bolver.sa';
  static const String tiktokUrl = 'https://www.tiktok.com/@bolver.sa';
  static const String twitterUrl = 'https://x.com/bolversa';
  static const String websiteUrl = 'https://bolversa.com/';

  static const String facebookLink =
      'https://www.facebook.com/Bolverusacosmetics';
  static const String instagramLink = 'https://www.instagram.com/bolver.sa';

  //my orders
  static const String ongoingOrders = "customer/order/ongoing";
  static const String completedOrders = "customer/order/completed";
  static const String trackOrderStatus = "order/track";
  static const String writeReview = "products/reviews/submit";
  static const String updateReview = "products/reviews/update";

  //faqs
  static const String faqs = "business-settings/helpTopic/list";

//categories
  static const String categories = "homepage/categories";
  //personal details
  static const String personalDetails = "customer/info";
  static const String updateProfile = "customer/update-profile";
  static const String productByCategory = "categories/products/";

  //Wishlist
  static const String viewWishlists = "customer/wishlist";
  static const String addWishlists = "customer/wishlist/add";
  static const String deleteFromWishlists = "customer/wishlist/remove";

  //notification
  static const String notification = "notifications";

  //product details
  static const String productDetails = "product";
  static const String similarProducts = "products/related-products";

  //cart
  static const String addCart = "cart/add";
  static const String updateCart = "cart/update";
  static const String removeFromCart = "cart/remove?key=";
  static const String cart = "cart";
  static const String selectedCart = "cart/select-cart-items";
  static const String removeCartItem = "cart/remove";
  static const String removeAll = "cart/remove-all";

  //Address book
  static const String billingAddress = "customer/billing-address/list";
  static const String addBillingAddress = "customer/billing-address/add";
  static const String upDateBillingAddress = "customer/billing-address/update";
  static const String deleteDateBillingAddress = "customer/billing-address";

  //customer subscription
  static const String customerSubscription = "customer/subscription";

  //Checkout
  static const String checkoutItems = "customer/checkout";
  static const String paymentMethod = "customer/payment-methods";
  static const String getShippingMethod = "customer/shipping-method/1/admin";

  static const String addShippingMethod =
      "customer/checkout/checkout_shipping_address";
  static const String checkout = "customer/order/place_moyasar_payment";
  static const String digitalPayment = "digital-payment";

  //contact-us
  static const String contactUs = "contact-us";
}
