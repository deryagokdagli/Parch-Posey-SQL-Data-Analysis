-- Parch & Posey şirketinin verileri(hesaplar,siparişler,bölgeler,satış temsilcileri ve web etkinlikleri mevcut)

--1.Her bir primary_poc kişinin tabloda kaç farklı şirket için birincil iletişim kişisi var?
SELECT
	primary_poc,
	count(distinct id)
FROM accounts
GROUP BY 1
ORDER BY 2 desc;

--2.Her şirketin toplam sipariş adedi ve toplam sipariş tutarı?
SELECT 
	account_id,
	a.name as company_name,
	sum(total) as total_quantity,
	sum(total_amt_usd) as total_sales_usd
FROM orders o 
LEFT JOIN accounts a on a.id = o.account_id
GROUP BY 1,2
ORDER BY 1;

--3. Şirketlerin ürün kategorisine göre toplam satış?
SELECT
	account_id,
	a.name as company_name,
	sum(standard_amt_usd) as total_standart,
	sum(gloss_amt_usd) as total_gloss,
	sum(poster_amt_usd) as total_poster
FROM orders o 
LEFT JOIN accounts a on a.id = o.account_id
GROUP BY 1,2
ORDER BY 1;

--4. Şirketlerin aylık satış trendi? 
SELECT
	account_id,
	a.name as company_name,
	to_char(occurred_at::TIMESTAMP, 'YYYY-MM') as month,
	sum(o.total_amt_usd) as monthly_sales
FROM orders o 
LEFT JOIN accounts a on a.id = o.account_id
GROUP BY 1,2,3
ORDER BY 1,2 desc;

--5. Şirketlerin en sonki aylık satışları? 
with t1 as (
	SELECT
		account_id,
		a.name as company_name,
		to_char(occurred_at::TIMESTAMP, 'YYYY-MM') as date,
		sum(total_amt_usd) as total_monthly_sales,
		ROW_NUMBER() OVER (PARTITION BY account_id ORDER BY to_char(occurred_at::TIMESTAMP, 'YYYY-MM')desc) as last_months
	FROM orders o
	LEFT JOIN accounts a on a.id = o.account_id
	GROUP BY 1,2,3
	ORDER BY 1,2
)
SELECT
	company_name,
	date,
	total_monthly_sales
FROM t1
WHERE last_months = 1;

--6. Şirketlerin satış temsilcileri hangi bölgeden sorumlu?
SELECT 
	accounts.name as company_name,
	primary_poc,
	region.name as region
FROM accounts
left join sales_reps on sales_reps.id = accounts.sales_rep_id
left join region on region.id = sales_reps.region_id
ORDER BY 3;

--7. Mesela West bölgesinden sorumlu olanlara bakalım.
SELECT 
    a.name AS company_name,
    a.primary_poc,
    r.name AS region
FROM accounts a
LEFT JOIN sales_reps s ON s.id = a.sales_rep_id
LEFT JOIN region r ON r.id = s.region_id
WHERE r.name = 'West';

--8. Hangi satış temsilcisi en çok satış yapmış (adet ve USD cinsinden)?
SELECT 
	primary_poc,
	sum(coalesce(o.total,0)) as total_quantity,
	sum(coalesce(o.total_amt_usd,0)) as total_usd
FROM accounts a
LEFT JOIN orders o on o.account_id = a.id
GROUP BY 1
ORDER BY 3 desc;

--9. Hangi bölge toplam satışta önde? 
SELECT 
	r.name,
	sum(total_amt_usd)
FROM orders o 
LEFT JOIN accounts a on a.id = o.account_id
LEFT JOIN sales_reps sr on sr.id = a.sales_rep_id
LEFT JOIN region r on r.id = sr.region_id
GROUP BY 1
ORDER BY 2 desc;

--10. Her bölgeye göre hangi ürün kategorisi daha fazla satış yapıyor?
SELECT 
	r.name,
	sum(standard_amt_usd) as std_usd,
	sum(gloss_amt_usd) as g_usd,
	sum(poster_amt_usd) as p_usd
FROM orders o 
LEFT JOIN accounts a on a.id = o.account_id
LEFT JOIN sales_reps sr on sr.id = a.sales_rep_id
LEFT JOIN region r on r.id = sr.region_id
GROUP BY 1
ORDER BY 2 desc;
--Ben standard ürün satışına göre sıralama yaptım, çünkü bu satırdaki diğer ürün kategorilerinin değerleri de en yüksek seviyedeydi. Yani bilinçli olarak en güçlü bölgeyi öne çıkarmak için standart sütununu referans aldım.

--11. Web siteye sık giren firmaların satışları daha mı yüksek?
with order_stats as (SELECT 
	account_id,
	count(occurred_at) as order_count,
	sum(total_amt_usd) as total_sales 
FROM orders  
GROUP BY 1),

		web_stats as (SELECT
			account_id,
			count(occurred_at) as login_count
		FROM web_events
		GROUP BY 1)

SELECT  
	os.account_id,
	order_count,
	total_sales,
	login_count
FROM order_stats os
LEFT JOIN web_stats ws on ws.account_id = os.account_id
ORDER BY 4 desc;

--12. Her firmaya ait siparişlerin tarih sırasına göre toplam satışı nedir? (kümülatif toplam)
SELECT  
	account_id,
	occurred_at::TIMESTAMP,
	total_amt_usd,
	sum(total_amt_usd) over (PARTITION BY account_id ORDER BY occurred_at::TIMESTAMP) as cumulative_sales
FROM orders
ORDER BY 1,2;

--13. Her siparişin firma içindeki satış büyüklüğüne göre sırası ve yüzdelik değeri nedir?
SELECT 
	account_id,
	occurred_at::TIMESTAMP,
	total_amt_usd,
	rank() over (PARTITION BY account_id ORDER BY total_amt_usd desc) as order_rank,
	PERCENT_RANK() OVER (PARTITION BY account_id ORDER BY total_amt_usd desc) as order_percentile
FROM orders;

--14. Her satırda o firmaya ait en son sipariş ve en son site giriş tarihi nedir? 
SELECT
	o.account_id,
	max(o.occurred_at::TIMESTAMP) as last_order,
	max(we.occurred_at::TIMESTAMP) as last_login
FROM orders o
LEFT JOIN web_events we on we.account_id = o.account_id
GROUP BY 1
ORDER BY 1;
--veya
WITH last_orders AS (
    SELECT account_id, 
    MAX(occurred_at::TIMESTAMP) AS last_order_date
    FROM orders
    GROUP BY account_id
    ORDER BY 1
),
last_logins AS (
    SELECT account_id, 
    MAX(occurred_at::TIMESTAMP) AS last_login_date
    FROM web_events
    GROUP BY account_id
    ORDER BY 1
)
SELECT 
    lo.account_id,
    lo.last_order_date,
    ll.last_login_date
FROM last_orders lo
LEFT JOIN last_logins ll ON lo.account_id = ll.account_id;

--15. Bir web girişinin, o firmadaki top 3 en yoğun giriş günlerini bulalım.
with daily_visits as (
	SELECT 
		account_id,
		date(occurred_at) visit_date,
		count(occurred_at) as daily_visit,
		ROW_NUMBER() over (PARTITION BY account_id ORDER BY count(occurred_at)desc) as visit_rank
	FROM web_events
	GROUP BY 1,2
)

SELECT  
	*
FROM daily_visits
where visit_rank <=3
ORDER BY 1;

--16. Siparişleri firma içi sıralama ve yüzdelik gösterim
SELECT 
	account_id,
	occurred_at::TIMESTAMP,
	total_amt_usd,
	ROW_NUMBER() over(PARTITION BY account_id ORDER BY total_amt_usd desc),
	PERCENT_RANK() over(PARTITION BY account_id ORDER BY total_amt_usd desc)
FROM orders;











