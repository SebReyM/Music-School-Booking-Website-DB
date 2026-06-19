<?php

include('header.php');
include('db_connect.php');

if ($_SESSION['role'] != 'teacher') {
    die("Access denied.");
}

$teacher_id = $_SESSION['user_id'];

$query = "

SELECT
users.name,
users.email,
timeslots.start_time,
timeslots.end_time

FROM bookings

JOIN users
ON bookings.customer_id = users.user_id

JOIN timeslots
ON bookings.timeslot_id = timeslots.timeslot_id

WHERE timeslots.teacher_id = '$teacher_id'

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

<h2>My Students</h2>

<div style="text-align: center; margin-left: 0px">

    <?php

    while ($student = mysqli_fetch_assoc($result)) {

        echo "<p>";

        echo $student['name'];

        echo " | ";

        echo $student['email'];

        echo " | ";

        echo $student['start_time'];

        echo " - ";

        echo $student['end_time'];

        echo "</p>";
    }

    include('footer.php');

    ?>

</div>