<?php

include('header.php');

if ($_SESSION['role'] != 'customer') {
    die("Access denied.");
}

?>

<style>

	body{
        background-image: url('img/bg2.png');
        background-repeat: no-repeat;
        background-color:#000000;
        background-size: cover;
    }

    a {
        font-size: 2.5rem;
        text-align: center;
        color: #c30000;
    }
</style>

<h2>Welcome, <?php echo $_SESSION['name']; ?>!</h2>

<div style="text-align: center; margin-left: -0px">

    <a href="my_bookings.php">View My Lessons</a>
</div>

<?php
include('footer.php');
?>