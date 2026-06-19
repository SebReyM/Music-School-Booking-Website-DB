<?php

include('header.php');
include('db_connect.php');

$user_id = $_SESSION['user_id'];

$query = "

SELECT
bookings.booking_id,
timeslots.start_time,
timeslots.end_time,
users.name AS teacher_name

FROM bookings

JOIN timeslots
ON bookings.timeslot_id = timeslots.timeslot_id

JOIN teachers
ON timeslots.teacher_id = teachers.teacher_id

JOIN users
ON teachers.teacher_id = users.user_id

WHERE bookings.customer_id = '$user_id'

ORDER BY timeslots.start_time ASC

";

$result = mysqli_query($conn, $query);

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

<h2>My Lessons</h2>

<div style="text-align: center; margin-left: -0px">

<?php
    while ($booking = mysqli_fetch_assoc($result)) {

        echo "<p>";

        echo $booking['teacher_name'];

        echo " | ";

        echo $booking['start_time'];

        echo " - ";

        echo $booking['end_time'];

        echo "</p>";
    }

include('footer.php');

?>
</div>