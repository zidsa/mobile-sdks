// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers =
    (Serializers().toBuilder()
          ..add(AboutUs.serializer)
          ..add(AddressMeta.serializer)
          ..add(AddressType.serializer)
          ..add(AnnouncementBar.serializer)
          ..add(AnnouncementBarStyle.serializer)
          ..add(AppScript.serializer)
          ..add(ApplePayBuyNowRequest.serializer)
          ..add(ApplePayConfirmRequest.serializer)
          ..add(ApplePayInitializeRequest.serializer)
          ..add(ApplePayShippingAddressRequest.serializer)
          ..add(Attribute.serializer)
          ..add(AutoCompleteResponse.serializer)
          ..add(AutoCompleteResults.serializer)
          ..add(BankDiscountAndNetworkPayload.serializer)
          ..add(BlogCategory.serializer)
          ..add(BlogCategoryShort.serializer)
          ..add(BlogPost.serializer)
          ..add(BlogPostMedia.serializer)
          ..add(BlogSettings.serializer)
          ..add(BlogTag.serializer)
          ..add(BodyAddCartItemCartItemsPost.serializer)
          ..add(BodyAddGiftCardCartGiftCardsPost.serializer)
          ..add(BodyAddToWishlistAccountWishlistsPost.serializer)
          ..add(BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost.serializer)
          ..add(
            BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost.serializer,
          )
          ..add(BodyCreateEventEventsPost.serializer)
          ..add(BodyCreateQuestionProductsProductIdQuestionsPost.serializer)
          ..add(BodyCreateReviewProductsProductIdReviewsPost.serializer)
          ..add(BodyEmailLoginAuthEmailPost.serializer)
          ..add(
            BodyGetProductVariantByAttributesProductsProductIdOptionsPost
                .serializer,
          )
          ..add(
            BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost
                .serializer,
          )
          ..add(
            BodySelectPaymentMethodCartCheckoutPaymentMethodsPost.serializer,
          )
          ..add(
            BodySelectShippingAddressCartCheckoutShippingAddressesPost
                .serializer,
          )
          ..add(
            BodySelectShippingMethodCartCheckoutShippingMethodsPost.serializer,
          )
          ..add(BodySetPaymentMethodQuickCheckoutPaymentMethodsPost.serializer)
          ..add(
            BodySetShippingMethodQuickCheckoutShippingMethodsPost.serializer,
          )
          ..add(
            BodySignupStoreAvailabilityApiAvailabilityNotificationsPost
                .serializer,
          )
          ..add(BodySmsLoginAuthSmsPost.serializer)
          ..add(BodyToggleApplyServiceFeeCartServiceFeePost.serializer)
          ..add(BodyUpdateCartItemCartItemsItemIdPatch.serializer)
          ..add(
            BodyUpdateReviewProductsProductIdReviewsReviewIdPatch.serializer,
          )
          ..add(BodyUploadCartInputFieldCartUploadsPost.serializer)
          ..add(BodyUploadCartInputFieldCartUploadsPostFileTypeEnum.serializer)
          ..add(
            BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost
                .serializer,
          )
          ..add(BodyVerifyEmailLoginAuthEmailVerifyPost.serializer)
          ..add(BodyVerifySmsLoginAuthSmsVerifyPost.serializer)
          ..add(BodyVerifyWhatsappLoginAuthWhatsappVerifyPost.serializer)
          ..add(BodyWhatsappLoginAuthWhatsappPost.serializer)
          ..add(Brand.serializer)
          ..add(Branding.serializer)
          ..add(BrandsSettings.serializer)
          ..add(BundleSubItem.serializer)
          ..add(BusinessAddress.serializer)
          ..add(CapabilityVersion.serializer)
          ..add(Cart.serializer)
          ..add(CartBundleOffer.serializer)
          ..add(CartConsigneeShippingAddress.serializer)
          ..add(CartCoupon.serializer)
          ..add(CartCouponCouponTypeEnum.serializer)
          ..add(CartCurrency.serializer)
          ..add(CartItemResponse.serializer)
          ..add(CartProduct.serializer)
          ..add(CartSubItem.serializer)
          ..add(CartTotals.serializer)
          ..add(CategoryMeta.serializer)
          ..add(CheckoutModelsCity.serializer)
          ..add(CheckoutRestrictions.serializer)
          ..add(CheckoutSettings.serializer)
          ..add(CheckoutShippingAndFulfillmentRequest.serializer)
          ..add(
            CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum.serializer,
          )
          ..add(ChoiceMetadata.serializer)
          ..add(CommonModelsCountry.serializer)
          ..add(CompleteNationalAddressRequest.serializer)
          ..add(CompleteRecipientAddressRequest.serializer)
          ..add(ConsigneeAddress.serializer)
          ..add(ConsigneeInfo.serializer)
          ..add(ConsigneeMeta.serializer)
          ..add(Contact.serializer)
          ..add(ConversionEventAddressMeta.serializer)
          ..add(ConversionEventCart.serializer)
          ..add(ConversionEventCustomer.serializer)
          ..add(ConversionEventOrder.serializer)
          ..add(ConversionEventProduct.serializer)
          ..add(ConversionEventShipping.serializer)
          ..add(ConversionEventShippingAddress.serializer)
          ..add(Countdown.serializer)
          ..add(CountryFlags.serializer)
          ..add(CreateAddressRequest.serializer)
          ..add(CreatePaymentCommand.serializer)
          ..add(Currency.serializer)
          ..add(CustomFieldType.serializer)
          ..add(CustomOption.serializer)
          ..add(CustomOptionField.serializer)
          ..add(CustomOptionFieldChoice.serializer)
          ..add(CustomOptionFieldType.serializer)
          ..add(CustomUserInputField.serializer)
          ..add(Customer.serializer)
          ..add(CustomerAddress.serializer)
          ..add(CustomerModelsCity.serializer)
          ..add(CustomerModelsShippingMethod.serializer)
          ..add(CustomerNote.serializer)
          ..add(CustomerSettings.serializer)
          ..add(CustomerWishlist.serializer)
          ..add(Description.serializer)
          ..add(Destinations.serializer)
          ..add(DiscountAction.serializer)
          ..add(DiscountCondition.serializer)
          ..add(DiscountRule.serializer)
          ..add(DiscountRuleConditionsCriteriaEnum.serializer)
          ..add(EmkanOrderStatusResponse.serializer)
          ..add(EmkanOrderStatusResponseStatusEnum.serializer)
          ..add(ErrorResponse.serializer)
          ..add(EventType.serializer)
          ..add(FreeShippingDiscountRule.serializer)
          ..add(FreeShippingSubtotalCondition.serializer)
          ..add(FulfillmentInventory.serializer)
          ..add(FulfillmentInventoryList.serializer)
          ..add(GeneralSettings.serializer)
          ..add(GetProductRequest.serializer)
          ..add(GetProductResponse.serializer)
          ..add(GiftCardDetails.serializer)
          ..add(GiftingAttachments.serializer)
          ..add(GiftingCategories.serializer)
          ..add(GiftingMessageTemplates.serializer)
          ..add(GiftingProduct.serializer)
          ..add(GiftingProductCategory.serializer)
          ..add(GiftingProductStock.serializer)
          ..add(GiftingProducts.serializer)
          ..add(GiftingSettings.serializer)
          ..add(GroupProduct.serializer)
          ..add(GuestRegisterRequest.serializer)
          ..add(HTTPValidationError.serializer)
          ..add(Image.serializer)
          ..add(ImageURLs.serializer)
          ..add(InputCorrelation.serializer)
          ..add(InputCorrelationMatchEnum.serializer)
          ..add(IntegratedPaymentOption.serializer)
          ..add(Language.serializer)
          ..add(LeadFormRequest.serializer)
          ..add(LeadFormResponse.serializer)
          ..add(Location.serializer)
          ..add(LocationInfo.serializer)
          ..add(LocationSelectionRequest.serializer)
          ..add(LocationsModelsCity.serializer)
          ..add(LocationsModelsCountry.serializer)
          ..add(LocationsModelsShippingMethod.serializer)
          ..add(LoginResponse.serializer)
          ..add(LoginResponseChannelEnum.serializer)
          ..add(LoginWhitelistResponse.serializer)
          ..add(Logo.serializer)
          ..add(LookupRequest.serializer)
          ..add(LookupResponse.serializer)
          ..add(LoyaltyCashbackRule.serializer)
          ..add(LoyaltyPointsConfig.serializer)
          ..add(LoyaltyPointsConfigModeEnum.serializer)
          ..add(Mazeed.serializer)
          ..add(Media.serializer)
          ..add(MediaTypeEnum.serializer)
          ..add(Menus.serializer)
          ..add(Message.serializer)
          ..add(MessageSeverityEnum.serializer)
          ..add(MessageTypeEnum.serializer)
          ..add(MetaField.serializer)
          ..add(MobileAppTabSettings.serializer)
          ..add(MoneyhashBurnOTPRequest.serializer)
          ..add(MoneyhashBurnRefundRequest.serializer)
          ..add(MoneyhashBurnRequest.serializer)
          ..add(MoneyhashEarnPreviewRequest.serializer)
          ..add(MoneyhashEarnRequest.serializer)
          ..add(MoneyhashRemoveEarnRequest.serializer)
          ..add(MoneyhashStatusRequest.serializer)
          ..add(Order.serializer)
          ..add(OrderConsignee.serializer)
          ..add(OrderCustomer.serializer)
          ..add(OrderProduct.serializer)
          ..add(OrderReturnRequest.serializer)
          ..add(OrderStatus.serializer)
          ..add(Page.serializer)
          ..add(PaginatedBlogCategories.serializer)
          ..add(PaginatedBlogPosts.serializer)
          ..add(PaginatedBrands.serializer)
          ..add(PaginatedProducts.serializer)
          ..add(PaginatedResponse.serializer)
          ..add(PaginationRequest.serializer)
          ..add(Passkey.serializer)
          ..add(PasskeyLoginVerifyRequest.serializer)
          ..add(PasskeyOptionsResponse.serializer)
          ..add(PasskeyRegisterRequest.serializer)
          ..add(PasskeyRegisterResponse.serializer)
          ..add(PasskeySetupAvailabilityResponse.serializer)
          ..add(Payment.serializer)
          ..add(PaymentCode.serializer)
          ..add(PaymentMethod.serializer)
          ..add(Point.serializer)
          ..add(Policies.serializer)
          ..add(PreorderCampaign.serializer)
          ..add(PreorderSlot.serializer)
          ..add(PreorderStockBehavior.serializer)
          ..add(Price.serializer)
          ..add(PriceFilter.serializer)
          ..add(PriceRange.serializer)
          ..add(ProductBundleOffer.serializer)
          ..add(ProductClassEnum.serializer)
          ..add(ProductCustomField.serializer)
          ..add(ProductImage.serializer)
          ..add(ProductLandingPagesSettings.serializer)
          ..add(ProductMeta.serializer)
          ..add(ProductPurchaseCheckResponse.serializer)
          ..add(ProductRating.serializer)
          ..add(ProductSelectionGroup.serializer)
          ..add(ProductSelectionGroupItem.serializer)
          ..add(ProductStructure.serializer)
          ..add(ProductVideo.serializer)
          ..add(ProductWeight.serializer)
          ..add(ProductsModelsCategory.serializer)
          ..add(ProductsModelsProduct.serializer)
          ..add(ProductsSettings.serializer)
          ..add(PurchaseEventOutcomeRequest.serializer)
          ..add(PurchaseEventOutcomeRequestOutcomeEnum.serializer)
          ..add(PurchasePageTimings.serializer)
          ..add(PurchaseRestrictions.serializer)
          ..add(QuickCheckoutMode.serializer)
          ..add(QuickCheckoutPaymentObjectResponse.serializer)
          ..add(QuickCheckoutShippingMethodsData.serializer)
          ..add(QuickCheckoutShippingMethodsResponse.serializer)
          ..add(QuickCheckoutVerifyCartData.serializer)
          ..add(QuickCheckoutVerifyCartResponse.serializer)
          ..add(Rating.serializer)
          ..add(RatingDetail.serializer)
          ..add(RecipientAddressCity.serializer)
          ..add(RecipientAddressCountry.serializer)
          ..add(RecipientAddressDetails.serializer)
          ..add(RecipientAddressRecipient.serializer)
          ..add(RecipientAddressResponse.serializer)
          ..add(RecipientAddressStore.serializer)
          ..add(RefereeDiscountConfig.serializer)
          ..add(RefereeDiscountConfigRateTypeEnum.serializer)
          ..add(RefereeRewardConfig.serializer)
          ..add(RefereeRewardConfigRateTypeEnum.serializer)
          ..add(RefereeRewardConfigTypeEnum.serializer)
          ..add(ReferralIdentityResponse.serializer)
          ..add(ReferralOrderReferrerReward.serializer)
          ..add(ReferralOrderResponse.serializer)
          ..add(ReferralOrderReward.serializer)
          ..add(ReferralOrderRewardStatusEnum.serializer)
          ..add(ReferralProgramResponse.serializer)
          ..add(ReferralRewardBucket.serializer)
          ..add(ReferralRewards.serializer)
          ..add(ReferralStatsResponse.serializer)
          ..add(ReferrerRewardConfig.serializer)
          ..add(ReferrerRewardConfigRateTypeEnum.serializer)
          ..add(ReferrerRewardConfigTypeEnum.serializer)
          ..add(RegisterRequest.serializer)
          ..add(RegisterResponse.serializer)
          ..add(RegisterResponseChannelEnum.serializer)
          ..add(RegisterResponseLoginTypeEnum.serializer)
          ..add(RegisterResponseStatusEnum.serializer)
          ..add(ResponseMetadata.serializer)
          ..add(ResponseMetadataStatusEnum.serializer)
          ..add(ReturnConfiguration.serializer)
          ..add(ReturnConfigurationProduct.serializer)
          ..add(ReturnItemDecision.serializer)
          ..add(ReturnItemDecisionCodeEnum.serializer)
          ..add(ReturnNotReturnableReason.serializer)
          ..add(ReturnProductImage.serializer)
          ..add(ReturnReason.serializer)
          ..add(ReturnRequestAddress.serializer)
          ..add(ReturnRequestPayment.serializer)
          ..add(ReturnRequestPaymentStatus.serializer)
          ..add(ReturnRequestPaymentStatusCodeEnum.serializer)
          ..add(ReturnRequestPhoto.serializer)
          ..add(ReturnRequestProduct.serializer)
          ..add(ReturnRequestResponse.serializer)
          ..add(ReturnRequestStatus.serializer)
          ..add(ReturnRequestStatusCodeEnum.serializer)
          ..add(ReturnRequestSummary.serializer)
          ..add(ReturnRequestsResponse.serializer)
          ..add(ReturnShipment.serializer)
          ..add(ReturnShipmentCourier.serializer)
          ..add(ReturnShipmentStatus.serializer)
          ..add(ReturnShippingFee.serializer)
          ..add(ReturnSummary.serializer)
          ..add(ReturnSummaryProduct.serializer)
          ..add(ReturnSummaryRequest.serializer)
          ..add(ReverseOrderLabelRequest.serializer)
          ..add(SEO.serializer)
          ..add(SPLNationalAddress.serializer)
          ..add(SadadBill.serializer)
          ..add(SadadBillStatus.serializer)
          ..add(SearchFilters.serializer)
          ..add(SearchPagination.serializer)
          ..add(SearchRequest.serializer)
          ..add(SearchResponse.serializer)
          ..add(SelectedOption.serializer)
          ..add(SeoPage.serializer)
          ..add(SeoPages.serializer)
          ..add(SetGuestShippingAddressRequest.serializer)
          ..add(Shipping.serializer)
          ..add(ShippingAddress.serializer)
          ..add(ShippingBadgeSetting.serializer)
          ..add(ShippingBadgeSettingBadgeTypeEnum.serializer)
          ..add(ShortCartProduct.serializer)
          ..add(SimpleProduct.serializer)
          ..add(StockInfo.serializer)
          ..add(Store.serializer)
          ..add(StoreColors.serializer)
          ..add(StoreSettings.serializer)
          ..add(StorefrontMenu.serializer)
          ..add(StorefrontMenuItem.serializer)
          ..add(StorefrontModelsAvailability.serializer)
          ..add(StorefrontModelsCity.serializer)
          ..add(TaxSettings.serializer)
          ..add(TemplatePage.serializer)
          ..add(Theme.serializer)
          ..add(ThemeRule.serializer)
          ..add(ThemeRuleType.serializer)
          ..add(Tracking.serializer)
          ..add(TransactionSlipResponse.serializer)
          ..add(UcpModelsCatalogAvailability.serializer)
          ..add(UcpModelsCatalogAvailabilityStatusEnum.serializer)
          ..add(UcpModelsCatalogCategory.serializer)
          ..add(UcpModelsCatalogCategoryTaxonomyEnum.serializer)
          ..add(UcpModelsCatalogProduct.serializer)
          ..add(UpdateB2BProfileRequest.serializer)
          ..add(UpdateProfileRequest.serializer)
          ..add(UploadedFiles.serializer)
          ..add(ValidationError.serializer)
          ..add(Variant.serializer)
          ..add(VariantAttribute.serializer)
          ..add(VolumeDiscountNudge.serializer)
          ..add(VolumeDiscountTier.serializer)
          ..add(WalletBalanceResponse.serializer)
          ..add(WalletRedeemRequest.serializer)
          ..add(WalletRedeemResponse.serializer)
          ..add(WalletTransaction.serializer)
          ..add(WalletTransactionStatus.serializer)
          ..add(WalletTransactionType.serializer)
          ..add(WalletTransactionsResponse.serializer)
          ..add(Window.serializer)
          ..add(WishlistProduct.serializer)
          ..add(ZoneContext.serializer)
          ..add(ZoneContextCoverageStateEnum.serializer)
          ..add(ZoneSettings.serializer)
          ..add(ZoneSettingsPrecisionEnum.serializer)
          ..add(ZoneSettingsSelectionModeEnum.serializer)
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(AutoCompleteResponse),
            ]),
            () => ListBuilder<AutoCompleteResponse>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(BlogCategory)]),
            () => ListBuilder<BlogCategory>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(BlogPost)]),
            () => ListBuilder<BlogPost>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Brand)]),
            () => ListBuilder<Brand>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(BuiltMap, const [
                const FullType(String),
                const FullType.nullable(JsonObject),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, JsonObject?>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(BuiltMap, const [
                const FullType(String),
                const FullType.nullable(JsonObject),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, JsonObject?>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(BuiltMap, const [
                const FullType(String),
                const FullType.nullable(JsonObject),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, JsonObject?>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ProductCustomField),
            ]),
            () => ListBuilder<ProductCustomField>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(BuiltMap, const [
                const FullType(String),
                const FullType.nullable(JsonObject),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, JsonObject?>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Image)]),
            () => ListBuilder<Image>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(BuiltMap, const [
                const FullType(String),
                const FullType.nullable(JsonObject),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, JsonObject?>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(CartBundleOffer)]),
            () => ListBuilder<CartBundleOffer>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(DiscountRule)]),
            () => ListBuilder<DiscountRule>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(CartProduct)]),
            () => ListBuilder<CartProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(BuiltMap, const [
                const FullType(String),
                const FullType.nullable(JsonObject),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, JsonObject?>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(CartTotals)]),
            () => ListBuilder<CartTotals>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(CommonModelsCountry),
            ]),
            () => ListBuilder<CommonModelsCountry>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Language)]),
            () => ListBuilder<Language>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(ThemeRule)]),
            () => ListBuilder<ThemeRule>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ConversionEventProduct),
            ]),
            () => ListBuilder<ConversionEventProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ConversionEventProduct),
            ]),
            () => ListBuilder<ConversionEventProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(CustomOption)]),
            () => ListBuilder<CustomOption>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(CartSubItem)]),
            () => ListBuilder<CartSubItem>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(CustomOption)]),
            () => ListBuilder<CustomOption>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(CartSubItem)]),
            () => ListBuilder<CartSubItem>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(CustomOptionFieldChoice),
            ]),
            () => ListBuilder<CustomOptionFieldChoice>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(DiscountAction)]),
            () => ListBuilder<DiscountAction>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(DiscountCondition),
            ]),
            () => ListBuilder<DiscountCondition>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(FulfillmentInventory),
            ]),
            () => ListBuilder<FulfillmentInventory>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(GiftingProduct)]),
            () => ListBuilder<GiftingProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(GiftingProductCategory),
            ]),
            () => ListBuilder<GiftingProductCategory>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(InputCorrelation)]),
            () => ListBuilder<InputCorrelation>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Media)]),
            () => ListBuilder<Media>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(SelectedOption)]),
            () => ListBuilder<SelectedOption>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(LocationsModelsCity),
            ]),
            () => ListBuilder<LocationsModelsCity>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(LocationsModelsCountry),
            ]),
            () => ListBuilder<LocationsModelsCountry>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(LocationsModelsCity),
            ]),
            () => MapBuilder<String, LocationsModelsCity>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Message)]),
            () => ListBuilder<Message>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Message)]),
            () => ListBuilder<Message>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(UcpModelsCatalogProduct),
            ]),
            () => ListBuilder<UcpModelsCatalogProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(MetaField)]),
            () => ListBuilder<MetaField>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ProductsModelsCategory),
            ]),
            () => ListBuilder<ProductsModelsCategory>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(OrderProduct)]),
            () => ListBuilder<OrderProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ReverseOrderLabelRequest),
            ]),
            () => ListBuilder<ReverseOrderLabelRequest>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType.nullable(JsonObject),
            ]),
            () => ListBuilder<JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ProductCustomField),
            ]),
            () => ListBuilder<ProductCustomField>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ProductCustomField),
            ]),
            () => ListBuilder<ProductCustomField>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Image)]),
            () => ListBuilder<Image>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(BundleSubItem)]),
            () => ListBuilder<BundleSubItem>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(ProductImage)]),
            () => ListBuilder<ProductImage>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(BuiltMap, const [
                const FullType(String),
                const FullType.nullable(JsonObject),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, JsonObject?>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(ProductImage)]),
            () => ListBuilder<ProductImage>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(BuiltMap, const [
                const FullType(String),
                const FullType.nullable(JsonObject),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, JsonObject?>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ProductSelectionGroupItem),
            ]),
            () => ListBuilder<ProductSelectionGroupItem>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ProductSelectionGroupItem),
            ]),
            () => ListBuilder<ProductSelectionGroupItem>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ReturnConfigurationProduct),
            ]),
            () => ListBuilder<ReturnConfigurationProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(ReturnReason)]),
            () => ListBuilder<ReturnReason>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ReturnRequestPhoto),
            ]),
            () => ListBuilder<ReturnRequestPhoto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ReturnRequestProduct),
            ]),
            () => ListBuilder<ReturnRequestProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ReturnRequestSummary),
            ]),
            () => ListBuilder<ReturnRequestSummary>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ReturnSummaryProduct),
            ]),
            () => ListBuilder<ReturnSummaryProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(StorefrontMenuItem),
            ]),
            () => ListBuilder<StorefrontMenuItem>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(StorefrontMenuItem),
            ]),
            () => ListBuilder<StorefrontMenuItem>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(BlogPost)]),
            () => ListBuilder<BlogPost>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(BlogTag)]),
            () => ListBuilder<BlogTag>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(ChoiceMetadata),
            ]),
            () => MapBuilder<String, ChoiceMetadata>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(UcpModelsCatalogCategory),
            ]),
            () => ListBuilder<UcpModelsCatalogCategory>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Media)]),
            () => ListBuilder<Media>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Variant)]),
            () => ListBuilder<Variant>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(UcpModelsCatalogProduct),
            ]),
            () => ListBuilder<UcpModelsCatalogProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(ValidationError)]),
            () => ListBuilder<ValidationError>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(VariantAttribute)]),
            () => ListBuilder<VariantAttribute>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ProductsModelsCategory),
            ]),
            () => ListBuilder<ProductsModelsCategory>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType.nullable(JsonObject),
            ]),
            () => ListBuilder<JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(CustomOptionField),
            ]),
            () => ListBuilder<CustomOptionField>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(CustomUserInputField),
            ]),
            () => ListBuilder<CustomUserInputField>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(GroupProduct)]),
            () => ListBuilder<GroupProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(ProductImage)]),
            () => ListBuilder<ProductImage>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType.nullable(JsonObject),
            ]),
            () => ListBuilder<JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(MetaField)]),
            () => ListBuilder<MetaField>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Attribute)]),
            () => ListBuilder<Attribute>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ProductsModelsProduct),
            ]),
            () => ListBuilder<ProductsModelsProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(BuiltMap, const [
                const FullType(String),
                const FullType.nullable(JsonObject),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, JsonObject?>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(StockInfo)]),
            () => ListBuilder<StockInfo>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ProductsModelsProduct),
            ]),
            () => ListBuilder<ProductsModelsProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(ProductVideo)]),
            () => ListBuilder<ProductVideo>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(VolumeDiscountTier),
            ]),
            () => ListBuilder<VolumeDiscountTier>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(WalletTransaction),
            ]),
            () => ListBuilder<WalletTransaction>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(WishlistProduct)]),
            () => ListBuilder<WishlistProduct>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType.nullable(BuiltMap, const [
                const FullType(String),
                const FullType.nullable(JsonObject),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, JsonObject?>?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType.nullable(JsonObject),
            ]),
            () => ListBuilder<JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType.nullable(JsonObject),
            ]),
            () => ListBuilder<JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType.nullable(JsonObject),
            ]),
            () => ListBuilder<JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType.nullable(JsonObject),
            ]),
            () => ListBuilder<JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType.nullable(JsonObject),
            ]),
            () => ListBuilder<JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(BuiltList, const [
                const FullType(CapabilityVersion),
              ]),
            ]),
            () => MapBuilder<String, BuiltList<CapabilityVersion>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(BuiltList, const [const FullType(Window)]),
            ]),
            () => MapBuilder<String, BuiltList<Window>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(LoyaltyCashbackRule),
            ]),
            () => ListBuilder<LoyaltyCashbackRule>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Logo)]),
            () => ListBuilder<Logo>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Logo)]),
            () => ListBuilder<Logo>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ShippingBadgeSetting),
            ]),
            () => ListBuilder<ShippingBadgeSetting>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(AppScript)]),
            () => ListBuilder<AppScript>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType.nullable(JsonObject),
            ]),
            () => ListBuilder<JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          ))
        .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
