-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: smart_restaurant
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Admin','Kitchen') DEFAULT 'Admin',
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'admin','admin123','Admin');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (2,'Beverages'),(3,'Desserts'),(1,'Fast Food');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dining_session`
--

DROP TABLE IF EXISTS `dining_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dining_session` (
  `session_id` int(11) NOT NULL AUTO_INCREMENT,
  `table_no` int(11) NOT NULL,
  `start_time` datetime DEFAULT current_timestamp(),
  `end_time` datetime DEFAULT NULL,
  `session_status` enum('Dining','Waiting Payment','Completed') DEFAULT 'Dining',
  `payment_status` enum('Pending','Paid') DEFAULT 'Pending',
  `total_amount` decimal(10,2) DEFAULT 0.00,
  PRIMARY KEY (`session_id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dining_session`
--

LOCK TABLES `dining_session` WRITE;
/*!40000 ALTER TABLE `dining_session` DISABLE KEYS */;
INSERT INTO `dining_session` VALUES (37,1,'2026-09-15 21:23:43','2026-09-15 21:43:42','Completed','Paid',120.00),(38,20,'2026-09-16 20:36:13','2026-09-16 20:41:47','Completed','Paid',1930.00),(39,1,'2026-09-17 10:14:19',NULL,'Completed','Paid',0.00),(40,1,'2026-09-17 10:16:20',NULL,'Completed','Paid',100.00),(41,1,'2026-09-17 10:57:40',NULL,'Completed','Paid',0.00),(42,1,'2026-09-17 11:00:55',NULL,'Completed','Paid',0.00),(43,1,'2026-09-17 11:01:50',NULL,'Completed','Paid',0.00),(44,1,'2026-09-17 11:19:23',NULL,'Completed','Paid',0.00),(45,1,'2026-09-17 11:22:01','2026-09-17 11:30:35','Completed','Paid',40.00),(46,1,'2026-09-17 11:30:41',NULL,'Completed','Paid',120.00),(47,1,'2026-09-17 11:32:32',NULL,'Completed','Paid',0.00),(48,1,'2026-09-17 11:47:44',NULL,'Completed','Paid',0.00),(49,1,'2026-09-17 12:05:20',NULL,'Completed','Paid',0.00),(50,1,'2026-09-17 12:11:24',NULL,'Completed','Paid',0.00),(51,1,'2026-09-17 12:12:37',NULL,'Completed','Paid',0.00),(52,1,'2026-09-17 12:13:52',NULL,'Completed','Paid',0.00),(53,1,'2026-09-17 12:15:55',NULL,'Completed','Paid',0.00),(54,1,'2026-09-17 12:17:43',NULL,'Completed','Paid',0.00),(55,1,'2026-09-17 12:22:10',NULL,'Completed','Paid',0.00),(56,1,'2026-09-17 20:31:19','2026-10-09 17:53:59','Completed','Pending',0.00),(57,2,'2026-09-25 11:17:10','2026-10-09 17:53:57','Completed','Pending',0.00),(58,3,'2026-10-02 23:08:30','2026-10-09 17:53:55','Completed','Pending',0.00),(59,4,'2026-10-06 10:42:41','2026-10-09 17:53:53','Completed','Pending',290.00),(60,5,'2026-10-08 14:00:23','2026-10-09 17:53:51','Completed','Pending',0.00),(61,1,'2026-10-09 17:57:27','2026-10-09 18:16:42','Completed','Paid',1460.00),(62,2,'2026-10-09 18:05:12','2026-10-09 18:21:20','Completed','Pending',620.00),(63,3,'2026-10-09 18:15:26','2026-10-09 18:17:03','Completed','Paid',140.00);
/*!40000 ALTER TABLE `dining_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `food_id` int(11) NOT NULL AUTO_INCREMENT,
  `food_name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `availability` enum('Available','Out of Stock') DEFAULT 'Available',
  `category_id` int(11) DEFAULT NULL,
  `subcategory_id` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`food_id`),
  KEY `fk_menu_category` (`category_id`),
  KEY `fk_menu_subcategory` (`subcategory_id`),
  CONSTRAINT `fk_menu_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  CONSTRAINT `fk_menu_subcategory` FOREIGN KEY (`subcategory_id`) REFERENCES `subcategories` (`subcategory_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'Chicken Burger','Fast Food',120.00,'chickenburger.jfif','Available',1,1,'Crispy seasoned chicken fillet layered with melted cheese, fresh iceberg lettuce & smoky house mayo in a toasted bun.'),(2,'Beef Burger','Fast Food',100.00,'beefburger.jpg','Available',1,1,'Juicy flame-grilled prime beef patty with melted cheddar, caramelized onions & rich barbecue glaze.'),(3,'Prawns Burger','Fast Food',100.00,'prawnburger.jpg','Available',1,1,'Golden crumbed king prawns with tangy citrus tartar sauce and crisp slaw in a soft brioche.'),(4,'Chicken Wrap','Fast Food',120.00,'chickenwrap.jpg','Available',1,4,'Warm toasted flatbread rolled with tender spiced chicken, crunchy peppers & velvety garlic dip.'),(5,'Tuna Salad Wrap','Fast Food',120.00,'tunawrap.jpg','Available',1,4,'Flaked tuna seasoned with cracked black pepper, crunchy cucumbers & fresh garden herb mayo.'),(6,'Peproni Pizza','Fast Food',220.00,'peppronipizza.jpg','Available',1,11,'Stone-baked artisan crust smothered in rich tomato sauce, melted mozzarella & crisp spicy pepperoni.'),(7,'Chicken Pizza','Fast Food',220.00,'chickenpizza.jpg','Available',1,11,'Fire-baked crust loaded with marinated herb chicken, roasted bell peppers & bubbly golden cheese.'),(8,'Bucket Chicken','Fast Food',500.00,'bucketchicken.jpg','Available',1,2,'Crispy golden fried chicken marinated in 11 aromatic spices, fried to crunch perfection.'),(9,'French Fries','Fast Food',80.00,'frenchfries.jfif','Available',1,3,'Golden crispy shoestring potatoes tossed in flaky sea salt, served piping hot with house dip.'),(10,'Chicken nugget','Fast Food',150.00,'chickennugget.jpg','Available',1,2,'Bite-sized tender chicken nuggets fried to crunchy golden perfection with dipping sauce.'),(11,'Coke','Beverage',40.00,'coke.jpg','Available',2,5,'Classic effervescent Coca-Cola served ice-cold with bubbly fizz and a refreshing lemon twist.'),(12,'Sprite','Beverage',40.00,'sprite.jpg','Available',2,5,'Sparkling lemon-lime soda served chilled over ice for an instant burst of crisp freshness.'),(13,'Pepsi','Beverage',40.00,'pepsi.jpg','Available',2,5,'Chilled bubbly cola bursting with bold caramel sweetness and refreshing effervescence.'),(14,'Choco Ice Cream','Dessert',60.00,'chocoice.jpg','Available',3,8,'Velvety dark chocolate gelato drizzled with molten chocolate fudge and crunchy sprinkles.'),(15,'Strwb Ice Cream','Dessert',60.00,'strwice.jpg','Available',3,8,'Creamy real strawberry ice cream swirled with sweet sun-ripened strawberry compote.'),(16,'Pista Ice Cream','Dessert',60.00,'pistaice.jpg','Available',3,8,'Aromatic royal pistachio gelato churned with slow-roasted pistachio nuts & hint of cardamom.'),(17,'Vanilla Ice Cream','Dessert',60.00,'vanillice.jpg','Available',3,8,'Silky Madagascar vanilla bean ice cream with a delightfully rich and buttery smooth finish.'),(18,'Brownie','Desserts',50.00,'brownie.jpg','Available',3,10,'Warm, decadent Belgian dark chocolate brownie with a gooey molten fudge core.'),(19,'Blondie','Desserts',50.00,'blondie.jpg','Available',3,10,'Soft, chewy golden butterscotch vanilla bar with caramelized edges and melted white chocolate.'),(20,'Cheesecake','Desserts',50.00,'cheesecake.jpg.jpg','Available',3,9,'Classic velvety New York-style baked cheesecake on a buttery honey-graham cracker crust.'),(21,'long fries','Fast Food',100.00,'longfries.jpg','Available',1,3,'Signature extra-long potato fries dusted with smoked paprika and aromatic rosemary salt.'),(23,'Chicken Sandwich','Fast Food',100.00,'1789628639_6aab90df2e3cf.png','Available',1,2,'Fresh bread, Cottage cheese, all color vegies, and well cooked cooked chicken match made in heaven!');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `order_items` (
  `item_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `food_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`item_id`),
  KEY `order_id` (`order_id`),
  KEY `food_id` (`food_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`food_id`) REFERENCES `menu` (`food_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (85,53,10,1,150.00),(86,53,21,1,100.00),(87,53,13,1,40.00),(88,54,2,1,100.00),(89,54,1,1,120.00),(90,54,7,1,220.00),(91,54,5,1,120.00),(92,54,8,1,500.00),(93,54,9,1,80.00),(94,54,11,1,40.00),(95,54,14,1,60.00),(96,54,19,1,50.00),(97,54,20,1,50.00),(98,55,6,1,220.00),(99,55,10,1,150.00),(100,55,21,1,100.00),(101,55,12,1,40.00),(102,55,15,1,60.00),(103,55,18,1,50.00),(104,56,13,2,80.00),(105,56,12,1,40.00),(106,57,2,1,100.00),(107,57,11,1,40.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `session_id` int(11) DEFAULT NULL,
  `order_time` datetime DEFAULT current_timestamp(),
  `status` enum('Pending','Preparing','Ready','Served') DEFAULT 'Pending',
  PRIMARY KEY (`order_id`),
  KEY `fk_orders_session` (`session_id`),
  CONSTRAINT `fk_orders_session` FOREIGN KEY (`session_id`) REFERENCES `dining_session` (`session_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (48,37,'2026-09-15 21:23:55','Served'),(49,38,'2026-09-16 20:38:50','Served'),(50,40,'2026-09-17 10:26:49','Served'),(51,45,'2026-09-17 11:26:56','Served'),(52,46,'2026-09-17 11:31:00','Served'),(53,59,'2026-10-06 10:43:57','Served'),(54,61,'2026-10-09 18:00:34','Pending'),(55,62,'2026-10-09 18:05:37','Pending'),(56,61,'2026-10-09 18:07:25','Pending'),(57,63,'2026-10-09 18:15:42','Pending');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `session_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` enum('UPI','Counter') NOT NULL,
  `transaction_id` varchar(100) DEFAULT NULL,
  `payment_time` datetime DEFAULT current_timestamp(),
  `payment_status` enum('Pending','Paid') DEFAULT 'Paid',
  PRIMARY KEY (`payment_id`),
  KEY `fk_payment_session` (`session_id`),
  CONSTRAINT `fk_payment_session` FOREIGN KEY (`session_id`) REFERENCES `dining_session` (`session_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (22,37,120.00,'Counter','BILL20260915181320737','2026-09-15 21:43:20','Paid'),(23,38,1930.00,'UPI','UPI20260916171130840','2026-09-16 20:41:30','Paid'),(24,38,1930.00,'Counter','CTR20260916171147762','2026-09-16 20:41:47','Paid'),(25,40,100.00,'Counter','BILL20260917065709781','2026-09-17 10:27:09','Pending'),(26,45,40.00,'UPI','UPI20260917080035607','2026-09-17 11:30:35','Paid'),(27,61,1460.00,'Counter','BILL20261009144404213','2026-10-09 18:14:04','Pending'),(28,62,620.00,'Counter','BILL20261009144425511','2026-10-09 18:14:25','Pending'),(29,63,140.00,'Counter','BILL20261009144547243','2026-10-09 18:15:47','Pending'),(30,61,1460.00,'UPI','UPI20261009144642692','2026-10-09 18:16:42','Paid'),(31,63,140.00,'UPI','UPI20261009144703118','2026-10-09 18:17:03','Paid');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subcategories`
--

DROP TABLE IF EXISTS `subcategories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subcategories` (
  `subcategory_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) NOT NULL,
  `subcategory_name` varchar(50) NOT NULL,
  PRIMARY KEY (`subcategory_id`),
  KEY `fk_sub_category` (`category_id`),
  CONSTRAINT `fk_sub_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subcategories`
--

LOCK TABLES `subcategories` WRITE;
/*!40000 ALTER TABLE `subcategories` DISABLE KEYS */;
INSERT INTO `subcategories` VALUES (1,1,'Burger'),(2,1,'Chicken'),(3,1,'Fries'),(4,1,'Wraps'),(5,2,'Soft Drinks'),(6,2,'Juices'),(7,2,'Coffee'),(8,3,'Ice Cream'),(9,3,'Cake'),(10,3,'Brownies'),(11,1,'Pizza');
/*!40000 ALTER TABLE `subcategories` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-24 20:56:17
