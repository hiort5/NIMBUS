<?php
/**
 * Example database configuration for NIMBUS Smart Restaurant.
 * Copy this file to config/db.php and update with your local or server credentials.
 */

$host = "localhost";
$user = "root";
$password = "";
$database = "smart_restaurant";

$conn = mysqli_connect($host, $user, $password, $database);

if (!$conn) {
    die("Connection Failed: " . mysqli_connect_error());
}
?>
