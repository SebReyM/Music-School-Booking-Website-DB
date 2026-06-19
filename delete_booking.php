<?php

session_start();

include('db_connect.php');

if ($_SESSION['role'] != 'admin') {
    die("Access denied.");
}

$booking_id = $_GET['id'];

$query = "

SELECT timeslot_id
FROM bookings

WHERE booking_id = '$booking_id'

";

$result = mysqli_query($conn, $query);

$booking = mysqli_fetch_assoc($result);

$timeslot_id = $booking['timeslot_id'];

mysqli_query($conn,
"

UPDATE timeslots

SET is_booked = 0

WHERE timeslot_id = '$timeslot_id'

");

mysqli_query($conn,
"

DELETE FROM bookings

WHERE booking_id = '$booking_id'

");

header("Location: manage_bookings.php");

?>