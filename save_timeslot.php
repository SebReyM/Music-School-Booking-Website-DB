<?php

session_start();

include('db_connect.php');

if ($_SESSION['role'] != 'teacher') {
    die("Access denied.");
}

$teacher_id = $_SESSION['user_id'];

$start_time = $_POST['start_time'];
$end_time = $_POST['end_time'];

$current_time = strtotime($start_time);

$final_time = strtotime($end_time);

while ($current_time < $final_time) {

    $slot_start =
    date("Y-m-d H:i:s", $current_time);

    $slot_end =
    date("Y-m-d H:i:s",
    strtotime("+1 hour", $current_time));

    if (strtotime($slot_end) > $final_time) {
        break;
    }

    $query = "

    INSERT INTO timeslots
    (teacher_id, start_time, end_time)

    VALUES

    ('$teacher_id',
    '$slot_start',
    '$slot_end')

    ";

    mysqli_query($conn, $query);

    $current_time =
    strtotime("+1 hour", $current_time);
}

header("Location: manage_timeslots.php");

?>