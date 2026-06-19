<?php

session_start();

include('db_connect.php');

if ($_SESSION['role'] != 'admin') {
    die("Access denied.");
}

$name = $_POST['name'];
$email = $_POST['email'];
$password = $_POST['password'];

$bio = $_POST['bio'];
$hourly_rate = $_POST['hourly_rate'];
$profile_image = $_POST['profile_image'];

$user_query = "

INSERT INTO users
(name,
email,
password_hash,
role,
created_at)

VALUES

('$name',
'$email',
'$password',
'teacher',
NOW())

";

if (mysqli_query($conn, $user_query)) {

    $teacher_id = mysqli_insert_id($conn);

    $teacher_query = "

    INSERT INTO teachers
    (teacher_id,
    bio,
    hourly_rate,
    profile_image)

    VALUES

    ('$teacher_id',
    '$bio',
    '$hourly_rate',
    '$profile_image')

    ";

    mysqli_query($conn, $teacher_query);

    header("Location: manage_teachers.php");

} else {

    echo "Error creating teacher.";

}

?>