<?php

include('header.php');
include('db_connect.php');

?>

<style>

	body{
        background-image: url('img/bg2.png');
        background-repeat: no-repeat;
        background-color:#000000;
        background-size: cover;
    }
</style>

<img src="img/meetourteachers.png" alt="Meet Our Teachers" style="width: 30rem; display: block; margin: auto;">

<form method="GET" action="lessons.php">

    <label>Filter by Instrument:</label>

    <select name="instrument_id">

        <option value="">All Instruments</option>

        <?php

        $instrument_query =
        "SELECT * FROM instruments ORDER BY name ASC";

        $instrument_result =
        mysqli_query($conn, $instrument_query);

        while ($instrument =
        mysqli_fetch_assoc($instrument_result)) {

            echo "<option value='" .
            $instrument['instrument_id'] .
            "'";

            if (
                isset($_GET['instrument_id']) &&
                $_GET['instrument_id'] ==
                $instrument['instrument_id']
            ) {
                echo " selected";
            }

            echo ">";

            echo $instrument['name'];

            echo "</option>";
        }

        ?>

    </select>

    <br><br>

    <label>Day:</label>

    <select name="day">

        <option value="">Any Day</option>

        <?php

        $days = array(
            "Monday",
            "Tuesday",
            "Wednesday",
            "Thursday",
            "Friday",
            "Saturday",
            "Sunday"
        );

        foreach ($days as $day_option) {

            echo "<option value='$day_option'";

            if (
                isset($_GET['day']) &&
                $_GET['day'] == $day_option
            ) {
                echo " selected";
            }

            echo ">$day_option</option>";
        }

        ?>

    </select>

    <br><br>

    <label>Time:</label>

    <select name="time_filter">

        <option value="">Any Time</option>

        <option value="morning"
        <?php
        if (
            isset($_GET['time_filter']) &&
            $_GET['time_filter'] == 'morning'
        ) {
            echo "selected";
        }
        ?>>
        Morning
        </option>

        <option value="afternoon"
        <?php
        if (
            isset($_GET['time_filter']) &&
            $_GET['time_filter'] == 'afternoon'
        ) {
            echo "selected";
        }
        ?>>
        Afternoon
        </option>

        <option value="evening"
        <?php
        if (
            isset($_GET['time_filter']) &&
            $_GET['time_filter'] == 'evening'
        ) {
            echo "selected";
        }
        ?>>
        Evening
        </option>

    </select>

    <br><br>

    <input type="submit" value="Filter">

</form>

<hr>

<?php

$where_conditions = array();

if (
    isset($_GET['instrument_id']) &&
    $_GET['instrument_id'] != ''
) {

    $instrument_id =
    mysqli_real_escape_string(
    $conn,
    $_GET['instrument_id']
    );

    $where_conditions[] =
    "teacher_instruments.instrument_id =
    '$instrument_id'";
}

if (
    isset($_GET['day']) &&
    $_GET['day'] != ''
) {

    $day =
    mysqli_real_escape_string(
    $conn,
    $_GET['day']
    );

    $where_conditions[] =
    "DAYNAME(timeslots.start_time) = '$day'";
}

if (
    isset($_GET['time_filter']) &&
    $_GET['time_filter'] != ''
) {

    $time_filter =
    mysqli_real_escape_string(
    $conn,
    $_GET['time_filter']
    );

    if ($time_filter == 'morning') {

        $where_conditions[] =
        "HOUR(timeslots.start_time)
        BETWEEN 6 AND 11";
    }

    if ($time_filter == 'afternoon') {

        $where_conditions[] =
        "HOUR(timeslots.start_time)
        BETWEEN 12 AND 16";
    }

    if ($time_filter == 'evening') {

        $where_conditions[] =
        "HOUR(timeslots.start_time)
        BETWEEN 17 AND 22";
    }
}

$query = "

SELECT DISTINCT
teachers.teacher_id,
users.name,
teachers.bio,
teachers.hourly_rate,
teachers.profile_image

FROM teachers

JOIN users
ON teachers.teacher_id = users.user_id

LEFT JOIN teacher_instruments
ON teachers.teacher_id =
teacher_instruments.teacher_id

LEFT JOIN timeslots
ON teachers.teacher_id =
timeslots.teacher_id

";

if (count($where_conditions) > 0) {

    $query .=
    " WHERE " .
    implode(" AND ", $where_conditions);
}

$query .= "
ORDER BY users.name ASC
";

$result = mysqli_query($conn, $query);

echo "<div class='teacher-container'>";

while ($teacher = mysqli_fetch_assoc($result)) {

    echo "<div class='teacher-card'>";

    echo "<img src='img/" .
    $teacher['profile_image'] .
    "' width='200'
    style='display:block;
    margin:auto;'><br>";

    echo "<h3>" .
    $teacher['name'] .
    "</h3>";

    echo "<p style='text-align:center;'>"
    . $teacher['bio'] .
    "</p>";

    echo "<p style='text-align:center;'>$"
    . $teacher['hourly_rate'] .
    "/hour</p>";

    echo "<p style='text-align:center;'>
    <strong>Instruments:</strong> ";

    $teacher_id = $teacher['teacher_id'];

    $instrument_query = "

    SELECT instruments.name

    FROM teacher_instruments

    JOIN instruments
    ON teacher_instruments.instrument_id =
    instruments.instrument_id

    WHERE teacher_instruments.teacher_id =
    '$teacher_id'

    ";

    $instrument_result =
    mysqli_query($conn, $instrument_query);

    $instrument_names = array();

    while (
        $instrument =
        mysqli_fetch_assoc($instrument_result)
    ) {

        $instrument_names[] =
        $instrument['name'];
    }

    echo implode(", ", $instrument_names);

    echo "</p>";

    echo "<div style='text-align:center;'>";

    echo "<a href='teacher_profile.php?id=" .
    $teacher['teacher_id'] .
    "'>View Teacher</a>";

    echo "</div>";

    echo "</div>";
}

echo "</div>";

include('footer.php');

?>