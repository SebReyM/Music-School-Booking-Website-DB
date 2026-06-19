<?php

session_start();

include('db_connect.php');

if ($_SESSION['role'] != 'admin') {
    die("Access denied.");
}

$teacher_id = $_GET['teacher_id'];
$instrument_id = $_GET['instrument_id'];

$query = "

DELETE FROM teacher_instruments

WHERE teacher_id = '$teacher_id'
AND instrument_id = '$instrument_id'

";

mysqli_query($conn, $query);

header("Location: manage_teacher_instruments.php");

?>