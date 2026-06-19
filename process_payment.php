<?php

include('header.php');
include('db_connect.php');

if (!isset($_SESSION['user_id'])) {
    die("You must be logged in.");
}

$customer_id = $_SESSION['user_id'];

$timeslot_id = $_POST['timeslot_id'];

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
'card',
'paid',
NOW())

";

if (mysqli_query($conn, $query)) {

    mysqli_query($conn,
    "

    UPDATE timeslots

    SET is_booked = 1

    WHERE timeslot_id = '$timeslot_id'

    ");

?>

<h2>Payment Successful!</h2>

<p>
Your lesson has been booked.
</p>

<a href="my_bookings.php">
View My Lessons
</a>

<?php

} else {

    echo "Payment failed.";

}

include('footer.php');

?>