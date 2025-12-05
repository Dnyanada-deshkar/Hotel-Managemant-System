-- List all rooms that are currently occupied

SQL> SELECT RoomID, RoomNumber, RoomType
  2  FROM ROOM
  3  WHERE Availability = FALSE;

    ROOMID ROOMNUMBER ROOMTYPE
---------- ---------- --------------------------------------------------
       103 B201       Suite
       106 C302       Suite
       110 E502       Standard


-- List all rooms that are currently available
SQL> SELECT RoomID, RoomNumber, RoomType, BedCount, PricePerNight
  2  FROM ROOM
  3  WHERE Availability = TRUE;

    ROOMID ROOMNUMBER ROOMTYPE                                             BEDCOUNT PRICEPERNIGHT
---------- ---------- -------------------------------------------------- ---------- -------------
       101 A101       Deluxe                                                      2          3500
       102 A102       Standard                                                    1          2500
       104 B202       Standard                                                    1          2400
       105 C301       Deluxe                                                      2          3600
       107 D401       Standard                                                    1          2300
       108 D402       Deluxe                                                      2          3700
       109 E501       Suite                                                       3          5400

7 rows selected.


-- Find all guests who have checked in today

SQL> SELECT c.full_name, b.BookingID, b.checkInDate
  2  FROM BOOKING b
  3  JOIN CUSTOMER c ON b.CustomerID = c.CustomerID
  4  WHERE b.checkInDate = TRUNC(SYSDATE);

FULL_NAME                                                                                             BOOKINGID
---------------------------------------------------------------------------------------------------- ----------
CHECKINDA
---------
Sneha Mehta                                                                                                   6
05-DEC-25



-- Show upcoming check-ins for the next 7 days

SQL> SELECT c.full_name, b.BookingID, b.checkInDate
  2  FROM BOOKING b
  3  JOIN CUSTOMER c ON b.CustomerID = c.CustomerID
  4  WHERE b.checkInDate BETWEEN TRUNC(SYSDATE) + 1 AND TRUNC(SYSDATE) + 7;

FULL_NAME                                                                                             BOOKINGID
---------------------------------------------------------------------------------------------------- ----------
CHECKINDA
---------
Amit Sharma                                                                                                   1
10-DEC-25

Karan Patel                                                                                                   7
08-DEC-25

Divya Joshi                                                                                                   8
12-DEC-25


-- Show upcoming check-outs for the next 7 days

SQL> SELECT c.full_name, b.BookingID, b.checkOutDate
  2  FROM BOOKING b
  3  JOIN CUSTOMER c ON b.CustomerID = c.CustomerID
  4  WHERE b.checkOutDate BETWEEN TRUNC(SYSDATE) + 1 AND TRUNC(SYSDATE) + 7;

FULL_NAME                                                                                             BOOKINGID
---------------------------------------------------------------------------------------------------- ----------
CHECKOUTD
---------
Amit Sharma                                                                                                   1
12-DEC-25

Sneha Mehta                                                                                                   6
07-DEC-25

Karan Patel                                                                                                   7
10-DEC-25


-- List all reservations that are pending confirmation

SQL> SELECT b.BookingID, c.full_name, b.BookingStatus
  2  FROM BOOKING b
  3  JOIN CUSTOMER c ON b.CustomerID = c.CustomerID
  4  WHERE b.BookingStatus = 'Pending';

 BOOKINGID FULL_NAME
---------- ----------------------------------------------------------------------------------------------------
BOOKINGSTATUS
--------------------
         2 Neha Verma
Pending

         5 Rahul Jain
Pending

         8 Divya Joshi
Pending


-- Retrieve the complete booking history of a particular guest (e.g., guest ID = 3)

SQL> SELECT b.BookingID, b.checkInDate, b.checkOutDate, b.TotalAmount, b.BookingStatus
  2  FROM BOOKING b
  3  WHERE b.CustomerID = 3;

 BOOKINGID CHECKINDA CHECKOUTD TOTALAMOUNT BOOKINGSTATUS
---------- --------- --------- ----------- --------------------
         3 20-DEC-25 22-DEC-25       10000 Confirmed


-- Display all unpaid bills for currently staying guests 

SQL> SELECT b.BookingID, c.full_name, b.TotalAmount
  2  FROM BOOKING b
  3  JOIN CUSTOMER c ON b.CustomerID = c.CustomerID
  4  WHERE b.PaymentStatus = 'Pending'
  5    AND TRUNC(SYSDATE) BETWEEN b.checkInDate AND b.checkOutDate;

no rows selected
 

-- Show total revenue generated in the current month

SQL> SELECT SUM(TotalAmount) AS MonthlyRevenue
  2  FROM BOOKING
  3  WHERE BookingStatus = 'Confirmed'
  4    AND EXTRACT(MONTH FROM BookingDate) = EXTRACT(MONTH FROM SYSDATE)
  5    AND EXTRACT(YEAR FROM BookingDate) = EXTRACT(YEAR FROM SYSDATE);

MONTHLYREVENUE
--------------
         37000


-- Show the most frequently booked room type

SQL> SELECT r.RoomType, COUNT(*) AS BookingCount
  2  FROM BOOKING b
  3  JOIN ROOM r ON b.RoomID = r.RoomID
  4  GROUP BY r.RoomType
  5  ORDER BY BookingCount DESC
  6  FETCH FIRST 1 ROWS ONLY;

ROOMTYPE                                           BOOKINGCOUNT
-------------------------------------------------- ------------
Standard                                                      4


-- Show all cancelled bookings 

SQL> SELECT b.BookingID, c.full_name, b.BookingStatus
  2  FROM BOOKING b
  3  JOIN CUSTOMER c ON b.CustomerID = c.CustomerID
  4  WHERE b.BookingStatus = 'Cancelled';

no rows selected


-- Which hotel has the highest rating?

SQL> SELECT HotelName, Rating
  2  FROM HOTEL
  3  ORDER BY Rating DESC
  4  FETCH FIRST 1 ROWS ONLY;

HOTELNAME                                                                                                RATING
---------------------------------------------------------------------------------------------------- ----------
Royal Stay                                                                                                  4.7



-- Find the average price per night for each room type

SQL> SELECT RoomType, AVG(PricePerNight) AS AvgPrice
  2  FROM ROOM
  3  GROUP BY RoomType;

ROOMTYPE                                             AVGPRICE
-------------------------------------------------- ----------
Deluxe                                                   3600
Standard                                                 2350
Suite                                                    5200



-- List all bookings along with the hotel name and room number

SQL> SELECT b.BookingID, h.HotelName, r.RoomNumber, c.full_name
  2  FROM BOOKING b
  3  JOIN ROOM r ON b.RoomID = r.RoomID
  4  JOIN HOTEL h ON h.HotelID = 1   -- assuming rooms belong to a hotel, adjust if linked
  5  JOIN CUSTOMER c ON b.CustomerID = c.CustomerID;

 BOOKINGID HOTELNAME
---------- ----------------------------------------------------------------------------------------------------
ROOMNUMBER FULL_NAME
---------- ----------------------------------------------------------------------------------------------------
         1 Grand Palace
A101       Amit Sharma

         2 Grand Palace
A102       Neha Verma

         3 Grand Palace
B201       Ravi Kumar

         4 Grand Palace
B202       Priya Singh

         5 Grand Palace
C301       Rahul Jain

         6 Grand Palace
C302       Sneha Mehta

         7 Grand Palace
D401       Karan Patel

         8 Grand Palace
D402       Divya Joshi

         9 Grand Palace
E501       Manish Rao

        10 Grand Palace
E502       Anjali Desai


10 rows selected.



-- Show customers who gave feedback with less than 3 stars

SQL> SELECT c.full_name, f.StarRating, f.Feedback
  2  FROM FEEDBACK f
  3  JOIN CUSTOMER c ON f.CustomerID = c.CustomerID
  4  WHERE f.StarRating < 3;

no rows selected



-- Find the total amount spent by each customer
SQL> SELECT c.full_name, SUM(b.TotalAmount) AS TotalSpent
  2  FROM CUSTOMER c
  3  JOIN BOOKING b ON c.CustomerID = b.CustomerID
  4  GROUP BY c.full_name
  5  ORDER BY TotalSpent DESC;

FULL_NAME                                                                                            TOTALSPENT
---------------------------------------------------------------------------------------------------- ----------
Manish Rao                                                                                                10800
Sneha Mehta                                                                                               10400
Ravi Kumar                                                                                                10000
Divya Joshi                                                                                                7400
Rahul Jain                                                                                                 7200
Amit Sharma                                                                                                7000
Neha Verma                                                                                                 5000
Priya Singh                                                                                                4800
Karan Patel                                                                                                4600
Anjali Desai                                                                                               4400

10 rows selected.



-- Show all payments made by credit card

SQL> SELECT p.PaymentID, c.full_name, p.Amount, p.PaymentDate
  2  FROM PAYMENT p
  3  JOIN BOOKING b ON p.BookingID = b.BookingID
  4  JOIN CUSTOMER c ON b.CustomerID = c.CustomerID
  5  WHERE p.PaymentMethod = 'Credit Card';

 PAYMENTID FULL_NAME
---------- ----------------------------------------------------------------------------------------------------
    AMOUNT PAYMENTDA
---------- ---------
         1 Amit Sharma
      7000 01-DEC-25

         6 Manish Rao
     10800 08-DEC-25

        10 Divya Joshi
      7400 02-DEC-25




-- List all food items grouped by category with their average price 

SQL> SELECT Category, AVG(Price) AS AvgPrice
  2  FROM FOOD
  3  GROUP BY Category;

CATEGORY                                             AVGPRICE
-------------------------------------------------- ----------
Main Course                                               250
Breakfast                                                 135
Beverage                                                   95
Snacks                                                    130
Dessert                                                   140




-- Find customers who booked more than one room at the same time

SQL> SELECT c.full_name, b.BookingDate, COUNT(b.RoomID) AS RoomsBooked
  2  FROM CUSTOMER c
  3  JOIN BOOKING b ON c.CustomerID = b.CustomerID
  4  GROUP BY c.full_name, b.BookingDate
  5  HAVING COUNT(b.RoomID) > 1;

no rows selected



-- Show the discount codes that give more than 20% off

SQL> SELECT Code, DiscountPercent, Validity
  2  FROM DISCOUNT
  3  WHERE DiscountPercent > 20;