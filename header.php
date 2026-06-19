<?php
session_start();
?>

<!DOCTYPE html>
<html>
<head>
    <title>MSoM</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>

<body>

<header>

    <img src="img/logo1.png" alt="MSoM logo" style="width: 5rem; padding-bottom: -50px;" align="left">

    <h1 style='color: #2150a4; font-size: 2.5rem; padding-top: 14px; padding-left: 90px;'>The Martinez School Of Music</h1>
    
    <nav>
        <a href="index.php">Home</a>
        <a href="about.php">About</a>
        <a href="lessons.php">Lessons</a>

        <?php
        if (isset($_SESSION['user_id'])) {

            echo '<a href="logout.php">Logout</a>';

            if ($_SESSION['role'] == 'customer') {
                echo '<a href="customer_dashboard.php">Dashboard</a>';
            }

            if ($_SESSION['role'] == 'teacher') {
                echo '<a href="teacher_dashboard.php">Teacher Panel</a>';
            }

            if ($_SESSION['role'] == 'admin') {
                echo '<a href="admin_dashboard.php">Admin Panel</a>';
            }

        } else {

            echo '<a href="login.php">Login</a>';
            echo '<a href="signup.php">Signup</a>';

        }
        ?>
    </nav>

    <hr>

</header>