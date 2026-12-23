# ShopEasy sample application

A small Java e-commerce store for testing Splunk AppDynamics APM, browser real user monitoring (EUM) and
browser-to-backend correlation, with a Selenium driver that plays customer journeys.

## Parts

| Tier | Port | What it does |
|---|---|---|
| `web-store` | 8080 | Spring Boot + Thymeleaf pages, the session cart, Ajax endpoints, and the browser agent snippet |
| `catalog-service` | 8081 | Products, categories, search and stock (MySQL database `shopeasy_catalog`) |
| `order-service` | 8082 | Places orders: reserves stock in the catalog, authorizes payment, saves the order (MySQL database `shopeasy_orders`) |
| `payment-service` | 8083 | Card authorization |
| `load-driver` | | Python + Selenium, headless Chrome shoppers |

Built-in behaviour to look at in AppDynamics:

- Searches of 7 or more characters, or with no name match, also scan product descriptions (0.3–0.9 seconds);
  "vintage" takes about 2.5 seconds.
- Card `4000 0000 0000 0002` is declined (HTTP 402); `4111 1111 1111 1111` is approved.
- Orders over $1,500 go through a 1.5–3 second fraud screening (the gaming laptop journey).
- About 2% of payments fail with a gateway timeout (HTTP 502 from payment, HTTP 500 on checkout).
- The Robot Vacuum page (`/product?id=203`) throws a JavaScript error in its recommendations widget.
- Adding to cart and loading recommendations are Ajax calls, so they correlate with backend transactions.
- Every page view and Ajax request carries user data: customer ID, name, loyalty tier, city and cart value.

## Journeys (load driver)

| Journey | Weight | Steps |
|---|---|---|
| `browse` | 20 | home, category, product, home |
| `search_and_view` | 20 | home, search, product, sometimes a second product |
| `purchase` | 30 | sign in, search, product, add to cart, sometimes a second item, cart, checkout, confirmation |
| `abandoned_cart` | 12 | sign in, category, product, add to cart, cart, leave |
| `declined_purchase` | 6 | purchase with the declined test card |
| `big_ticket_purchase` | 6 | gaming laptop purchase (fraud screening) |
| `robot_vacuum_visit` | 6 | product page with a JavaScript error |

Each journey uses a new browser, so it is a new EUM session. Customers are `C1001`–`C1040`.

## Setup

1. `bin/install-prereqs.sh` (Ubuntu 24.04, uses sudo): Java 17, Maven, MySQL, Python 3 venv and Google Chrome.
   It also creates the two databases and a local-only `shopeasy` user (password `shopeasy`). To point the
   services at another database, set `SHOPEASY_CATALOG_DB_URL`, `SHOPEASY_ORDERS_DB_URL`, `SHOPEASY_DB_USER`
   and `SHOPEASY_DB_PASSWORD` in `config/shopeasy.env`.
2. `cp config/shopeasy.env.example config/shopeasy.env && chmod 600 config/shopeasy.env`, then fill in
   the Controller host, `APPD_ACCESS_KEY`, `SHOPEASY_EUM_APP_KEY` and the EUM beacon URL.
3. `bin/setup.sh`: downloads the latest Java agent and machine agent with `bin/appd-download-binary.sh`
   (newer agents work with older Controllers), unpacks them into `agent/` and `machine-agent/`, trusts the
   Controller's certificate, points the machine agent at the Controller with Server Visibility on, builds the
   services and creates the load driver's Python environment. To use a specific agent version, put its zip
   in `downloads/` first. To move to newer agents later, run `bin/stop.sh`, delete `agent/`,
   `machine-agent/` and `downloads/`, then run `bin/setup.sh` and `bin/start.sh` again.

## Updating

`install-prereqs.sh` is safe to run again and picks up anything new, such as the MySQL databases.

```bash
bin/stop.sh
git pull
bin/install-prereqs.sh
bin/setup.sh
bin/start.sh && bin/load-start.sh
```

## Running

```bash
bin/start.sh          # machine agent, then the services with the Java agent
bin/load-start.sh     # Selenium shoppers in the background (LOAD_USERS in the env file)
bin/status.sh
tail -f logs/load-driver.log
bin/load-stop.sh
bin/stop.sh           # load driver, services and machine agent
```

`load-driver/.venv/bin/python load-driver/journeys.py --once` runs every journey once in the foreground.
