# Деректер қорының құжаттамасы

## 15 міндетті кесте
`customers` — клиенттер; `customer_addresses` — мекенжайлар; `customer_segments` — сегменттер; `registration_sources` — тіркелу арналары; `products` — тауарлар; `categories` — категориялар; `orders` — тапсырыстар; `order_items` — тапсырыс позициялары; `payments` — төлемдер; `discounts` — жеңілдіктер; `coupons` — промокодтар; `reviews` — пікірлер; `returns` — қайтарымдар; `return_items` — қайтарылған тауарлар; `customer_activity` — сайт әрекеттері.

## Байланыстар
Customers 1:M Orders, Addresses, Reviews, Returns, Activity. Orders 1:M Order Items және Payments. Products 1:M Order Items, Reviews. Categories 1:M Products. Segments және Registration Sources 1:M Customers. Discounts 1:M Coupons; Coupons 1:M Orders. Returns 1:M Return Items.

## Ескерту
CLV тарихи сатып алу сомасының proxy-нұсқасы ретінде есептеледі. Churn proxy — соңғы 180 күнде тапсырыс жасамаған клиенттер. Нақты болжамдық CLV/Churn моделі қосымша деректер мен модельдеуді қажет етеді.
