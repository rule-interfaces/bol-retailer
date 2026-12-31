# Notice

The files below are bol's own API descriptions, unchanged, from the addresses in `source.json`. The weekly update
(`.github/workflows/update.yml`) copies `retailer-v10.json` again, so its history says when its copy was made. It
stops, and opens an issue, when one of the YAML files differs at bol: the folder `read/` (below) has then to be made
again.

- `retailer-v10.json`, from https://api.bol.com/retailer/public/apispec/Retailer%20API%20-%20v10
- `offers/offers-v11.yaml`, from https://api.bol.com/registry/api-definitions/offers/offers-v11.yaml
- `subscriptions/subscriptions-v11.yaml`, from https://api.bol.com/registry/api-definitions/subscriptions/subscriptions-v11.yaml
- `retailers/retailers-v11.yaml`, from https://api.bol.com/registry/api-definitions/retailers/retailers-v11.yaml
- `product-content/product-content-v10.yaml`, from https://api.bol.com/registry/api-definitions/product-content/product-content-v10.yaml
- `promotions/promotions-v10.yaml`, from https://api.bol.com/registry/api-definitions/promotions/promotions-v10.yaml
- `economic-operators/economic-operators-v1.yaml`, from https://api.bol.com/registry/api-definitions/economic-operators/economic-operators-v1.yaml
- `delivery-promise/delivery-promise-v1.yaml`, from https://api.bol.com/registry/api-definitions/delivery-promise/delivery-promise-v1.yaml
- `white-spots/white-spots-v1.yaml`, from https://api.bol.com/registry/api-definitions/white-spots/white-spots-v1.yaml
- `process-status/process-status-v10.yaml`, from https://api.bol.com/registry/api-definitions/process-status/process-status-v10.yaml
- `common/responses.yaml`, from https://api.bol.com/registry/api-definitions/common/responses.yaml
- `common/models.yaml`, from https://api.bol.com/registry/api-definitions/common/models.yaml
- `common/problem.yaml`, from https://api.bol.com/registry/api-definitions/common/problem.yaml

bol's server gives `retailer-v10.json` in more than one form at the same address: with or without the member `servers`, and with its members in another order. The rest is the same. This is the form with `servers`.

The folders are as at bol, so that the references between the files, such as `../common/responses.yaml`, resolve.

## Whose they are

The files state no open licence. They are bol's and stand under bol's terms. In their field `termsOfService`, `retailer-v10.json`, `offers/offers-v11.yaml`, `subscriptions/subscriptions-v11.yaml`, `product-content/product-content-v10.yaml`, `promotions/promotions-v10.yaml`, `delivery-promise/delivery-promise-v1.yaml`, `white-spots/white-spots-v1.yaml` and `process-status/process-status-v10.yaml` name https://api.bol.com/retailer/public/Retailer-API/legal/terms-of-service.html.

They are published here by a decision of the maintainer and not by a permission of bol. The licences of this repository, AGPL 3.0 only and the commercial licence, cover only what this repository adds, not these files. This package is independent of bol and not affiliated with it.

## What was made from them

`read/` holds the YAML files above as JSON, made mechanically, with only the file names in their references (`.yaml` to `.json`) changed. It is what the generator reads: `subscriptions/subscriptions-v11.yaml` and `common/models.yaml` are not valid YAML (a quoted text goes on with too little indentation). The files above are unchanged.

## What the profile changes

`profile.json` names the changes the generator reads them with: the operation that stands twice is taken from one file; `ProcessStatus`, `Link`, `Problem` and `Violation` are read once; an EAN is a GTIN; a signature key is Base64 bytes; invoices are JSON, PDF and spreadsheet files, and the two offer reports CSV files; and the two parameters of one place (`rma-id`, `return-id`) have one name.
