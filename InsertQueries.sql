SQL> INSERT INTO HOTEL VALUES
  2  (1, 'Grand Palace', 'MG Road, Delhi', '9876543210', 4.5),
  3  (2, 'Ocean View', 'Marine Drive, Mumbai', '9123456780', 4.2),
  4  (3, 'Hilltop Inn', 'Shimla Hills', '9988776655', 4.0),
  5  (4, 'City Comfort', 'Bandra, Mumbai', '9001122334', 3.8),
  6  (5, 'Royal Stay', 'Connaught Place, Delhi', '9112233445', 4.7),
  7  (6, 'Green Valley', 'Ooty Main Road', '9090909090', 4.3),
  8  (7, 'Sunset Lodge', 'Goa Beach Road', '9876543211', 4.1),
  9  (8, 'Metro Inn', 'Andheri East, Mumbai', '9123456789', 3.9),
 10  (9, 'Lakeview Resort', 'Nainital Lake', '9988776656', 4.6),
 11  (10, 'Heritage Hotel', 'Jaipur Fort Road', '9001122335', 4.4);

10 rows created.

SQL> INSERT INTO ROOM VALUES
  2  (101, 'A101', 'Deluxe', 2, 3500.00, TRUE),
  3  (102, 'A102', 'Standard', 1, 2500.00, TRUE),
  4  (103, 'B201', 'Suite', 3, 5000.00, FALSE),
  5  (104, 'B202', 'Standard', 1, 2400.00, TRUE),
  6  (105, 'C301', 'Deluxe', 2, 3600.00, TRUE),
  7  (106, 'C302', 'Suite', 3, 5200.00, FALSE),
  8  (107, 'D401', 'Standard', 1, 2300.00, TRUE),
  9  (108, 'D402', 'Deluxe', 2, 3700.00, TRUE),
 10  (109, 'E501', 'Suite', 3, 5400.00, TRUE),
 11  (110, 'E502', 'Standard', 1, 2200.00, FALSE);

10 rows created.

SQL> INSERT INTO CUSTOMER VALUES
  2  (1, 'Amit Sharma', '9876543210', 'Delhi', 'Aadhar', '1234-5678-9012'),
  3  (2, 'Neha Verma', '9123456780', 'Mumbai', 'PAN', 'ABCDE1234F'),
  4  (3, 'Ravi Kumar', '9988776655', 'Chennai', 'Passport', 'M1234567'),
  5  (4, 'Priya Singh', '9001122334', 'Kolkata', 'Aadhar', '2345-6789-0123'),
  6  (5, 'Rahul Jain', '9112233445', 'Jaipur', 'PAN', 'XYZAB1234C'),
  7  (6, 'Sneha Mehta', '9090909090', 'Pune', 'Passport', 'N7654321'),
  8  (7, 'Karan Patel', '9876543211', 'Ahmedabad', 'Aadhar', '3456-7890-1234'),
  9  (8, 'Divya Joshi', '9123456789', 'Hyderabad', 'PAN', 'LMNOP1234D'),
 10  (9, 'Manish Rao', '9988776656', 'Bangalore', 'Passport', 'O9876543'),
 11  (10, 'Anjali Desai', '9001122335', 'Surat', 'Aadhar', '4567-8901-2345');

10 rows created.


SQL> INSERT INTO FOOD VALUES
  2  (1, 'Paneer Butter Masala', '1 plate', 250.00, 'Main Course', TRUE),
  3  (2, 'Veg Biryani', '1 plate', 200.00, 'Main Course', TRUE),
  4  (3, 'Chicken Curry', '1 plate', 300.00, 'Main Course', FALSE),
  5  (4, 'Masala Dosa', '1 plate', 150.00, 'Breakfast', TRUE),
  6  (5, 'Idli Sambar', '1 plate', 120.00, 'Breakfast', TRUE),
  7  (6, 'Cold Coffee', '1 glass', 100.00, 'Beverage', TRUE),
  8  (7, 'Orange Juice', '1 glass', 90.00, 'Beverage', TRUE),
  9  (8, 'French Fries', '1 bowl', 130.00, 'Snacks', TRUE),
 10  (9, 'Chocolate Cake', '1 slice', 180.00, 'Dessert', FALSE),
 11  (10, 'Gulab Jamun', '2 pieces', 100.00, 'Dessert', TRUE);

10 rows created.

SQL> INSERT INTO SERVICE VALUES
  2  (1, 'Room Cleaning', 200.00),
  3  (2, 'Laundry', 150.00),
  4  (3, 'Airport Pickup', 500.00),
  5  (4, 'Spa', 1000.00),
  6  (5, 'Gym Access', 300.00),
  7  (6, 'WiFi', 100.00),
  8  (7, 'Breakfast Buffet', 250.00),
  9  (8, 'Swimming Pool', 400.00),
 10  (9, 'Valet Parking', 200.00),
 11  (10, 'Mini Bar', 350.00);

10 rows created.


SQL> INSERT ALL
  2    INTO DISCOUNT VALUES (1, 'NEWYEAR25', 25.00, DATE '2025-12-31')
  3    INTO DISCOUNT VALUES (2, 'WINTER10', 10.00, DATE '2025-12-15')
  4    INTO DISCOUNT VALUES (3, 'FESTIVE20', 20.00, DATE '2025-12-25')
  5    INTO DISCOUNT VALUES (4, 'WELCOME5', 5.00, DATE '2025-12-31')
  6    INTO DISCOUNT VALUES (5, 'HOLIDAY15', 15.00, DATE '2025-12-20')
  7    INTO DISCOUNT VALUES (6, 'FLASH30', 30.00, DATE '2025-12-10')
  8    INTO DISCOUNT VALUES (7, 'TRAVEL50', 50.00, DATE '2025-12-05')
  9    INTO DISCOUNT VALUES (8, 'STAYSAFE10', 10.00, DATE '2025-12-31')
 10    INTO DISCOUNT VALUES (9, 'ROOMDEAL40', 40.00, DATE '2025-12-18')
 11    INTO DISCOUNT VALUES (10, 'FOODIE25', 25.00, DATE '2025-12-22')
 12  SELECT 1 FROM DUAL;

10 rows created.


SQL> INSERT ALL
  2    INTO BOOKING VALUES (1, 1, 101, DATE '2025-12-10', DATE '2025-12-12', DATE '2025-12-01', 7000.00, 'Paid', 'Confirmed')
  3    INTO BOOKING VALUES (2, 2, 102, DATE '2025-12-15', DATE '2025-12-17', DATE '2025-12-05', 5000.00, 'Pending', 'Pending')
  4    INTO BOOKING VALUES (3, 3, 103, DATE '2025-12-20', DATE '2025-12-22', DATE '2025-12-10', 10000.00, 'Paid', 'Confirmed')
  5    INTO BOOKING VALUES (4, 4, 104, DATE '2025-12-25', DATE '2025-12-27', DATE '2025-12-15', 4800.00, 'Paid', 'Confirmed')
  6    INTO BOOKING VALUES (5, 5, 105, DATE '2025-12-28', DATE '2025-12-30', DATE '2025-12-18', 7200.00, 'Pending', 'Pending')
  7    INTO BOOKING VALUES (6, 6, 106, DATE '2025-12-05', DATE '2025-12-07', DATE '2025-11-25', 10400.00, 'Paid', 'Confirmed')
  8    INTO BOOKING VALUES (7, 7, 107, DATE '2025-12-08', DATE '2025-12-10', DATE '2025-11-28', 4600.00, 'Paid', 'Confirmed')
  9    INTO BOOKING VALUES (8, 8, 108, DATE '2025-12-12', DATE '2025-12-14', DATE '2025-12-02', 7400.00, 'Pending', 'Pending')
 10    INTO BOOKING VALUES (9, 9, 109, DATE '2025-12-18', DATE '2025-12-20', DATE '2025-12-08', 10800.00, 'Paid', 'Confirmed')
 11    INTO BOOKING VALUES (10, 10, 110, DATE '2025-12-22', DATE '2025-12-24', DATE '2025-12-12', 4400.00, 'Paid', 'Confirmed')
 12  SELECT 1 FROM DUAL;

10 rows created.

SQL> INSERT ALL
  2    INTO PAYMENT VALUES (1, 1, DATE '2025-12-01', 'Credit Card', 7000.00, 'TXN1001')
  3    INTO PAYMENT VALUES (2, 3, DATE '2025-12-10', 'UPI', 10000.00, 'TXN1002')
  4    INTO PAYMENT VALUES (3, 4, DATE '2025-12-15', 'Cash', 4800.00, 'TXN1003')
  5    INTO PAYMENT VALUES (4, 6, DATE '2025-11-25', 'Debit Card', 10400.00, 'TXN1004')
  6    INTO PAYMENT VALUES (5, 7, DATE '2025-11-28', 'UPI', 4600.00, 'TXN1005')
  7    INTO PAYMENT VALUES (6, 9, DATE '2025-12-08', 'Credit Card', 10800.00, 'TXN1006')
  8    INTO PAYMENT VALUES (7, 10, DATE '2025-12-12', 'Cash', 4400.00, 'TXN1007')
  9    INTO PAYMENT VALUES (8, 2, DATE '2025-12-05', 'UPI', 5000.00, 'TXN1008')
 10    INTO PAYMENT VALUES (9, 5, DATE '2025-12-18', 'Debit Card', 7200.00, 'TXN1009')
 11    INTO PAYMENT VALUES (10, 8, DATE '2025-12-02', 'Credit Card', 7400.00, 'TXN1010')
 12  SELECT 1 FROM DUAL;

10 rows created.

SQL> INSERT ALL
  2    INTO FEEDBACK VALUES (1, 1, 5, DATE '2025-12-12', 'Excellent stay and service!')
  3    INTO FEEDBACK VALUES (2, 2, 4, DATE '2025-12-17', 'Good experience overall.')
  4    INTO FEEDBACK VALUES (3, 3, 5, DATE '2025-12-22', 'Loved the suite and food.')
  5    INTO FEEDBACK VALUES (4, 4, 3, DATE '2025-12-27', 'Room was clean but noisy.')
  6    INTO FEEDBACK VALUES (5, 5, 4, DATE '2025-12-30', 'Nice ambiance and staff.')
  7    INTO FEEDBACK VALUES (6, 6, 5, DATE '2025-12-07', 'Perfect for a weekend getaway.')
  8    INTO FEEDBACK VALUES (7, 7, 4, DATE '2025-12-10', 'Comfortable and affordable.')
  9    INTO FEEDBACK VALUES (8, 8, 3, DATE '2025-12-14', 'Service could be faster.')
 10    INTO FEEDBACK VALUES (9, 9, 5, DATE '2025-12-20', 'Amazing view and location.')
 11    INTO FEEDBACK VALUES (10, 10, 4, DATE '2025-12-24', 'Very good hospitality.')
 12  SELECT 1 FROM DUAL;

10 rows created.
