-- Case 1 – Analisis Kinerja Penjualan & Profitabilitas

-- 1) Hitung total penjualan, total profit, dan total kuantitas produk terjual.
SELECT ROUND(SUM(sales)) AS total_sales,
	ROUND(SUM(profit)) AS total_profit, 
	ROUND(SUM(quantity)) AS total_qty
FROM orders


-- 2) Analisis kontribusi setiap kategori produk terhadap total penjualan dan profit.
SELECT category, 
	ROUND(SUM(sales)) AS total_sales,
	ROUND(SUM(profit)) AS total_profit
FROM orders
GROUP BY category


/* 
3) Identifikasi kategori dan subkategori dengan:
- Penjualan tertinggi
- Profit tertinggi
- Profit terendah (termasuk profit negatif jika ada)
*/

-- Penjualan tertinggi
SELECT category, subcategory,
	ROUND(SUM(sales)) AS highest_sales
FROM orders
GROUP BY category, subcategory
ORDER BY Highest_Sales DESC
LIMIT 1

-- Profit tertinggi
SELECT category, subcategory,
	ROUND(SUM(profit)) AS highest_profit
FROM orders
GROUP BY category, subcategory
ORDER BY highest_profit DESC
LIMIT 1

-- Profit terendah
SELECT category, subcategory,
	ROUND(SUM(profit)) AS lowest_profit
FROM orders
GROUP BY category, subcategory
ORDER BY lowest_profit ASC
LIMIT 1


-- 4) Tentukan apakah kategori dengan penjualan tinggi selalu menghasilkan profit tinggi
SELECT category, 
	ROUND(SUM(sales)) AS total_sales,
	ROUND(SUM(profit)) AS total_profit
FROM orders
GROUP BY category
ORDER BY total_profit DESC


--------------------------------------------------------------------------------------------------------------------------
/*
Case 2 – Analisis Diskon terhadap Profit

Diminta:
- Analisis hubungan antara tingkat diskon dan profit.
- Kelompokkan transaksi berdasarkan level diskon (misalnya: tanpa diskon, diskon rendah, sedang, tinggi).
- Hitung:
	> Rata-rata profit per level diskon
	> Total profit per level diskon
- Identifikasi apakah terdapat pola diskon tertentu yang cenderung menyebabkan kerugian.
*/

SELECT
	CASE
		WHEN discount = 0 THEN 'No Discount'
		WHEN discount >0 AND discount <= 0.2 THEN 'Low Discount'
		WHEN discount >0.2 AND discount <= 0.5 THEN 'Medium Discount'
		ELSE 'High Discount'
	END AS discount_level,
	COUNT(*) AS total_transaction,
	ROUND(SUM(sales)) AS total_sales,
	ROUND(AVG(sales)) AS avg_sales,
	ROUND(SUM(profit)) AS total_profit,
	ROUND(AVG(profit)) AS avg_profit
FROM orders	
GROUP BY discount_level
ORDER BY avg_profit DESC


--------------------------------------------------------------------------------------------------------------------------
/*
Case 3 – Analisis Perilaku Pelanggan

Diminta:
- Analisis performa penjualan dan profit berdasarkan:
	> Segment pelanggan (Consumer, Corporate, Home Office)
	
- Identifikasi:
	> Segment dengan total penjualan tertinggi
	> Segment dengan profit tertinggi
*/
SELECT
	segment, 
	ROUND(SUM(sales)) AS total_sales,
	ROUND(SUM(profit)) AS total_profit
FROM orders
GROUP BY segment

/*
- Temukan pelanggan (customer) dengan:
	> Total pembelian terbesar
	> Total profit terbesar

- Bandingkan apakah pelanggan dengan pembelian besar selalu memberikan profit besar
*/
SELECT 
	customer_name,
	ROUND(SUM(sales)) AS total_sales,	
	ROUND(SUM(profit)) AS total_profit
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10
	

--------------------------------------------------------------------------------------------------------------------------
/*
Case 4 – Analisis Wilayah & Lokasi

Diminta:
- Analisis penjualan dan profit berdasarkan:
	> Region
	> State
	> City

- Identifikasi:
	> Region dengan performa terbaik dan terburuk
	> State dan city dengan profit negatif

- Tentukan wilayah yang:
	> Layak untuk ekspansi
	> Perlu evaluasi strategi penjualan
*/
SELECT
	region,
	state,
	city,
	ROUND(SUM(sales)) AS total_sales,
	ROUND(SUM(profit)) AS total_profit
FROM orders
GROUP BY region, state, city
ORDER BY total_profit DESC
LIMIT 10

SELECT
	region,
	state,
	city,
	ROUND(SUM(sales)) AS total_sales,
	ROUND(SUM(profit)) AS total_profit
FROM orders
GROUP BY region, state, city
ORDER BY total_profit ASC
LIMIT 10


--------------------------------------------------------------------------------------------------------------------------
/*
Case 5 – Analisis Waktu & Tren Penjualan

Diminta:
- Analisis penjualan dan profit berdasarkan:
	> Tahun
	> Bulan

- Identifikasi:
	> Periode dengan penjualan tertinggi
	> Periode dengan profit terendah

- Evaluasi apakah terdapat tren peningkatan atau penurunan performa dari waktu ke waktu.
*/
SELECT 
	EXTRACT(YEAR FROM order_date) AS order_date_years,
	EXTRACT(MONTH FROM order_date) AS order_date_month,
	ROUND(SUM(sales)) AS total_sales,
	ROUND(SUM(profit)) AS total_profit
FROM orders
GROUP BY order_date_years, order_date_month
ORDER BY order_date_years, order_date_month


--------------------------------------------------------------------------------------------------------------------------
/*
Case 6 – Analisis Efektivitas Pengiriman

Diminta:
- Hitung rata-rata waktu pengiriman (selisih order_date dan ship_date).

- Analisis performa penjualan dan profit berdasarkan ship_mode.

- Identifikasi metode pengiriman yang:
	> Paling menguntungkan
	> Paling sering digunakan

- Evaluasi apakah metode pengiriman tertentu cenderung berkorelasi dengan profit rendah.
*/

-- Avg Shipping Time
SELECT
	AVG(ship_date - order_date) AS avg_shipping_time
FROM orders

-- Most Profit Ship Mode
SELECT 
	ship_mode,
	ROUND(SUM(sales)) AS total_sales,
	ROUND(SUM(profit)) AS total_profit,
	COUNT(*) AS total_usage
FROM orders
GROUP BY ship_mode
ORDER BY total_profit DESC
