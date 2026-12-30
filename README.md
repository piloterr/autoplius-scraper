<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autoplius-scraper"><img src="images/banner.png" alt="Autoplius Scraper API by Piloterr – scrape Autoplius data as JSON" width="100%"></a>
</p>

# Autoplius Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autoplius-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Autoplius Scraper API** lets you extract public data from Autoplius as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Autoplius Ad API** — Read one Autoplius car ad from its URL: price, year, mileage, engine, gearbox, location, description, photos and the full table of specifications.
- **Autoplius Search API** — Search used cars on Autoplius by keyword or results page URL and get each offer with price, year, mileage, fuel, gearbox, town and ad link.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Autoplius Ad API](#autoplius-ad-api) | `/v2/autoplius/ad` | 100 | Read one Autoplius car ad from its URL |
| [Autoplius Search API](#autoplius-search-api) | `/v2/autoplius/search` | 100 | Search used cars on Autoplius by keyword or results page URL and get each offer with price, year, mileage, fuel, gearbox, town and ad link. |

## Table of contents

- [How it works](#how-it-works)
- [Autoplius Ad API](#autoplius-ad-api)
- [Autoplius Search API](#autoplius-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autoplius-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Autoplius Ad API

Read one Autoplius car ad from its URL: price, year, mileage, engine, gearbox, location, description, photos and the full table of specifications.

`GET | POST https://api.piloterr.com/v2/autoplius/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of a car ad on autoplius.lt, ending with the ad number and .html. Results pages and keywords are rejected. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autoplius/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://en.autoplius.lt/ads/volvo-v90-2-0-l-wagon-2017-diesel-33438794.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutopliusAd = {
  id?: string;
  url?: string;
  fuel?: string;
  name?: string;
  year?: number;
  color?: string;
  doors?: string;
  image?: string;
  price?: number;
  seats?: unknown;
  engine?: string;
  images?: string[];
  gearbox?: string;
  location?: string;
  body_type?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  drivetrain?: unknown;
  mileage_km?: number;
  description?: string;
  price_display?: string;
  first_registration?: string;
};

const params = new URLSearchParams({
  "query": "https://en.autoplius.lt/ads/volvo-v90-2-0-l-wagon-2017-diesel-33438794.html",
});

const response = await fetch(`https://api.piloterr.com/v2/autoplius/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutopliusAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autoplius/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://en.autoplius.lt/ads/volvo-v90-2-0-l-wagon-2017-diesel-33438794.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "33438794",
  "url": "https://en.autoplius.lt/ads/volvo-v90-2-0-l-wagon-2017-diesel-33438794.html",
  "fuel": "Diesel",
  "name": "Volvo V90",
  "year": 2017,
  "color": "Black",
  "doors": "4/5",
  "image": "https://autoplius-img.dgn.lt/ann_3_429974514/volvo-v90-2-0-l-wagon-2017-diesel-0.jpg",
  "price": 10499,
  "seats": null,
  "engine": "1969 cm³, 150 HP (110kW)",
  "images": [
    "https://autoplius-img.dgn.lt/ann_3_429974514/volvo-v90-2-0-l-wagon-2017-diesel-0.jpg",
    "https://autoplius-img.dgn.lt/ann_3_429993416/volvo-v90-2-0-l-wagon-2017-diesel-1.jpg"
  ],
  "gearbox": "Automatic",
  "location": "Marijampolė, Lithuania",
  "body_type": "Wagon",
  "attributes": [
    {
      "name": "First registration",
      "value": "2017-10"
    },
    {
      "name": "Mileage",
      "value": "261 500 km"
    }
  ],
  "drivetrain": null,
  "mileage_km": 261500,
  "description": "VOLVO V90 2.0D GEARTRONIC\nRich equipment – comfortable journeys.\nTechnically everything works flawlessly.\nNot driven in Lithuania.\nEngine…",
  "price_display": "10 499 €",
  "first_registration": "2017-10"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Autoplius ad number. |
| `url` | string | Canonical URL of the ad. |
| `fuel` | string | Fuel type. |
| `name` | string | Make and model shown in the ad title. |
| `year` | integer | Year of the car. |
| `color` | string | Body colour. |
| `doors` | string | Number of doors, as written by the site. |
| `image` | string | URL of the first photo. |
| `price` | integer | Asking price in euros. |
| `seats` | null | Number of seats, or null when not shown. |
| `engine` | string | Displacement and power. |
| `images` | string[] | Image URLs found on the ad page. |
| `gearbox` | string | Gearbox type. |
| `location` | string | Town and country of the car. |
| `body_type` | string | Body style, such as Wagon. |
| `attributes[]` | object[] | Specification rows of the page, each with name and value. |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `drivetrain` | null | Driven wheels, or null when not shown. |
| `mileage_km` | integer | Mileage in kilometres. |
| `description` | string | Text written by the seller, with line breaks. |
| `price_display` | string | Price text as shown on the page. |
| `first_registration` | string | First registration as year and month. |

## Autoplius Search API

Search used cars on Autoplius by keyword or results page URL and get each offer with price, year, mileage, fuel, gearbox, town and ad link.

`GET | POST https://api.piloterr.com/v2/autoplius/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword searched among used cars, or the URL of a results page on autoplius.lt, including page_nr. Up to 500 characters. The URL of a single ad is rejected. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autoplius/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "volvo v90",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutopliusSearch = {
  results?: {
    id?: string;
    url?: string;
    fuel?: string;
    name?: string;
    year?: number;
    image?: string;
    price?: number;
    engine?: string;
    gearbox?: string;
    location?: string;
    body_type?: string;
    mileage_km?: number;
    image_count?: number;
    price_display?: string;
    first_registration?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "volvo v90",
});

const response = await fetch(`https://api.piloterr.com/v2/autoplius/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutopliusSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autoplius/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "volvo v90"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "33061140",
      "url": "https://en.autoplius.lt/ads/volvo-v90-2-0-l-wagon-2017-diesel-33061140.html",
      "fuel": "Diesel",
      "name": "Volvo V90",
      "year": 2017,
      "image": "https://autoplius-img.dgn.lt/ann_26_422721780/volvo-v90-2-0-l-wagon-2017-diesel.jpg",
      "price": 7400,
      "engine": "2.0 l., 110 kW",
      "gearbox": "Manual",
      "location": "Raseiniai",
      "body_type": "Wagon",
      "mileage_km": 383000,
      "image_count": 4,
      "price_display": "7 400 €",
      "first_registration": "2017-11"
    },
    {
      "id": "33438794",
      "url": "https://en.autoplius.lt/ads/volvo-v90-2-0-l-wagon-2017-diesel-33438794.html",
      "fuel": "Diesel",
      "name": "Volvo V90",
      "year": 2017,
      "image": "https://autoplius-img.dgn.lt/ann_26_429974514/volvo-v90-2-0-l-wagon-2017-diesel.jpg",
      "price": 10499,
      "engine": "2.0 l., 110 kW",
      "gearbox": "Automatic",
      "location": "Marijampolė",
      "body_type": "Wagon",
      "mileage_km": 261500,
      "image_count": 4,
      "price_display": "10 499 €",
      "first_registration": "2017-10"
    }
  ],
  "pagination": {
    "next": "https://en.autoplius.lt/ads/used-cars?qt=volvo+v90&page_nr=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 8,
    "total_results": 141
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Cars of the page: id, name, url, price, price_display, first_registration, year, body_type, fuel, gearbox, engine, mileage_km, location, image and image_count. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].fuel` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].engine` | string |  |
| `results[].gearbox` | string |  |
| `results[].location` | string |  |
| `results[].body_type` | string |  |
| `results[].mileage_km` | integer |  |
| `results[].image_count` | integer |  |
| `results[].price_display` | string |  |
| `results[].first_registration` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the following page. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Autoplius plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autoplius-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Autoplius?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/autoplius/ad` **100**, `/v2/autoplius/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=autoplius-scraper) for plans.

### What data does the Autoplius API return?

Each endpoint returns structured JSON: **Autoplius Ad** — `id`, `url`, `fuel`, `name`, `year`, `color`; **Autoplius Search** — `results[]`, `results[].id`, `results[].url`, `results[].fuel`, `results[].name`, `results[].year`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autoplius-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autoplius-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autoplius-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autoplius-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Autoplius is a trademark of its respective owner. This repository is not affiliated with or endorsed by Autoplius. Examples are released under the MIT license.</sub>
