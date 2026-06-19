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

<h2>Manage Bookings</h2>

<div style="text-align: center; margin-left: 0px">

    <?php

    $query = "

    SELECT
    bookings.booking_id,
    customer.name AS customer_name,
    teacher.name AS teacher_name,
    timeslots.start_time,
    timeslots.end_time,
    bookings.payment_method,
    bookings.payment_status

    FROM bookings

    JOIN users AS customer
    ON bookings.customer_id = customer.user_id

    JOIN timeslots
    ON bookings.timeslot_id = timeslots.timeslot_id

    JOIN teachers
    ON timeslots.teacher_id = teachers.teacher_id

    JOIN users AS teacher
    ON teachers.teacher_id = teacher.user_id

    ORDER BY timeslots.start_time ASC

    ";

    $result = mysqli_query($conn, $query);

    while ($booking = mysqli_fetch_assoc($result)) {

        echo "<p>";

        echo "Booking #" .
        $booking['booking_id'];

        echo " | ";

        echo $booking['customer_name'];

        echo " with ";

        echo $booking['teacher_name'];

        echo " | ";

        echo $booking['start_time'];

        echo " | ";

        echo $booking['payment_method'];

        echo " | ";

        echo $booking['payment_status'];

        echo " ";

        echo "<a href='delete_booking.php?id=" .
        $booking['booking_id'] .
        "'>Delete</a>";

        echo "</p>";
    }

    include('footer.php');

    ?>
</div>