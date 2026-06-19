<?php

session_start();

include('db_connect.php');

if ($_SESSION['role'] != 'admin') {
    die("Access denied.");
}

$teacher_id = $_POST['teacher_id'];
$instrument_id = $_POST['instrument_id'];

$check_query = "

SELECT *

FROM teacher_instruments

WHERE teacher_id = '$teacher_id'
AND instrument_id = '$instrument_id'

";

$check_result =
mysqli_query($conn, $check_query);

if (mysqli_num_rows($check_result) == 0) {

    $query = "

    INSERT INTO teacher_instruments
    (teacher_id, instrument_id)

    VALUES

    ('$teacher_id', '$instrument_id')

    ";

    mysqli_query($conn, $query);
}

header("Location: manage_teacher_instruments.php");

?>