# What bol's documentation adds

What the API descriptions leave out, in our own words, read on 2026-12-27. Pages are named relative to https://api.bol.com/retailer/public/Retailer-API/.

## Token

Page: `authentication.html`

- `POST https://login.bol.com/token` with `Authorization: Basic`, the Base64 of client id, colon, client secret; `Accept: application/json`; and the form body `grant_type=client_credentials`.
- The answer holds `access_token` (a JWT), `token_type` `Bearer`, `expires_in` and `scope`. The example says 299 seconds; read `expires_in`, do not assume it.
- Keep a token until it ends. Asking for one per request can get the IP address blocked: the limits of the token service are far lower than those of the API.
- Wrong credentials give 401. Listed integration partners use the code flow instead: `intermediary-authorization.html`.

## Rate limits

Pages: `ratelimits.html`, `conventions.html`

- The limits in force are JSON, without a token, at https://api.bol.com/retailer/public/ratelimits: path pattern, methods, capacity and time window. The most specific path wins.
- Every answer carries `X-RateLimit-Limit`, `X-RateLimit-Remaining` and `X-RateLimit-Reset`. Capitals differ per endpoint, so compare names without regard to case.
- `X-RateLimit-Reset` is described as seconds from now, but the example value looks like a Unix time. Check it against a real answer.
- Over the limit: status 429 with `Retry-After` in seconds.

## Demo environment

Pages: `demo/demo.html`, `demo/v10-index.html`, `conventions.html`

- The same paths with `/retailer-demo/` in place of `/retailer/`, and the same token as production.
- It knows only the fixed requests on the demo pages; any other request gives 400. Nothing is changed: a process status there is a mock.
- It has one general rate limit. bol advises against using it in CI.

## Asynchronous processes

Pages: `v10/functional/shared-api/process-status.html`, `conventions.html`

- A `POST`, `PUT` or `DELETE` that changes something answers with a process status and its id. Follow it at `/shared/process-status`, by id, by several ids at once, or by entity id and event type.
- It starts as `PENDING` and ends as `SUCCESS`, `FAILURE` (see `errorMessage`) or `TIMEOUT` (send the request again). For something newly made, `entityId` is there only after `SUCCESS`.
- Most end within half a minute; it can take up to 3 hours. One page says a status is kept for at most 1 day, the other for at least 24 hours after its end. After that a single read gives 404.
- In place of asking again and again, subscribe to `PROCESS_STATUS`.

## Signed notifications

Pages: `v11/functional/subscriptions-api/subscriptions.html`, `v11/functional/subscriptions-api/configuring-subscriptions.html`, `v11/functional/subscriptions-api/supported-event-types.html`

- Every message is signed, by webhook as the header `Signature`, by Google Pub/Sub and Amazon SQS as an attribute of that name. Its form: `keyId=0, algorithm="rsa-sha256", signature=<Base64>`.
- The signature is RSA with SHA-256 (PKCS #1 v1.5, Java's `SHA256withRSA`) over the raw body. Get the public keys from `GET /retailer/subscriptions/signature-keys` and choose by `keyId`; a key is Base64 of an X.509 public key.
- A webhook must be https and answer 2xx within 5 seconds. After 10 failed attempts the message is dropped and the subscription is switched off.
- A message can come twice or out of order. Its `timestamp` is the time of the event, not of sending.

## The message of a notification

Page: `v11/functional/subscriptions-api/supported-event-types.html` (https://api.bol.com/retailer/public/Retailer-API/v11/functional/subscriptions-api/supported-event-types.html), read on 2026-12-30. The page gives one example per kind of event and no schema, so which fields are always there is not stated.

- Every example holds `retailerId`, `timestamp` (RFC 3339, with an offset) and `event`, which holds `resource`, `type` and `resourceId`. `retailerId` is a number, but a text in the messages about offers.
- `resource` is the event type of the subscription. `type` and `resourceId` go with it:
  - `PROCESS_STATUS`: `SUCCESS`, `FAILURE` or `TIMEOUT`; the id of the process status.
  - `SHIPMENT`: `UPDATE_TRANSPORT_EVENT`; the id of the shipment.
  - `ORDER`: `ORDER_CREATED` or `ORDER_ITEM_CANCELLATION_REQUEST`; the id of the order.
  - `PRICE_STAR_BOUNDARY` and `COMPETING_OFFER`: `CHANGE`; the EAN of the product.
  - `OFFER_FOR_SALE`: `FOR_SALE`, and `OFFER_NOT_FOR_SALE`: `NOT_FOR_SALE`; the id of the offer.
- `PRICE_STAR_BOUNDARY` and `COMPETING_OFFER` add, beside `event`, `metadata` with `BPID` (bol's own id of the product), `country` and `ean`, and `links`, each with `url` and `method`: the call that reads what changed.
- The messages about offers hold `metadata` and `links` inside `event`. That `metadata` holds `countryCode`, `NL` or `BE`; `links` is empty in the example.
- The page names no message for the event type `TEST`.
