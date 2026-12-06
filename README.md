# AliExpress API

AliExpress API for product search, product details, reviews, shipping, stores and store products as JSON. Nine endpoints, 1 credit per call.

This repo has runnable Python, JavaScript and cURL examples for every AliExpress endpoint, MCP setup for AI agents, and real responses recorded from the API in [`samples/`](samples). The API is [Perceptlayer](https://perceptlayer.com/apis/aliexpress?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api): one key for 650+ websites and 3,500+ endpoints, structured JSON, and you pay only for calls that return data.

## Quick start

1. [Sign up](https://perceptlayer.com/signup?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api) with your email. New accounts get 100 free credits, no card.
2. Create a key in the [dashboard](https://perceptlayer.com/dashboard/keys?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api) and export it: `export API_KEY=sk_live_...`
3. Run an example:

```bash
curl -s "https://api.perceptlayer.com/v1/aliexpress/search?query=wireless+earbuds&page=1&sort=orders" -H "X-API-Key: $API_KEY"
```

Response, shortened from [`samples/search.json`](samples/search.json):

```json
{
  "success": true,
  "data": {
    "query": "wireless earbuds",
    "sort": "orders",
    "page": 1,
    "page_size": 60,
    "total_results": 16557,
    "has_more": true,
    "results": [
      {
        "product_id": "3256812408115438",
        "title": "HTC NE79 TWS Bluetooth 6.0 Earbuds AI Translation 135 Languages ENC Noise Cancelling HiFi Stereo Headphones with LED Display",
        "url": "https://www.aliexpress.com/item/3256812408115438.html",
        "image_url": "https://ae-pic-a1.aliexpress-media.com/kf/Sff7e4be36c804173b8bf2ad0f4a81b0bA.png",
        "image_urls": [
          "https://ae-pic-a1.aliexpress-media.com/kf/Sff7e4be36c804173b8bf2ad0f4a81b0bA.png",
          "https://ae-pic-a1.aliexpress-media.com/kf/S25359d9379c446fda439fce29d51cb2dr.jpg",
          "https://ae-pic-a1.aliexpress-media.com/kf/S1c0239287fab4907bc957afb4c622d22z.jpg"
        ],
        "price": {
          "amount": 4.35,
          "currency": "USD",
          "formatted": "US $4.35"
        },
        "original_price": {
          "amount": 17.31,
          "currency": "USD",
          "formatted": "US $17.31"
        },
        "discount_percent": 74,
        "rating": 4.9,
        "sold_count": 17921,
        "sold_text": "10,000+ sold",
        "selling_points": [
          "Fastest delivery in 6 days"
        ],
        "promotion": "Dollar Express",
        "is_sponsored": false
      },
  ...
```

## Endpoints

9 endpoints. Every successful call costs 1 credit.

| Endpoint | Request | Required parameters | Recorded response |
| --- | --- | --- | --- |
| [Autocomplete](https://docs.perceptlayer.com/api-reference/aliexpress/autocomplete?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api) | `GET /v1/aliexpress/autocomplete` | `query` | [sample](samples/autocomplete.json) |
| [Product](https://docs.perceptlayer.com/api-reference/aliexpress/product?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api) | `GET /v1/aliexpress/product` | `product_id` | [sample](samples/product.json) |
| [Product Description](https://docs.perceptlayer.com/api-reference/aliexpress/product-description?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api) | `GET /v1/aliexpress/product-description` | `description_ref` | [sample](samples/product-description.json) |
| [Product Reviews](https://docs.perceptlayer.com/api-reference/aliexpress/product-reviews?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api) | `GET /v1/aliexpress/product-reviews` | `product_id`, `page`, `page_size`, `filter` | [sample](samples/product-reviews.json) |
| [Product Shipping](https://docs.perceptlayer.com/api-reference/aliexpress/product-shipping?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api) | `GET /v1/aliexpress/product-shipping` | `product_id`, `country` | [sample](samples/product-shipping.json) |
| [Search](https://docs.perceptlayer.com/api-reference/aliexpress/search?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api) | `GET /v1/aliexpress/search` | `query`, `page`, `sort` | [sample](samples/search.json) |
| [Store](https://docs.perceptlayer.com/api-reference/aliexpress/store?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api) | `GET /v1/aliexpress/store` | `seller_id`, `store_id` | [sample](samples/store.json) |
| [Store Benefits](https://docs.perceptlayer.com/api-reference/aliexpress/store-benefits?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api) | `GET /v1/aliexpress/store-benefits` | `seller_id`, `store_id` | [sample](samples/store-benefits.json) |
| [Store Products](https://docs.perceptlayer.com/api-reference/aliexpress/store-products?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api) | `GET /v1/aliexpress/store-products` | `seller_id`, `store_id` | [sample](samples/store-products.json) |

Full parameter reference: [docs.perceptlayer.com](https://docs.perceptlayer.com/api-reference/aliexpress/search?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api). OpenAPI: [`https://perceptlayer.com/openapi.json`](https://perceptlayer.com/openapi.json).

## What you can get

The AliExpress API returns AliExpress data as JSON through 9 endpoints.

- **Search:** `search` takes `query`, `page` and `sort` (default, orders, price_asc or price_desc), with `min_price`, `max_price`, `ship_from` and `filters[]`; `autocomplete` takes a partial `query`.
- **Products:** `product` takes a `product_id`; `product-description` takes a `description_ref`; `product-shipping` takes a `product_id` and `country`; `product-reviews` takes a `product_id`, `page`, `page_size` and `filter` (all, local, image or additional).
- **Stores:** `store`, `store-benefits` and `store-products` take a `seller_id` and `store_id`.

The recorded search for "wireless earbuds" sorted by orders returns `results`, each with `product_id`, `title`, `price`, `original_price`, `discount_percent`, `rating`, `sold_count` and `is_sponsored`, plus `total_results`, `page_size`, `has_more` and `facets`.

## Examples

### Python

[`examples/python/search.py`](examples/python/search.py)

```python
import json
import os

import requests

params = {
    "query": "wireless earbuds",
    "page": 1,
    "sort": "orders",
}

response = requests.get(
    "https://api.perceptlayer.com/v1/aliexpress/search",
    params=params,
    headers={"X-API-Key": os.environ["API_KEY"]},
    timeout=60,
)
if not response.ok:
    raise SystemExit(response.json()["error"]["message"])

print("credits used:", response.headers["X-Credits-Used"])
print(json.dumps(response.json(), indent=2)[:4000])
```

### JavaScript (Node.js 18+)

[`examples/javascript/search.mjs`](examples/javascript/search.mjs)

```js
const url = new URL("https://api.perceptlayer.com/v1/aliexpress/search");
url.searchParams.set("query", "wireless earbuds");
url.searchParams.set("page", "1");
url.searchParams.set("sort", "orders");

const response = await fetch(url, {
  headers: { "X-API-Key": process.env.API_KEY },
  signal: AbortSignal.timeout(60_000),
});
const body = await response.json();
if (!response.ok) throw new Error(body.error.message);

console.log("credits used:", response.headers.get("X-Credits-Used"));
console.log(JSON.stringify(body, null, 2).slice(0, 4000));
```

### cURL

[`examples/curl.sh`](examples/curl.sh) calls every endpoint with example parameters.

## Use from AI agents (MCP)

Perceptlayer runs a remote MCP server at `https://api.perceptlayer.com/mcp`. An agent finds the AliExpress endpoints with `search_endpoints`, reads their parameters with `get_endpoint` and calls them with `call_endpoint`.

Claude Code:

```bash
claude mcp add --transport http perceptlayer https://api.perceptlayer.com/mcp --header "X-API-Key: $API_KEY"
```

Cursor: [`examples/mcp/cursor.json`](examples/mcp/cursor.json). VS Code: [`examples/mcp/vscode.json`](examples/mcp/vscode.json). Claude and ChatGPT connectors can sign in with OAuth instead of a key. Setup for other clients: [docs.perceptlayer.com/ai-agents](https://docs.perceptlayer.com/ai-agents?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api).

## Use cases

- Find products and suppliers for a niche
- Track prices and discounts for products you sell or source
- Compare ratings and units sold across listings
- Check shipping options to a country before sourcing

## Pricing

- 1 credit per successful call. Invalid parameters, empty results, rate limits and source outages cost nothing; the `X-Credits-Used` header reports each call's cost.
- 100 free credits on signup, no card.
- Prepaid packs, no subscription: from $15 for 10,000 credits ($1.50 per 1,000 calls) down to $0.60 per 1,000. Credits last 12 months. [Pricing](https://perceptlayer.com/pricing?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api).

## FAQ

#### Do I need an AliExpress affiliate account?

No. You call this AliExpress API with your Perceptlayer key in the `X-API-Key` header, with no AliExpress account to set up.

#### How much does the AliExpress API cost?

Each successful call costs one credit. New accounts get free credits to start, and credit packs bring the price down as you scale.

#### What format are responses in?

Every endpoint returns JSON, with no HTML parsing on your side.

## More website APIs

Same key, same JSON conventions: [Amazon](https://github.com/pratik-dani/amazon-api) · [Zillow](https://github.com/pratik-dani/zillow-api) · [Google Maps](https://github.com/pratik-dani/google-maps-api) · [Google Flights](https://github.com/pratik-dani/google-flights-api) · [Booking.com](https://github.com/pratik-dani/booking-api) · [Airbnb](https://github.com/pratik-dani/airbnb-api) · [Indeed](https://github.com/pratik-dani/indeed-api) · [Walmart](https://github.com/pratik-dani/walmart-api) · [Trustpilot](https://github.com/pratik-dani/trustpilot-api) · [Google Trends](https://github.com/pratik-dani/google-trends-api) · [Google Finance](https://github.com/pratik-dani/google-finance-api) · [Trainline](https://github.com/pratik-dani/trainline-api). All 650+ websites and 3,500+ endpoints: [perceptlayer.com/apis](https://perceptlayer.com/apis?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api).

## License

The examples in this repo are MIT licensed. Calls go to the Perceptlayer API under its [terms](https://perceptlayer.com/legal/terms?utm_source=github&utm_medium=referral&utm_campaign=aliexpress-api).
