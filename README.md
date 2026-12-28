# bol-retailer

An unofficial interface for the bol API. Not affiliated with or endorsed by bol.

bol's Retailer API as Swift contracts and types. Independent of bol.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/bol-retailer", branch: "main")`
- `.product(name: "Bol Retailer", package: "bol-retailer")`
- `.product(name: "Bol Retailer HTTP Client", package: "bol-retailer")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Bol Retailer Notifications", package: "bol-retailer")`, which needs `traits: ["Notifications"]` on the `.package` line
- `.product(name: "Bol Retailer Test Support", package: "bol-retailer")`

## Products

- `Bol Retailer` (library)
- `Bol Retailer HTTP Client` (library)
- `Bol Retailer Notifications` (library)
- `Bol Retailer Test Support` (library)

## Traits

- `HTTPClient`
- `Notifications`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `BolRetailerContracts.API.Retailer.Commission`

- `create(_:)`: `POST /retailer/commission`
- `get(ean:_:)`: `GET /retailer/commission/{ean}`

### `BolRetailerContracts.API.Retailer.Commissions`

- `create(_:)`: `POST /retailer/commissions`

### `BolRetailerContracts.API.Retailer.Content.CatalogProducts`

- `get(ean:_:)`: `GET /retailer/content/catalog-products/{ean}`

### `BolRetailerContracts.API.Retailer.Content.ChunkRecommendations`

- `create(_:)`: `POST /retailer/content/chunk-recommendations`

### `BolRetailerContracts.API.Retailer.Content.Products`

- `create(_:)`: `POST /retailer/content/products`

### `BolRetailerContracts.API.Retailer.Content.UploadReport`

- `get(uploadId:)`: `GET /retailer/content/upload-report/{uploadId}`

### `BolRetailerContracts.API.Retailer.DeliveryPromise.Profiles`

- `get()`: `GET /retailer/delivery-promise/profiles`

### `BolRetailerContracts.API.Retailer.EconomicOperator`

- `create(_:)`: `POST /retailer/economic-operator`
- `get(id:)`: `GET /retailer/economic-operator/{id}`
- `replace(id:_:)`: `PUT /retailer/economic-operator/{id}`
- `delete(id:)`: `DELETE /retailer/economic-operator/{id}`

### `BolRetailerContracts.API.Retailer.EconomicOperators`

- `get(_:)`: `GET /retailer/economic-operators`

### `BolRetailerContracts.API.Retailer.Insights.Offer`

- `get(_:)`: `GET /retailer/insights/offer`

### `BolRetailerContracts.API.Retailer.Insights.Performance.Indicator`

- `get(_:)`: `GET /retailer/insights/performance/indicator`

### `BolRetailerContracts.API.Retailer.Insights.ProductRanks`

- `get(_:_:)`: `GET /retailer/insights/product-ranks`

### `BolRetailerContracts.API.Retailer.Insights.SalesForecast`

- `get(_:)`: `GET /retailer/insights/sales-forecast`

### `BolRetailerContracts.API.Retailer.Insights.SearchTerms`

- `get(_:)`: `GET /retailer/insights/search-terms`

### `BolRetailerContracts.API.Retailer.Inventory`

- `get(_:)`: `GET /retailer/inventory`

### `BolRetailerContracts.API.Retailer.Invoices`

- `get(_:)`: `GET /retailer/invoices`
- `get(invoiceId:)`: `GET /retailer/invoices/{invoiceId}`
- `pdf(invoiceId:)`: `GET /retailer/invoices/{invoiceId}`

### `BolRetailerContracts.API.Retailer.Invoices.Specification`

- `get(invoiceId:_:)`: `GET /retailer/invoices/{invoiceId}/specification`
- `spreadsheet(invoiceId:_:)`: `GET /retailer/invoices/{invoiceId}/specification`

### `BolRetailerContracts.API.Retailer.Offers`

- `get(_:)`: `GET /retailer/offers`
- `create(_:)`: `POST /retailer/offers`
- `get(offerId:)`: `GET /retailer/offers/{offerId}`
- `replace(offerId:_:)`: `PUT /retailer/offers/{offerId}`
- `update(offerId:_:)`: `PATCH /retailer/offers/{offerId}`
- `delete(offerId:)`: `DELETE /retailer/offers/{offerId}`

### `BolRetailerContracts.API.Retailer.Offers.Export`

- `create(_:)`: `POST /retailer/offers/export`
- `get(reportId:)`: `GET /retailer/offers/export/{reportId}`

### `BolRetailerContracts.API.Retailer.Offers.NotForSaleReasons`

- `get(offerId:)`: `GET /retailer/offers/{offerId}/not-for-sale-reasons`

### `BolRetailerContracts.API.Retailer.Offers.Price`

- `replace(offerId:_:)`: `PUT /retailer/offers/{offerId}/price`

### `BolRetailerContracts.API.Retailer.Offers.Stock`

- `replace(offerId:_:_:)`: `PUT /retailer/offers/{offerId}/stock`

### `BolRetailerContracts.API.Retailer.Offers.Unpublished`

- `create(_:)`: `POST /retailer/offers/unpublished`
- `get(reportId:)`: `GET /retailer/offers/unpublished/{reportId}`

### `BolRetailerContracts.API.Retailer.Orders`

- `get(_:)`: `GET /retailer/orders`
- `get(orderId:)`: `GET /retailer/orders/{orderId}`

### `BolRetailerContracts.API.Retailer.Orders.Cancellation`

- `cancel(_:)`: `PUT /retailer/orders/cancellation`

### `BolRetailerContracts.API.Retailer.Products.Assets`

- `get(ean:_:)`: `GET /retailer/products/{ean}/assets`

### `BolRetailerContracts.API.Retailer.Products.Categories`

- `get(_:)`: `GET /retailer/products/categories`

### `BolRetailerContracts.API.Retailer.Products.List`

- `create(_:_:)`: `POST /retailer/products/list`

### `BolRetailerContracts.API.Retailer.Products.ListFilters`

- `get(_:_:)`: `GET /retailer/products/list-filters`

### `BolRetailerContracts.API.Retailer.Products.Offers`

- `get(ean:_:)`: `GET /retailer/products/{ean}/offers`

### `BolRetailerContracts.API.Retailer.Products.Placement`

- `get(ean:_:_:)`: `GET /retailer/products/{ean}/placement`

### `BolRetailerContracts.API.Retailer.Products.PriceStarBoundaries`

- `get(ean:)`: `GET /retailer/products/{ean}/price-star-boundaries`

### `BolRetailerContracts.API.Retailer.Products.ProductIds`

- `get(ean:)`: `GET /retailer/products/{ean}/product-ids`

### `BolRetailerContracts.API.Retailer.Products.Ratings`

- `get(ean:)`: `GET /retailer/products/{ean}/ratings`

### `BolRetailerContracts.API.Retailer.Promotions`

- `get(_:)`: `GET /retailer/promotions`
- `get(promotionId:)`: `GET /retailer/promotions/{promotionId}`

### `BolRetailerContracts.API.Retailer.Promotions.Products`

- `get(promotionId:_:)`: `GET /retailer/promotions/{promotionId}/products`

### `BolRetailerContracts.API.Retailer.Replenishments`

- `get(_:)`: `GET /retailer/replenishments`
- `create(_:)`: `POST /retailer/replenishments`
- `get(replenishmentId:)`: `GET /retailer/replenishments/{replenishmentId}`
- `replace(replenishmentId:_:)`: `PUT /retailer/replenishments/{replenishmentId}`

### `BolRetailerContracts.API.Retailer.Replenishments.DeliveryDates`

- `get()`: `GET /retailer/replenishments/delivery-dates`

### `BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels`

- `get(replenishmentId:_:)`: `GET /retailer/replenishments/{replenishmentId}/load-carrier-labels`

### `BolRetailerContracts.API.Retailer.Replenishments.PickList`

- `get(replenishmentId:)`: `GET /retailer/replenishments/{replenishmentId}/pick-list`

### `BolRetailerContracts.API.Retailer.Replenishments.PickupTimeSlots`

- `create(_:)`: `POST /retailer/replenishments/pickup-time-slots`

### `BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations`

- `create(_:)`: `POST /retailer/replenishments/product-destinations`
- `get(productDestinationsId:)`: `GET /retailer/replenishments/product-destinations/{productDestinationsId}`

### `BolRetailerContracts.API.Retailer.Replenishments.ProductLabels`

- `create(_:)`: `POST /retailer/replenishments/product-labels`

### `BolRetailerContracts.API.Retailer.Retailers`

- `get(retailerId:)`: `GET /retailer/retailers/{retailerId}`

### `BolRetailerContracts.API.Retailer.Retailers.KpiScores`

- `get(_:)`: `GET /retailer/retailers/kpi-scores`

### `BolRetailerContracts.API.Retailer.Retailers.PerformanceStatus`

- `get()`: `GET /retailer/retailers/performance-status`

### `BolRetailerContracts.API.Retailer.Retailers.Ratings`

- `get(retailerId:)`: `GET /retailer/retailers/{retailerId}/ratings`

### `BolRetailerContracts.API.Retailer.Returns`

- `get(_:)`: `GET /retailer/returns`
- `create(_:)`: `POST /retailer/returns`
- `get(returnId:)`: `GET /retailer/returns/{returnId}`
- `handle(returnId:_:)`: `PUT /retailer/returns/{returnId}`

### `BolRetailerContracts.API.Retailer.Shipments`

- `get(_:)`: `GET /retailer/shipments`
- `create(_:)`: `POST /retailer/shipments`
- `get(shipmentId:)`: `GET /retailer/shipments/{shipmentId}`

### `BolRetailerContracts.API.Retailer.Shipments.Invoices`

- `upload(shipmentId:_:)`: `POST /retailer/shipments/invoices/{shipmentId}`

### `BolRetailerContracts.API.Retailer.Shipments.Invoices.Requests`

- `get(_:)`: `GET /retailer/shipments/invoices/requests`

### `BolRetailerContracts.API.Retailer.ShippingLabels`

- `create(_:)`: `POST /retailer/shipping-labels`
- `get(shippingLabelId:)`: `GET /retailer/shipping-labels/{shippingLabelId}`

### `BolRetailerContracts.API.Retailer.ShippingLabels.DeliveryOptions`

- `create(_:)`: `POST /retailer/shipping-labels/delivery-options`

### `BolRetailerContracts.API.Retailer.Subscriptions`

- `get()`: `GET /retailer/subscriptions`
- `create(_:)`: `POST /retailer/subscriptions`
- `get(subscriptionId:)`: `GET /retailer/subscriptions/{subscriptionId}`
- `replace(subscriptionId:_:)`: `PUT /retailer/subscriptions/{subscriptionId}`
- `update(subscriptionId:_:)`: `PATCH /retailer/subscriptions/{subscriptionId}`
- `delete(subscriptionId:)`: `DELETE /retailer/subscriptions/{subscriptionId}`

### `BolRetailerContracts.API.Retailer.Subscriptions.Cleanup`

- `create(_:)`: `POST /retailer/subscriptions/cleanup`

### `BolRetailerContracts.API.Retailer.Subscriptions.SignatureKeys`

- `get()`: `GET /retailer/subscriptions/signature-keys`

### `BolRetailerContracts.API.Retailer.Subscriptions.Test`

- `test(subscriptionId:)`: `POST /retailer/subscriptions/test/{subscriptionId}`

### `BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken`

- `create(_:)`: `POST /retailer/subscriptions/with-removal-token`

### `BolRetailerContracts.API.Retailer.Transports`

- `update(transportId:_:)`: `PUT /retailer/transports/{transportId}`

### `BolRetailerContracts.API.Retailer.WhiteSpots.Export`

- `get()`: `GET /retailer/white-spots/export`

### `BolRetailerContracts.API.Shared.ProcessStatus`

- `get(_:)`: `GET /shared/process-status`
- `create(_:)`: `POST /shared/process-status`
- `get(processStatusId:)`: `GET /shared/process-status/{processStatusId}`

## Laws

- `Bol.Retailer.API.Laws.reads(_:)`

## Left out

- Ten operations stand in two of bol's files. For offers and subscriptions version 11 is taken, because bol marks version 10 deprecated. For the retailer's own data (`GET /retailer/retailers/{retailer-id}`) version 10 is taken, because bol calls it current.
- The calls of retailers version 11 and of white spots version 1 are betas at bol and may change.
- Deprecated calls of version 10 that have no successor at the same address are still here, and are marked deprecated.
- `invoice(_:).pdf` and `invoice(_:).specification.spreadsheet` ask for that file, where `get` asks for JSON. The JSON documents of invoices have no types, because bol's description gives them none.
- The offer and unpublished-offer reports are CSV files, given as their bytes. The descriptions state no content for them.
- Which message a notification holds is not stated in the descriptions. The fields `retailerId`, `timestamp` and `event` (`resource`, `type`, `resourceId`) follow bol's published examples and were not tried against bol.
- The `Retry-After` of a refusal is not part of the failure; `Bol.Retailer.RateLimit(headers:)` reads it from the headers of a reply. Waiting and trying again is left to the caller.
- The token is asked for as OAuth 2.0 says (RFC 6749, section 4.4): `grant_type=client_credentials` in the body of the request. No call was made to bol, so this is not tried against it.
- The demo environment (the same paths under `/retailer-demo/`) has no address of its own in the client: give the client a transport that rewrites the path.

## Notice

The package is made from the API descriptions that bol publishes at https://api.bol.com, which `Tests/Fixtures` holds unchanged; `Tests/Fixtures/NOTICE.md` gives their addresses and checksums. Those files are bol's and stand under bol's terms; they state no open licence. Where this repository holds them, they are published by a decision of the maintainer and not by a permission of bol. Our licences (AGPL 3.0 only or the commercial licence) cover only what we add. This package is independent of bol.

The generated code differs from the descriptions where `Tests/Fixtures/profile.json` says so. Two of bol's YAML files are not valid YAML, so the generator reads the JSON copies in `Tests/Fixtures/read/`. `swift run --traits Generator "Bol Retailer Generator" generate --description Tests/Fixtures/read/offers/offers-v11.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
