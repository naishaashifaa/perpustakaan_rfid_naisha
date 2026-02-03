-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 13, 2026 at 04:36 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_transaksirawatinap_naisha`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_kamar_naisha`
--

CREATE TABLE `tb_kamar_naisha` (
  `id_kamar_naisha` varchar(50) NOT NULL,
  `no_kamar_naisha` int(100) NOT NULL,
  `kelas_naisha` varchar(5) NOT NULL,
  `status_kamar_naisha` enum('Tersedia','Terisi') NOT NULL,
  `harga_naisha` int(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_kamar_naisha`
--

INSERT INTO `tb_kamar_naisha` (`id_kamar_naisha`, `no_kamar_naisha`, `kelas_naisha`, `status_kamar_naisha`, `harga_naisha`) VALUES
('K001', 116, 'A', 'Terisi', 2000000),
('K002', 109, 'B', 'Terisi', 1000000),
('K003', 112, 'C', 'Tersedia', 550000),
('K004', 101, 'D', 'Tersedia', 200000),
('K005', 108, 'E', 'Terisi', 150000);

-- --------------------------------------------------------

--
-- Table structure for table `tb_pasien_naisha`
--

CREATE TABLE `tb_pasien_naisha` (
  `id_pasien_naisha` varchar(50) NOT NULL,
  `nama_naisha` varchar(100) NOT NULL,
  `alamat_naisha` text NOT NULL,
  `kontak_naisha` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_pasien_naisha`
--

INSERT INTO `tb_pasien_naisha` (`id_pasien_naisha`, `nama_naisha`, `alamat_naisha`, `kontak_naisha`) VALUES
('PS001', 'Citra Dewi Permatasari', 'Jl. Terusan No 140', '083157489642'),
('PS002', 'Jergan Pratama', 'Jl. Kamarung No 110', '089584751236'),
('PS003', 'Bumi Wafuza', 'Jl. Permana No 90', '083147598264'),
('PS004', 'Cinta Kirana', 'Jl. Kolmas No 77', '081958462753'),
('PS005', 'Kajena Pramudita', 'Jl. Cihanjuang No 156', '089587456982');

-- --------------------------------------------------------

--
-- Table structure for table `tb_rawat_inap_naisha`
--

CREATE TABLE `tb_rawat_inap_naisha` (
  `id_rawat_naisha` varchar(50) NOT NULL,
  `id_pasien_naisha` varchar(50) NOT NULL,
  `id_kamar_naisha` varchar(50) NOT NULL,
  `tgl_masuk_naisha` date NOT NULL,
  `tgl_keluar_naisha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_rawat_inap_naisha`
--

INSERT INTO `tb_rawat_inap_naisha` (`id_rawat_naisha`, `id_pasien_naisha`, `id_kamar_naisha`, `tgl_masuk_naisha`, `tgl_keluar_naisha`) VALUES
('RI001', 'PS001', 'K001', '2026-01-12', '2026-01-15'),
('RI002', 'PS002', 'K002', '2026-01-01', '2026-01-05'),
('RI003', 'PS003', 'K003', '2026-01-08', '2026-01-10'),
('RI004', 'PS004', 'K004', '2026-01-07', '2026-01-10'),
('RI005', 'PS005', 'K005', '2026-01-10', '2026-01-15');

-- --------------------------------------------------------

--
-- Table structure for table `tb_transaksi_naisha`
--

CREATE TABLE `tb_transaksi_naisha` (
  `id_transaksi_naisha` varchar(50) NOT NULL,
  `id_rawat_naisha` varchar(50) NOT NULL,
  `id_pasien_naisha` varchar(50) NOT NULL,
  `nama_pasien_naisha` varchar(100) NOT NULL,
  `id_kamar_naisha` varchar(50) NOT NULL,
  `harga_naisha` int(255) NOT NULL,
  `tgl_masuk_naisha` date NOT NULL,
  `tgl_keluar_naisha` date NOT NULL,
  `total_biaya_naisha` int(255) NOT NULL,
  `status_pembayaran_naisha` enum('Terbayar','Belum Terbayar') NOT NULL,
  `tgl_naisha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_transaksi_naisha`
--

INSERT INTO `tb_transaksi_naisha` (`id_transaksi_naisha`, `id_rawat_naisha`, `id_pasien_naisha`, `nama_pasien_naisha`, `id_kamar_naisha`, `harga_naisha`, `tgl_masuk_naisha`, `tgl_keluar_naisha`, `total_biaya_naisha`, `status_pembayaran_naisha`, `tgl_naisha`) VALUES
('TS001', 'RI001', 'PS001', 'Citra Dewi Permatasari', 'K001', 2000000, '2026-01-12', '2026-01-15', 6000000, 'Terbayar', '2026-01-15'),
('TS002', 'RI002', 'PS002', 'Jergan Pratama', 'K002', 1000000, '2026-01-01', '2026-01-05', 5000000, 'Terbayar', '2026-01-05'),
('TS003', 'RI003', 'PS003', 'Bumi Wafuza', 'K003', 550000, '2026-01-08', '2026-01-10', 1100000, 'Terbayar', '2026-01-10'),
('TS004', 'RI004', 'PS004', 'Cinta Kirana', 'K004', 200000, '2026-01-07', '2026-01-10', 600000, 'Belum Terbayar', '2026-01-07'),
('TS005', 'RI005', 'PS005', 'Kajena Pramudita', 'K005', 150000, '2026-01-10', '2026-01-15', 750000, 'Belum Terbayar', '2026-01-10');

-- --------------------------------------------------------

--
-- Table structure for table `tb_user_naisha`
--

CREATE TABLE `tb_user_naisha` (
  `id_user_naisha` varchar(50) NOT NULL,
  `username_naisha` varchar(50) NOT NULL,
  `password_naisha` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_user_naisha`
--

INSERT INTO `tb_user_naisha` (`id_user_naisha`, `username_naisha`, `password_naisha`) VALUES
('U001', 'admin_naisha123', 'adminnai123'),
('U002', 'resepsionis_nai123', 'resepsionis123'),
('U003', 'nana123', 'nanai321'),
('U004', 'aurel016', 'aurelya111'),
('U005', 'kram009', 'kram02');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_kamar_naisha`
--
ALTER TABLE `tb_kamar_naisha`
  ADD PRIMARY KEY (`id_kamar_naisha`);

--
-- Indexes for table `tb_pasien_naisha`
--
ALTER TABLE `tb_pasien_naisha`
  ADD PRIMARY KEY (`id_pasien_naisha`);

--
-- Indexes for table `tb_rawat_inap_naisha`
--
ALTER TABLE `tb_rawat_inap_naisha`
  ADD PRIMARY KEY (`id_rawat_naisha`,`id_pasien_naisha`,`id_kamar_naisha`),
  ADD KEY `id_pasien_naisha` (`id_pasien_naisha`),
  ADD KEY `id_kamar_naisha` (`id_kamar_naisha`);

--
-- Indexes for table `tb_transaksi_naisha`
--
ALTER TABLE `tb_transaksi_naisha`
  ADD PRIMARY KEY (`id_transaksi_naisha`,`id_rawat_naisha`,`id_pasien_naisha`,`id_kamar_naisha`),
  ADD KEY `id_pasien_naisha` (`id_pasien_naisha`),
  ADD KEY `kelas_naisha` (`id_kamar_naisha`),
  ADD KEY `id_rawat_naisha` (`id_rawat_naisha`);

--
-- Indexes for table `tb_user_naisha`
--
ALTER TABLE `tb_user_naisha`
  ADD PRIMARY KEY (`id_user_naisha`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tb_rawat_inap_naisha`
--
ALTER TABLE `tb_rawat_inap_naisha`
  ADD CONSTRAINT `tb_rawat_inap_naisha_ibfk_1` FOREIGN KEY (`id_pasien_naisha`) REFERENCES `tb_pasien_naisha` (`id_pasien_naisha`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
