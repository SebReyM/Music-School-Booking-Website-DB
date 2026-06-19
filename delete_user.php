<?php

session_start();

include('db_connect.php');

if ($_SESSION['role'] != 'admin') {
    die("Access denied.");
}

$user_id = $_GET['id'];

mysqli_query($conn,
"DELETE FROM users
WHERE user_id = '$user_id'
AND role = 'customer'");

header("Location: manage_users.php");

?>