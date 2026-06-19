<?php

session_start();

include('db_connect.php');

$email = $_POST['email'];
$password = $_POST['password'];

$query = "SELECT * FROM users
          WHERE email='$email'
          AND password_hash='$password'";

$result = mysqli_query($conn, $query);

if (mysqli_num_rows($result) == 1) {

    $user = mysqli_fetch_assoc($result);

    $_SESSION['user_id'] = $user['user_id'];
    $_SESSION['name'] = $user['name'];
    $_SESSION['role'] = $user['role'];

    if ($user['role'] == 'customer') {
        header("Location: customer_dashboard.php");
    }

    if ($user['role'] == 'teacher') {
        header("Location: teacher_dashboard.php");
    }

    if ($user['role'] == 'admin') {
        header("Location: admin_dashboard.php");
    }

} else {

    echo "Invalid login.";

}

?>