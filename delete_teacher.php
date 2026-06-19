<?php

session_start();

include('db_connect.php');

if ($_SESSION['role'] != 'admin') {
    die("Access denied.");
}

$teacher_id = $_GET['id'];

// Delete bookings connected to teacher timeslots
mysqli_query($conn,
"

DELETE bookings

FROM bookings

JOIN timeslots
ON bookings.timeslot_id = timeslots.timeslot_id

WHERE timeslots.teacher_id = '$teacher_id'

");

// Delete teacher instruments
mysqli_query($conn,
"

DELETE FROM teacher_instruments

WHERE teacher_id = '$teacher_id'

");

// Delete timeslots
mysqli_query($conn,
"

DELETE FROM timeslots

WHERE teacher_id = '$teacher_id'

");

// Delete teacher profile
mysqli_query($conn,
"

DELETE FROM teachers

WHERE teacher_id = '$teacher_id'

");

// Delete user account
mysqli_query($conn,
"

DELETE FROM users

WHERE user_id = '$teacher_id'

");

header("Location: manage_teachers.php");

?>