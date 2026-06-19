<?php

include('header.php');

if ($_SESSION['role'] != 'admin') {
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

<h2>Welcome,
<?php echo $_SESSION['name']; ?>!</h2>


<ul>

<div style="text-align: center; margin-left: -45px">

    <p>
    <a href="manage_teachers.php">
    Manage Teachers
    </a>
    </p>

    <p>
    <a href="manage_teacher_instruments.php">
    Manage Teacher Instruments
    </a>
    </p>

    <p>
    <a href="manage_bookings.php">
    Manage Bookings
    </a>
    </p>

    <p>
    <a href="manage_users.php">
    Manage Users
    </a>
    </p>

    <p>
    <a href="reports.php">
    Reports
    </a>
    </p>

</div>

</ul>

<?php
include('footer.php');
?>