<?php
$conn = mysqli_connect("sql301.infinityfree.com", "if0_40337782", "txVUnBo8OIkVIf", "if0_40337782_booking");

if (!$conn) {
    die("Koneksi gagal: " . mysqli_connect_error());
}
echo "Koneksi berhasil!";
?>