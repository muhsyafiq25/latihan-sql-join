USE classicmodels;

-- Contoh 1
SELECT c.customerName, e.firstName, e.lastName
FROM customers c
INNER JOIN employees e
ON c.salesRepEmployeeNumber = e.employeeNumber;

-- Contoh 2
SELECT c.customerName, c.city
FROM customers c
JOIN employees e
ON c.salesRepEmployeeNumber = e.employeeNumber
WHERE e.firstName = 'Gerard'
AND e.lastName = 'Hernandez';

-- Contoh 3
SELECT c.customerName, o.orderNumber, o.orderDate, o.status
FROM customers c
JOIN orders o
ON c.customerNumber = o.customerNumber
ORDER BY o.orderDate;

-- Contoh 4
SELECT o.orderNumber, p.productName, od.quantityOrdered, od.priceEach,
od.quantityOrdered * od.priceEach AS subtotal
FROM orders o
JOIN orderdetails od ON o.orderNumber = od.orderNumber
JOIN products p ON od.productCode = p.productCode
WHERE o.orderNumber = 10100;

-- Contoh 5
SELECT c.customerName, SUM(p.amount) AS total_bayar
FROM customers c
JOIN payments p ON c.customerNumber = p.customerNumber
GROUP BY c.customerNumber, c.customerName
ORDER BY total_bayar DESC;

-- Contoh 6
SELECT e.employeeNumber,
CONCAT(e.firstName, ' ', e.lastName) AS pegawai,
COUNT(c.customerNumber) AS jumlah_customer
FROM employees e
JOIN customers c ON e.employeeNumber = c.salesRepEmployeeNumber
GROUP BY e.employeeNumber, e.firstName, e.lastName
ORDER BY jumlah_customer DESC;

-- Contoh 7
SELECT e.employeeNumber,
CONCAT(e.firstName, ' ', e.lastName) AS pegawai,
COUNT(c.customerNumber) AS jumlah_customer
FROM employees e
JOIN customers c ON e.employeeNumber = c.salesRepEmployeeNumber
GROUP BY e.employeeNumber, e.firstName, e.lastName
HAVING COUNT(c.customerNumber) > 5
ORDER BY jumlah_customer DESC;

-- Contoh 8
SELECT c.customerNumber, c.customerName
FROM customers c
LEFT JOIN orders o
ON c.customerNumber = o.customerNumber
WHERE o.orderNumber IS NULL;

-- Contoh 9
SELECT e.employeeNumber, e.lastName, c.customerName
FROM customers c
RIGHT JOIN employees e
ON c.salesRepEmployeeNumber = e.employeeNumber;

-- Contoh 10
SELECT o.city, pl.productLine
FROM offices o
CROSS JOIN productlines pl;

-- Contoh 11
SELECT CONCAT(e.firstName, ' ', e.lastName) AS pegawai,
CONCAT(m.firstName, ' ', m.lastName) AS atasan
FROM employees e
LEFT JOIN employees m
ON e.reportsTo = m.employeeNumber
ORDER BY atasan;

-- Contoh 12
SELECT orderNumber, productCode, quantityOrdered
FROM orders
JOIN orderdetails USING (orderNumber);

-- Soal latihan 1
SELECT CONCAT(e.firstName, ' ', e.lastName) AS nama_pegawai,
e.jobTitle AS jabatan,
o.city AS kota_kantor
FROM employees e
INNER JOIN offices o ON e.officeCode = o.officeCode;

-- Soal latihan 2
SELECT c.customerName, o.orderNumber, o.orderDate
FROM customers c
INNER JOIN orders o ON c.customerNumber = o.customerNumber
WHERE o.status = 'Cancelled';

-- Soal latihan 3
SELECT c.customerName, o.orderNumber, p.productName, od.quantityOrdered
FROM customers c
INNER JOIN orders o ON c.customerNumber = o.customerNumber
INNER JOIN orderdetails od ON o.orderNumber = od.orderNumber
INNER JOIN products p ON od.productCode = p.productCode
WHERE o.orderNumber = 10103;

-- Soal latihan 4
SELECT c.customerName, SUM(p.amount) AS total_pembayaran
FROM customers c
INNER JOIN payments p ON c.customerNumber = p.customerNumber
GROUP BY c.customerNumber, c.customerName
HAVING SUM(p.amount) > 100000
ORDER BY total_pembayaran DESC;

-- Soal latihan 5
SELECT p.productCode, p.productName
FROM products p
LEFT JOIN orderdetails od ON p.productCode = od.productCode
WHERE od.productCode IS NULL;

