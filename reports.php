<?php

include('header.php');
include('db_connect.php');

if ($_SESSION['role'] != 'admin') {
    die("Access denied.");
}

?>

<style>

	body{
        background-image: url('img/bg1.png');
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

<h2>Reports</h2>

<div style="text-align: center; margin-left: 0px">

    <?php

    $booking_count_query = "

    SELECT COUNT(*) AS total_bookings
    FROM bookings

    ";

    $booking_result =
    mysqli_query($conn, $booking_count_query);

    $booking_data =
    mysqli_fetch_assoc($booking_result);

    echo "<p>Total Bookings: " .
    $booking_data['total_bookings'] .
    "</p>";

    $teacher_count_query = "

    SELECT COUNT(*) AS total_teachers
    FROM teachers

    ";

    $teacher_result =
    mysqli_query($conn, $teacher_count_query);

    $teacher_data =
    mysqli_fetch_assoc($teacher_result);

    echo "<p>Total Teachers: " .
    $teacher_data['total_teachers'] .
    "</p>";

    $customer_count_query = "

    SELECT COUNT(*) AS total_customers
    FROM users

    WHERE role = 'customer'

    ";

    $customer_result =
    mysqli_query($conn, $customer_count_query);

    $customer_data =
    mysqli_fetch_assoc($customer_result);

    echo "<p>Total Customers: " .
    $customer_data['total_customers'] .
    "</p>";

    include('footer.php');

    ?>

</div>