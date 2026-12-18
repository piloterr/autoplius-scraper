<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Autoplius Scraper API by Piloterr – scrape Autoplius data as JSON" width="100%"></a>
</p>

# Autoplius Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Autoplius Scraper API** lets you extract public data from Autoplius as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Autoplius Ad API** — Read one Autoplius car ad, including its price, mileage, engine, place, description, and photos.
- **Autoplius Search API** — List used cars on Autoplius from a keyword or a listing URL, with price, year, mileage, and place.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Autoplius Ad API](#autoplius-ad-api) | `/v2/autoplius/ad` | 100 | Read one Autoplius car ad, including its price, mileage, engine, place, description, and photos. |
| [Autoplius Search API](#autoplius-search-api) | `/v2/autoplius/search` | 100 | List used cars on Autoplius from a keyword or a listing URL, with price, year, mileage, and place. |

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

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Autoplius Ad API

Read one Autoplius car ad, including its price, mileage, engine, place, description, and photos.

`GET | POST https://api.piloterr.com/v2/autoplius/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Car ad URL ending in .html. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autoplius/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://en.autoplius.lt/ads/toyota-c-hr-1-8-l-off-road-crossover-2018-gasoline-electricity-33431326.html",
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
  seats?: string;
  engine?: string;
  images?: string[];
  gearbox?: string;
  location?: string;
  body_type?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  drivetrain?: string;
  mileage_km?: number;
  description?: string;
  price_display?: string;
  first_registration?: string;
};

const params = new URLSearchParams({
  "query": "https://en.autoplius.lt/ads/toyota-c-hr-1-8-l-off-road-crossover-2018-gasoline-electricity-33431326.html",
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

{"query": "https://en.autoplius.lt/ads/toyota-c-hr-1-8-l-off-road-crossover-2018-gasoline-electricity-33431326.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "33431326",
  "url": "https://en.autoplius.lt/ads/toyota-c-hr-1-8-l-off-road-crossover-2018-gasoline-electricity-33431326.html",
  "fuel": "Petrol / electricity",
  "name": "Toyota C-HR",
  "year": 2018,
  "color": "Blue",
  "doors": "4/5",
  "image": "https://autoplius-img.dgn.lt/ann_3_429223160/toyota-c-hr-1-8-l-off-road-crossover-2018-gasoline-electricity-0.jpg",
  "price": 15800,
  "seats": "5",
  "engine": "1798 cm³, 122 HP (90kW)",
  "images": [
    "https://autoplius-img.dgn.lt/ann_3_429223160/toyota-c-hr-1-8-l-off-road-crossover-2018-gasoline-electricity-0.jpg",
    "https://autoplius-img.dgn.lt/ann_3_428541820/toyota-c-hr-1-8-l-off-road-crossover-2018-gasoline-electricity-1.jpg"
  ],
  "gearbox": "Automatic",
  "location": "Vilnius, Lithuania",
  "body_type": "Off-road / Crossover",
  "attributes": [
    {
      "name": "First registration",
      "value": "2018-11"
    },
    {
      "name": "Mileage",
      "value": "118 000 km"
    }
  ],
  "drivetrain": "Front wheel drive (FWD)",
  "mileage_km": 118000,
  "description": "Toyota C-HR Hybrid 2018-09\n* Black Edition trim.\n* Imported from Germany.\n* Very beautiful and well-maintained car.",
  "price_display": "15 800 €",
  "first_registration": "2018-11"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `fuel` | string |  |
| `name` | string |  |
| `year` | integer |  |
| `color` | string |  |
| `doors` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `seats` | string |  |
| `engine` | string |  |
| `images` | string[] |  |
| `gearbox` | string |  |
| `location` | string |  |
| `body_type` | string |  |
| `attributes[]` | object[] |  |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `drivetrain` | string |  |
| `mileage_km` | integer |  |
| `description` | string |  |
| `price_display` | string |  |
| `first_registration` | string |  |

## Autoplius Search API

List used cars on Autoplius from a keyword or a listing URL, with price, year, mileage, and place.

`GET | POST https://api.piloterr.com/v2/autoplius/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or an Autoplius listing URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autoplius/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "toyota",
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
  "query": "toyota",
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

{"query": "toyota"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "33431326",
      "url": "https://en.autoplius.lt/ads/toyota-c-hr-1-8-l-off-road-crossover-2018-gasoline-electricity-33431326.html",
      "fuel": "Petrol / electricity",
      "name": "Toyota C-HR",
      "year": 2018,
      "image": "https://autoplius-img.dgn.lt/ann_25_429223160/toyota-c-hr-1-8-l-off-road-crossover-2018-gasoline-electricity.jpg",
      "price": 15800,
      "engine": "1.8 l., 90 kW",
      "gearbox": "Automatic",
      "location": "Vilnius",
      "body_type": "Off-road / Crossover",
      "mileage_km": 118000,
      "image_count": 14,
      "price_display": "15 800 €",
      "first_registration": "2018-11"
    }
  ],
  "pagination": {
    "next": "https://en.autoplius.lt/ads/used-cars?page_nr=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 2423,
    "total_results": 48460
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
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
| `pagination` | object |  |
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
- **One API key, hundreds of sources** — Autoplius plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Autoplius?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/autoplius/ad` **100**, `/v2/autoplius/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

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

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [AutoTrader.ca Scraper API](https://github.com/piloterr/autotraderca-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Autoplius is a trademark of its respective owner. This repository is not affiliated with or endorsed by Autoplius. Examples are released under the MIT license.</sub>
