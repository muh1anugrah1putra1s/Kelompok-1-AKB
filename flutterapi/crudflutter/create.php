<?php

$conn = new mysqli("localhost", "anugrah", "aruji4041", "pmb_mahasiswa");
$nama = $_POST['nama'];
$nomor_ktp = $_POST['nomor_ktp'];
$tempat_lahir = $_POST['tempat_lahir'];
$tanggal_lahir = $_POST['tanggal_lahir'];
$jenis_kelamin = $_POST['jenis_kelamin'];
$no_hp = $_POST['no_hp'];
$email = $_POST['email'];
$password = $_POST['password'];
$alamat = $_POST['alamat'];
$program_studi = $_POST['program_studi'];

$data = mysqli_query($conn, "insert into students set nama = '$nama', nomor_ktp = '$nomor_ktp', tempat_lahir = '$tempat_lahir',
tanggal_lahir = '$tanggal_lahir', jenis_kelamin = '$jenis_kelamin', no_hp = '$no_hp', email = '$email', password = '$password', alamat = '$alamat', program_studi = '$program_studi'");

if ($data) {
    echo json_encode([
        'pesan' => 'Sukses'
    ]);
}else {
    echo json_encode([
        'pesan' => 'Gagal'
    ]);
}


?>