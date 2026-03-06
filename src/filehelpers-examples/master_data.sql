-- SQLite master data for automotive parts retailer
-- Used during application startup by ExecuteSqlRaw

CREATE TABLE IF NOT EXISTS Parts (
    partId INTEGER PRIMARY KEY,
    vendorName TEXT NOT NULL,
    partName TEXT NOT NULL,
    cost REAL NOT NULL,
    availableQty INTEGER NOT NULL,
    listPrice REAL NOT NULL
);

-- insert sample rows
BEGIN TRANSACTION;

INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (1,'VendorA','Brake Pad',12.50,100,19.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (2,'VendorB','Oil Filter',8.75,200,14.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (3,'VendorC','Air Filter',9.20,150,15.49);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (4,'VendorA','Spark Plug',3.80,500,6.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (5,'VendorB','Timing Belt',25.00,80,39.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (6,'VendorC','Brake Rotor',45.00,60,69.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (7,'VendorA','Fuel Pump',55.00,40,79.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (8,'VendorB','Water Pump',30.00,70,44.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (9,'VendorC','Radiator',80.00,30,119.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (10,'VendorA','Headlight Assembly',60.00,25,89.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (11,'VendorB','Tail Light',20.00,40,29.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (12,'VendorC','Alternator',110.00,15,159.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (13,'VendorA','Starter Motor',95.00,10,139.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (14,'VendorB','Brake Caliper',35.00,75,54.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (15,'VendorC','Clutch Kit',75.00,20,109.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (16,'VendorA','Transmission Mount',22.00,90,33.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (17,'VendorB','Engine Mount',18.00,120,27.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (18,'VendorC','Control Arm',40.00,50,59.99);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (19,'VendorA','Shock Absorber',25.00,65,37.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (20,'VendorB','Strut Assembly',55.00,30,82.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (21,'VendorC','Drive Shaft',85.00,22,127.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (22,'VendorA','CV Joint',15.00,140,22.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (23,'VendorB','Wheel Bearing',12.00,160,18.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (24,'VendorC','Fuel Injector',60.00,55,90.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (25,'VendorA','Oxygen Sensor',45.00,70,67.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (26,'VendorB','Mass Air Flow Sensor',50.00,40,75.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (27,'VendorC','Ignition Coil',18.00,130,27.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (28,'VendorA','Camshaft Position Sensor',20.00,110,30.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (29,'VendorB','Crankshaft Position Sensor',22.00,105,33.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (30,'VendorC','Throttle Body',75.00,25,112.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (31,'VendorA','EGR Valve',28.00,60,42.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (32,'VendorB','PCV Valve',10.00,180,15.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (33,'VendorC','Brake Hose',12.00,150,18.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (34,'VendorA','Radiator Hose',8.00,140,12.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (35,'VendorB','Thermostat',9.50,160,14.25);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (36,'VendorC','Pressure Sensor',33.00,90,49.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (37,'VendorA','Fog Light',25.00,50,37.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (38,'VendorB','Hood Latch',15.00,70,22.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (39,'VendorC','Door Handle',5.00,200,7.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (40,'VendorA','Mirror Assembly',35.00,45,52.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (41,'VendorB','Windshield Wiper',7.00,250,10.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (42,'VendorC','Airbag Sensor',85.00,20,127.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (43,'VendorA','Seat Belt',12.00,180,18.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (44,'VendorB','Floor Mat',20.00,120,30.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (45,'VendorC','Sun Visor',10.00,140,15.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (46,'VendorA','Glove Box Latch',4.50,160,6.75);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (47,'VendorB','Door Seal',6.00,150,9.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (48,'VendorC','Trunk Latch',7.50,130,11.25);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (49,'VendorA','Wheel Nut',1.25,500,1.88);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (50,'VendorB','Wheel Bolt',1.10,480,1.65);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (51,'VendorC','Tie Rod End',15.00,90,22.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (52,'VendorA','Ball Joint',12.00,100,18.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (53,'VendorB','Control Module',120.00,15,180.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (54,'VendorC','GPS Antenna',50.00,60,75.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (55,'VendorA','Head Gasket',40.00,25,60.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (56,'VendorB','Valve Cover',30.00,35,45.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (57,'VendorC','Oil Pan',28.00,40,42.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (58,'VendorA','Intake Manifold',75.00,20,112.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (59,'VendorB','Exhaust Manifold',65.00,18,97.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (60,'VendorC','Catalytic Converter',150.00,10,225.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (61,'VendorA','Muffler',45.00,22,67.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (62,'VendorB','Fuel Tank',120.00,12,180.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (63,'VendorC','Fuel Cap',8.00,170,12.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (64,'VendorA','Gas Door',15.00,80,22.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (65,'VendorB','Hose Clamp',0.50,1000,0.75);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (66,'VendorC','Gasket Set',20.00,60,30.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (67,'VendorA','Thermostat Housing',12.00,90,18.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (68,'VendorB','Oil Cooler',40.00,30,60.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (69,'VendorC','Heater Core',55.00,25,82.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (70,'VendorA','Blower Motor',35.00,40,52.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (71,'VendorB','AC Compressor',120.00,15,180.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (72,'VendorC','Expansion Valve',22.00,80,33.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (73,'VendorA','Drive Belt',18.00,110,27.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (74,'VendorB','Fan Belt',17.00,115,25.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (75,'VendorC','Pulley',12.00,130,18.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (76,'VendorA','Wheel Spacer',25.00,50,37.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (77,'VendorB','Hub Cap',5.00,300,7.50);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (78,'VendorC','Floor Pan',200.00,5,300.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (79,'VendorA','Crossmember',150.00,10,225.00);
INSERT INTO Parts(partId,vendorName,partName,cost,availableQty,listPrice) VALUES (80,'VendorB','Radiator Support',90.00,12,135.00);

COMMIT;
