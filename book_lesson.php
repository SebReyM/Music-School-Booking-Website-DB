<?php

include('header.php');
include('db_connect.php');

if (!isset($_SESSION['user_id'])) {
    die("You must be logged in to book lessons.");
}

$timeslot_id = $_GET['timeslot_id'];

$query = "

SELECT
timeslots.*,
users.name AS teacher_name,
teachers.hourly_rate

FROM timeslots

JOIN teachers
ON timeslots.teacher_id = teachers.teacher_id

JOIN users
ON teachers.teacher_id = users.user_id

WHERE timeslots.timeslot_id = '$timeslot_id'

";

$result = mysqli_query($conn, $query);

$slot = mysqli_fetch_assoc($result);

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

<h2>Book Lesson</h2>

<p><strong>Teacher:</strong> <?php echo $slot['teacher_name']; ?></p>

<p>
<strong>Time:</strong>
<?php echo $slot['start_time']; ?>
-
<?php echo $slot['end_time']; ?>
</p>

<p>
<strong>Rate:</strong>
$<?php echo $slot['hourly_rate']; ?>
</p>

<form action="checkout.php" method="POST">

    <input type="hidden"
           name="timeslot_id"
           value="<?php echo $timeslot_id; ?>">

    <label>Payment Method:</label><br>

    <input type="radio"
           name="payment_method"
           value="card"
           required>
    Card<br>

    <input type="radio"
           name="payment_method"
           value="cash">
    Cash<br><br>

    <input type="submit" value="Continue to Checkout">

</form>

<?php
include('footer.php');
?>