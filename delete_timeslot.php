<?php

session_start();

include('db_connect.php');

if ($_SESSION['role'] != 'teacher') {
    die("Access denied.");
}

$timeslot_id = $_GET['id'];

$query = "

DELETE FROM timeslots

WHERE timeslot_id = '$timeslot_id'
AND is_booked = 0

";

mysqli_query($conn, $query);

header("Location: manage_timeslots.php");

?>