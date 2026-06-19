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

$timeslot_id = $_GET['timeslot_id'];

$query = "

SELECT
teachers.hourly_rate,
users.name

FROM timeslots

JOIN teachers
ON timeslots.teacher_id =
teachers.teacher_id

JOIN users
ON teachers.teacher_id =
users.user_id

WHERE timeslots.timeslot_id =
'$timeslot_id'

";

$result = mysqli_query($conn, $query);

$data = mysqli_fetch_assoc($result);

?>

<h2>Payment</h2>

<div style="
max-width:500px;
margin:auto;
padding:20px;
background:#FFFFFF50;
border-radius:10px;
">

<h3>
Teacher:
<?php echo $data['name']; ?>
</h3>

<p>
Lesson Price:
<strong>
$<?php echo $data['hourly_rate']; ?>
</strong>
</p>

<form action="process_payment.php"
      method="POST">

    <input type="hidden"
           name="timeslot_id"
           value="<?php echo $timeslot_id; ?>">

    <label>Name on Card:</label><br>

    <input type="text"
           name="card_name"
           required><br><br>

    <label>Card Number:</label><br>

    <input type="text"
           name="card_number"
           required><br><br>

    <label>Expiration Date:</label><br>

    <input type="text"
           placeholder="MM/YY"
           required><br><br>

    <label>CVV:</label><br>

    <input type="text"
           required><br><br>

    <input type="submit"
           value="Pay Now">

</form>

</div>

<?php
include('footer.php');
?>