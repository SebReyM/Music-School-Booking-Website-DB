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

<h2>Manage Teacher Instruments</h2>

<div style="text-align: center; margin-left: 0px">


    <form action="save_teacher_instrument.php"
        method="POST">

        <label>Teacher:</label><br>

        <select name="teacher_id" required>

            <?php

            $teacher_query = "

            SELECT
            teachers.teacher_id,
            users.name

            FROM teachers

            JOIN users
            ON teachers.teacher_id = users.user_id

            ORDER BY users.name ASC

            ";

            $teacher_result =
            mysqli_query($conn, $teacher_query);

            while ($teacher =
            mysqli_fetch_assoc($teacher_result)) {

                echo "<option value='" .
                $teacher['teacher_id'] .
                "'>";

                echo $teacher['name'];

                echo "</option>";
            }

            ?>

        </select>

        <br><br>

        <label>Instrument:</label><br>

        <select name="instrument_id" required>

            <?php

            $instrument_query =
            "SELECT * FROM instruments
            ORDER BY name ASC";

            $instrument_result =
            mysqli_query($conn, $instrument_query);

            while ($instrument =
            mysqli_fetch_assoc($instrument_result)) {

                echo "<option value='" .
                $instrument['instrument_id'] .
                "'>";

                echo $instrument['name'];

                echo "</option>";
            }

            ?>

        </select>

        <br><br>

        <input type="submit"
            value="Assign Instrument">

    </form>

    <hr>

    <h3>Current Assignments</h3>

    <?php

    $query = "

    SELECT
    teacher_instruments.teacher_id,
    teacher_instruments.instrument_id,
    users.name AS teacher_name,
    instruments.name AS instrument_name

    FROM teacher_instruments

    JOIN teachers
    ON teacher_instruments.teacher_id =
    teachers.teacher_id

    JOIN users
    ON teachers.teacher_id = users.user_id

    JOIN instruments
    ON teacher_instruments.instrument_id =
    instruments.instrument_id

    ORDER BY users.name ASC

    ";

    $result = mysqli_query($conn, $query);

    while ($row = mysqli_fetch_assoc($result)) {

        echo "<p>";

        echo $row['teacher_name'];

        echo " - ";

        echo $row['instrument_name'];

        echo " ";

        echo "<a href='delete_teacher_instrument.php?
    teacher_id=" .
        $row['teacher_id'] .
        "&instrument_id=" .
        $row['instrument_id'] .
        "'>Remove</a>";

        echo "</p>";
    }

    include('footer.php');

    ?>
</div>