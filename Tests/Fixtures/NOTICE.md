# Notice

The files below are bol's own API descriptions, unchanged, read on 2026-12-27.

- `retailer-v10.json`, from https://api.bol.com/retailer/public/apispec/Retailer%20API%20-%20v10
  SHA-256: 88eb2287b597bd4b8aa175588e8cea6aaae5d6ef6066f90a4c28b72c73a947f9
- `offers/offers-v11.yaml`, from https://api.bol.com/registry/api-definitions/offers/offers-v11.yaml
  SHA-256: 23cd8823d8747a83e82d39fb91ab638d96907cc9d37e6f5867b06a80dc4c7da0
- `subscriptions/subscriptions-v11.yaml`, from https://api.bol.com/registry/api-definitions/subscriptions/subscriptions-v11.yaml
  SHA-256: c9ba95616773dcb2071200a55346a0bb1097cbfbdb247e5d8784b46b278a3bdd
- `retailers/retailers-v11.yaml`, from https://api.bol.com/registry/api-definitions/retailers/retailers-v11.yaml
  SHA-256: 20e7e8609884273ed7c86e4ccbdd22929b14b9143ba250245456619aea69f701
- `product-content/product-content-v10.yaml`, from https://api.bol.com/registry/api-definitions/product-content/product-content-v10.yaml
  SHA-256: feb4a5d3eb1bcadf8be28376313f81ed51ad6d54ea2a9adb905e996a49715419
- `promotions/promotions-v10.yaml`, from https://api.bol.com/registry/api-definitions/promotions/promotions-v10.yaml
  SHA-256: 07e290c7bba1436f9486b3ac04815d7fd5c448fbc033b524bebcb62a8a5fd8d0
- `economic-operators/economic-operators-v1.yaml`, from https://api.bol.com/registry/api-definitions/economic-operators/economic-operators-v1.yaml
  SHA-256: e23dc5c6b8900678d1eab5a20d1d22f346d2af3725d9efe7a874884158e0012a
- `delivery-promise/delivery-promise-v1.yaml`, from https://api.bol.com/registry/api-definitions/delivery-promise/delivery-promise-v1.yaml
  SHA-256: 83b344e44ec051f3a924e0e6b996c82768aa01457b213e657a2f6c3b4ef0dd1b
- `white-spots/white-spots-v1.yaml`, from https://api.bol.com/registry/api-definitions/white-spots/white-spots-v1.yaml
  SHA-256: 735f85994aa66db1f7b0b7deaab73535583a17fd64d70f1e380379323c2bdc20
- `process-status/process-status-v10.yaml`, from https://api.bol.com/registry/api-definitions/process-status/process-status-v10.yaml
  SHA-256: db4d49bf3d80d2f5a4af5f390262cb242f377aa6b37de8571ee93ecf183fbc21
- `common/responses.yaml`, from https://api.bol.com/registry/api-definitions/common/responses.yaml
  SHA-256: 80162ef30c1e6358527bd8f2d550eb2aae21817583feb3a967d234d329ef130f
- `common/models.yaml`, from https://api.bol.com/registry/api-definitions/common/models.yaml
  SHA-256: 027bf0500886627ee9d3aec200e485edd3ce21b356135e7899c86f7a45ce164e
- `common/problem.yaml`, from https://api.bol.com/registry/api-definitions/common/problem.yaml
  SHA-256: 8956d937a432ed1d87e2e7fb627bdb1fe0ffb88cf4d9598ea926ddefb9472f05

bol's server gives `retailer-v10.json` in more than one form at the same address: with or without the member `servers`, and with its members in another order. The rest is the same. This is the form with `servers`.

The folders are as at bol, so that the references between the files, such as `../common/responses.yaml`, resolve.

## Whose they are

The files state no open licence. They are bol's and stand under bol's terms. In their field `termsOfService`, `retailer-v10.json`, `offers/offers-v11.yaml`, `subscriptions/subscriptions-v11.yaml`, `product-content/product-content-v10.yaml`, `promotions/promotions-v10.yaml`, `delivery-promise/delivery-promise-v1.yaml`, `white-spots/white-spots-v1.yaml` and `process-status/process-status-v10.yaml` name https://api.bol.com/retailer/public/Retailer-API/legal/terms-of-service.html.

They are published here by a decision of the maintainer and not by a permission of bol. The licences of this repository, AGPL 3.0 only and the commercial licence, cover only what this repository adds, not these files. This package is independent of bol and not affiliated with it.

## What was made from them

`read/` holds the YAML files above as JSON, made mechanically, with only the file names in their references (`.yaml` to `.json`) changed. It is what the generator reads: `subscriptions/subscriptions-v11.yaml` and `common/models.yaml` are not valid YAML (a quoted text goes on with too little indentation). The files above are unchanged.

## What the profile changes

`profile.json` names the changes the generator reads them with: the operation that stands twice is taken from one file; `ProcessStatus`, `Link`, `Problem` and `Violation` are read once; an EAN is a GTIN; a signature key is Base64 bytes; invoices are JSON, PDF and spreadsheet files, and the two offer reports CSV files; and the two parameters of one place (`rma-id`, `return-id`) have one name.
