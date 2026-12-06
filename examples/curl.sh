#!/usr/bin/env bash
# Every AliExpress endpoint with example parameters. Each successful call costs 1 credit.
# Travel dates were set when this file was generated: move them forward if they have passed.
#
#   export API_KEY=sk_live_...
#   bash examples/curl.sh

set -euo pipefail

# Autocomplete
curl -s "https://api.perceptlayer.com/v1/aliexpress/autocomplete?query=phone+case" -H "X-API-Key: $API_KEY"

# Product
curl -s "https://api.perceptlayer.com/v1/aliexpress/product?product_id=3256812407941674" -H "X-API-Key: $API_KEY"

# Product Description
curl -s "https://api.perceptlayer.com/v1/aliexpress/product-description?description_ref=MTAwNTAxMjU5NDI1NjQyNnxTN2E4NmVjMjU3MjgwNDk5NjlhNGUwNTIyYTMwMTNjZjViLmpzb258ODMzYzIwNjJlNzM4ZWQ0OWE3MTcwNDQ2ODIzZWIzMTl8MjY3ODI4MDE2MA" -H "X-API-Key: $API_KEY"

# Product Reviews
curl -s "https://api.perceptlayer.com/v1/aliexpress/product-reviews?product_id=3256812407941674&page=1&page_size=20&filter=all" -H "X-API-Key: $API_KEY"

# Product Shipping
curl -s "https://api.perceptlayer.com/v1/aliexpress/product-shipping?product_id=3256812407941674&country=DE" -H "X-API-Key: $API_KEY"

# Search
curl -s "https://api.perceptlayer.com/v1/aliexpress/search?query=wireless+earbuds&page=1&sort=orders" -H "X-API-Key: $API_KEY"

# Store
curl -s "https://api.perceptlayer.com/v1/aliexpress/store?seller_id=2678280160&store_id=1103573332" -H "X-API-Key: $API_KEY"

# Store Benefits
curl -s "https://api.perceptlayer.com/v1/aliexpress/store-benefits?seller_id=2678280160&store_id=1103573332" -H "X-API-Key: $API_KEY"

# Store Products
curl -s "https://api.perceptlayer.com/v1/aliexpress/store-products?seller_id=2678280160&store_id=1103573332" -H "X-API-Key: $API_KEY"
