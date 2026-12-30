<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=nos-scraper"><img src="images/banner.png" alt="NOS Scraper API by Piloterr – scrape NOS data as JSON" width="100%"></a>
</p>

# NOS Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=nos-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr NOS Scraper API** lets you extract public data from NOS as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **NOS Article API** — Get the headline, summary, byline, dates, section, image and body paragraphs of a NOS news article from its URL, for monitoring or text analysis.
- **NOS Search API** — List NOS news stories from the front page or a section page, or filter the front page by keyword, to get titles, URLs and images for monitoring.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [NOS Article API](#nos-article-api) | `/v2/nos/article` | 100 | Get the headline, summary, byline, dates, section, image and body paragraphs of a NOS news article from its URL, for monitoring or text analysis. |
| [NOS Search API](#nos-search-api) | `/v2/nos/search` | 100 | List NOS news stories from the front page or a section page, or filter the front page by keyword, to get titles, URLs and images for monitoring. |

## Table of contents

- [How it works](#how-it-works)
- [NOS Article API](#nos-article-api)
- [NOS Search API](#nos-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=nos-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## NOS Article API

Get the headline, summary, byline, dates, section, image and body paragraphs of a NOS news article from its URL, for monitoring or text analysis.

`GET | POST https://api.piloterr.com/v2/nos/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a story on nos.nl, or its path starting with a slash. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/nos/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://nos.nl/artikel/2645577-zeker-twee-doden-na-instorten-wooncomplex-in-leverkusen-ravage-in-woonwijk",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type NosArticle = {
  url?: string;
  title?: string;
  authors?: string[];
  section?: string;
  image_url?: string;
  paragraphs?: string[];
  updated_at?: string;
  description?: string;
  published_at?: string;
};

const params = new URLSearchParams({
  "query": "https://nos.nl/artikel/2645577-zeker-twee-doden-na-instorten-wooncomplex-in-leverkusen-ravage-in-woonwijk",
});

const response = await fetch(`https://api.piloterr.com/v2/nos/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as NosArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/nos/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://nos.nl/artikel/2645577-zeker-twee-doden-na-instorten-wooncomplex-in-leverkusen-ravage-in-woonwijk"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://nos.nl/artikel/2645577-zeker-twee-doden-na-instorten-wooncomplex-in-leverkusen-ravage-in-woonwijk",
  "title": "Zeker twee doden na instorten wooncomplex in Leverkusen, ravage in woonwijk",
  "authors": [
    "example"
  ],
  "section": "Buitenland",
  "image_url": "https://images.cdn.nos.nl/5/H/S/Q/4/E/CUh2A6kghX5cWaDqLacTJin6GHzv3vwSJ4dzxFv/8x420x3984x2241-3840x2160.webp",
  "paragraphs": [
    "In de Duitse stad Leverkusen is vannacht een appartementencomplex ingestort. Daarbij zijn zeker twee doden gevallen. Hun lichamen zijn ur…",
    "Volgens binnenlandminister Reul van de deelstaat Noordrijn-Westfalen stortte het gebouw van vier verdiepingen in na een explosie op de bo…"
  ],
  "updated_at": "2026-12-28T15:47:16+01:00",
  "description": "Op beelden is de totale verwoesting van het gebouw te zien. Alle vier de verdiepingen zijn ingestort na meldingen uit de buurt over explo…",
  "published_at": "2026-12-28T07:44:48+01:00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the article. |
| `title` | string | Headline of the article. |
| `authors` | string[] | Byline: names or editorial desks. |
| `section` | string | Section of the story, such as Buitenland or Binnenland. |
| `image_url` | string | URL of the main image. |
| `paragraphs` | string[] | Body text in reading order, one string per paragraph. |
| `updated_at` | string | Date and time of the last update, ISO 8601. |
| `description` | string | Summary published with the article. |
| `published_at` | string | Publication date and time, ISO 8601. |

## NOS Search API

List NOS news stories from the front page or a section page, or filter the front page by keyword, to get titles, URLs and images for monitoring.

`GET | POST https://api.piloterr.com/v2/nos/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | Empty for the front page, a full nos.nl URL, or a keyword that filters the front-page titles. |
| `page` | number | — | Slice of 20 cards, starting at 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/nos/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "cuba",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type NosSearch = {
  results?: {
    url?: string;
    title?: string;
    image_url?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "cuba",
});

const response = await fetch(`https://api.piloterr.com/v2/nos/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as NosSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/nos/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "cuba"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://nos.nl/artikel/2645627-europese-landen-rusland-en-china-kritisch-op-aanval-cuba",
      "title": "Europese landen, Rusland en China kritisch op aanval Cuba",
      "image_url": "https://images.cdn.nos.nl/1/9/9/5/V/1/AxiWRRkBoqcbXShFtcgexitSCr3jLpnB8xtuS7K/224x1x3552x2664-960x720.webp"
    },
    {
      "url": "https://nos.nl/collectie/14009/artikel/2592309-amerikaanse-aanval-op-cuba-voor-veel-latijns-amerikanen-een-deja-vu",
      "title": "Amerikaanse aanval op Cuba voor veel Latijns-Amerikanen een déjà vu",
      "image_url": "https://images.cdn.nos.nl/5/q/y/h/c/x/VgACiECwvBnAcXjyRKHVBJNe4XkHpfkz5AdQ6R/34x1x1928x1446-768x576.webp"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 20,
    "total_pages": 2,
    "total_results": 35
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Story cards: title, url and, when the card has one, image_url. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `results[].image_url` | string |  |
| `pagination` | object | page, per_page (cards returned), total_results, total_pages and next (null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — NOS plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=nos-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape NOS?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/nos/article` **100**, `/v2/nos/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=nos-scraper) for plans.

### What data does the NOS API return?

Each endpoint returns structured JSON: **NOS Article** — `url`, `title`, `authors`, `section`, `image_url`, `paragraphs`; **NOS Search** — `results[]`, `results[].url`, `results[].title`, `results[].image_url`, `pagination`, `pagination.next`.

### How do I paginate NOS results?

Use the `page` parameter and keep requesting while the response indicates more results.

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

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=nos-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=nos-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=nos-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=nos-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>NOS is a trademark of its respective owner. This repository is not affiliated with or endorsed by NOS. Examples are released under the MIT license.</sub>
