<?php

session_start();

include('db_connect.php');

if ($_SESSION['role'] != 'teacher') {
    die("Access denied.");
}

$teacher_id = $_SESSION['user_id'];

$bio = mysqli_real_escape_string(
$conn,
$_POST['bio']
);

$hourly_rate = mysqli_real_escape_string(
$conn,
$_POST['hourly_rate']
);

$profile_image = mysqli_real_escape_string(
$conn,
$_POST['profile_image']
);

$query = "

UPDATE teachers

SET
bio = '$bio',
hourly_rate = '$hourly_rate',
profile_image = '$profile_image'

WHERE teacher_id = '$teacher_id'

";

if (mysqli_query($conn, $query)) {

    header("Location: teacher_dashboard.php");

} else {

    echo "Error updating profile:<br>";

    echo mysqli_error($conn);

}

?>