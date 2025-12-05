
SQL> CREATE TABLE HOTEL (
  2      HotelID INT PRIMARY KEY,
  3      HotelName VARCHAR(100),
  4      Address VARCHAR(255),
  5      ContactNumber VARCHAR(15),
  6      Rating DECIMAL(2,1)
  7  );

Table created.

SQL> CREATE TABLE ROOM (
  2      RoomID INT PRIMARY KEY,
  3      RoomNumber VARCHAR(10),
  4      RoomType VARCHAR(50),
  5      BedCount INT,
  6      PricePerNight DECIMAL(10,2),
  7      Availability BOOLEAN
  8  );

Table created.

SQL> CREATE TABLE CUSTOMER (
  2      CustomerID INT PRIMARY KEY,
  3      full_name VARCHAR(100),
  4      contact_no VARCHAR(15),
  5      address VARCHAR(255),
  6      ID_proof_type VARCHAR(50),
  7      ID_proof_no VARCHAR(50) UNIQUE
  8  );

Table created.

SQL> CREATE TABLE BOOKING (
  2      BookingID INT PRIMARY KEY,
  3      CustomerID INT,
  4      RoomID INT,
  5      checkInDate DATE,
  6      checkOutDate DATE,
  7      BookingDate DATE,
  8      TotalAmount DECIMAL(10,2),
  9      PaymentStatus VARCHAR(20),
 10      BookingStatus VARCHAR(20),
 11      FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID),
 12      FOREIGN KEY (RoomID) REFERENCES ROOM(RoomID)
 13  );

Table created.

SQL> CREATE TABLE PAYMENT (
  2      PaymentID INT PRIMARY KEY,
  3      BookingID INT,
  4      PaymentDate DATE,
  5      PaymentMethod VARCHAR(50),
  6      Amount DECIMAL(10,2),
  7      TransactionID VARCHAR(50) UNIQUE,
  8      FOREIGN KEY (BookingID) REFERENCES BOOKING(BookingID)
  9  );

Table created.

SQL> CREATE TABLE DISCOUNT (
  2      DiscountID INT PRIMARY KEY,
  3      Code VARCHAR(20),
  4      DiscountPercent DECIMAL(5,2),
  5      Validity DATE
  6  );

Table created.

SQL> CREATE TABLE FEEDBACK (
  2      FeedbackID INT PRIMARY KEY,
  3      CustomerID INT,
  4      StarRating INT,
  5      DateOfFB DATE,
  6      Feedback VARCHAR2(500),
  7      FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID)
  8 );


Table created.

SQL> CREATE TABLE FOOD (
  2      FoodID INT PRIMARY KEY,
  3      FoodName VARCHAR(100),
  4      Quantity VARCHAR(20),
  5      Price DECIMAL(10,2),
  6      Category VARCHAR(50),
  7      Availability BOOLEAN
  8  );

Table created.

SQL> CREATE TABLE SERVICE (
  2      ServiceID INT PRIMARY KEY,
  3      ServiceType VARCHAR(100),
  4      ServiceCharge DECIMAL(10,2)
  5  );

Table created.

SQL>