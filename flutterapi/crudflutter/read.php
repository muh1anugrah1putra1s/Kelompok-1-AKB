<?php
$conn = new mysqli("localhost", "anugrah", "aruji4041", "pmb_mahasiswa");
$query = mysqli_query($conn, "select * from students");
$data = mysqli_fetch_all($query, MYSQLI_ASSOC);

echo json_encode($data);

?>