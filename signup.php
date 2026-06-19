<?php
include('header.php');
?>

<style>

	body{
        background-image: url('img/signup.png');
        background-repeat: no-repeat;
        background-color:#000000;
        background-size: cover;
    }
</style>

<h2>Create Account</h2>

<div style="text-align: center; margin-top: 17rem; margin-left: 55rem; margin-right: 55rem;">
    <form action="create_account.php" method="POST">

        <label>Name:</label><br>
        <input type="text" name="name" required><br><br>

        <label>Email:</label><br>
        <input type="email" name="email" required><br><br>

        <label>Password:</label><br>
        <input type="password" name="password" required><br><br>

        <input type="submit" value="Create Account">

    </form>
</div>
<?php
include('footer.php');
?>