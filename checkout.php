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

<?php

include('header.php');
include('db_connect.php');

if (!isset($_SESSION['user_id'])) {
    die("You must be logged in.");
}

$customer_id = $_SESSION['user_id'];

$timeslot_id = $_POST['timeslot_id'];

$payment_method = $_POST['payment_method'];



if ($payment_method == 'card') {

    header("Location: payment.php?timeslot_id=$timeslot_id");

    exit();
}




$check_query = "

SELECT *

FROM timeslots

WHERE timeslot_id = '$timeslot_id'
AND is_booked = 0

";

$check_result =
mysqli_query($conn, $check_query);

if (mysqli_num_rows($check_result) == 0) {

    echo "<h2>Timeslot Unavailable</h2>";

    echo "<p>
    Sorry, this lesson was already booked.
    </p>";

    include('footer.php');

    exit();
}

$query = "

INSERT INTO bookings
(customer_id,
timeslot_id,
payment_method,
payment_status,
created_at)

VALUES

('$customer_id',
'$timeslot_id',
'cash',
'pending',
NOW())

";

if (mysqli_query($conn, $query)) {

    mysqli_query($conn,
    "

    UPDATE timeslots

    SET is_booked = 1

    WHERE timeslot_id = '$timeslot_id'

    ");

    echo "<h2>Lesson Booked!</h2>";

    echo "<p>
    You chose to pay in cash.
    </p>";

    echo "<a href='my_bookings.php'>
    View My Lessons
    </a>";

} else {

    echo "Error booking lesson.";

}

include('footer.php');

?>