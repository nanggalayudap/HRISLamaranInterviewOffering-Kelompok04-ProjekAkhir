-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 03, 2026 at 08:03 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hris_rekrutmenintoff`
--

-- --------------------------------------------------------

--
-- Table structure for table `m_alur_lowongan`
--

CREATE TABLE `m_alur_lowongan` (
  `id_alur` int NOT NULL,
  `id_lowongan` int DEFAULT NULL,
  `id_tahapan` int DEFAULT NULL,
  `urutan_tahap` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `m_alur_lowongan`
--

INSERT INTO `m_alur_lowongan` (`id_alur`, `id_lowongan`, `id_tahapan`, `urutan_tahap`) VALUES
(1, 1, 1, 1),
(2, 1, 2, 2),
(3, 1, 4, 3),
(4, 2, 1, 1),
(5, 2, 4, 2),
(6, 3, 1, 1),
(7, 3, 2, 2),
(8, 3, 3, 3),
(9, 4, 1, 1),
(10, 5, 1, 1),
(11, 6, 1, 1),
(12, 6, 5, 2),
(13, 7, 1, 1),
(14, 8, 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `m_departemen`
--

CREATE TABLE `m_departemen` (
  `id_dept` int NOT NULL,
  `nama_dept` varchar(100) DEFAULT NULL,
  `keterangan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `m_departemen`
--

INSERT INTO `m_departemen` (`id_dept`, `nama_dept`, `keterangan`) VALUES
(1, 'Teknologi Informasi', 'Menangani infrastruktur jaringan dan pengembangan aplikasi'),
(2, 'Sumber Daya Manusia', 'Mengelola proses rekrutmen, operasional HR, dan payroll'),
(3, 'Keuangan', 'Menangani pembukuan, laporan keuangan, dan anggaran'),
(4, 'Pemasaran', 'Fokus pada strategi pemasaran digital maupun konvensional'),
(5, 'Penjualan', 'Mengelola target penjualan dan akuisisi klien baru'),
(6, 'Operasional', 'Memastikan jalannya operasional bisnis sehari-hari'),
(7, 'Desain dan Kreatif', 'Menghasilkan aset visual, UI/UX, dan materi promosi'),
(8, 'Riset dan Pengembangan', 'Fokus pada inovasi produk dan riset pasar'),
(9, 'Hukum', 'Menangani kontrak, legalitas perusahaan, dan kepatuhan'),
(10, 'Layanan Pelanggan', 'Menangani keluhan dan pertanyaan dari pelanggan'),
(11, 'Pengadaan', 'Mengurus pembelian barang dan vendor management'),
(12, 'Logistik', 'Mengelola distribusi barang dan manajemen gudang'),
(13, 'Penjaminan Mutu (QA)', 'Memastikan standar kualitas layanan atau produk'),
(14, 'Hubungan Masyarakat', 'Menjaga citra publik dan komunikasi eksternal perusahaan');

-- --------------------------------------------------------

--
-- Table structure for table `m_kandidat`
--

CREATE TABLE `m_kandidat` (
  `id_kandidat` int NOT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `nomor_telepon` varchar(15) DEFAULT NULL,
  `link_resume` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `m_kandidat`
--

INSERT INTO `m_kandidat` (`id_kandidat`, `nama_lengkap`, `email`, `nomor_telepon`, `link_resume`) VALUES
(1, 'Fajar Nugraha', 'fajar.nugraha@gmail.com', '081234567801', 'https://drive.google.com/resume_fajar'),
(2, 'Ayu Anggraini', 'ayu.anggraini@yahoo.com', '081234567802', 'https://linkedin.com/in/ayuanggraini'),
(3, 'Dimas Pratama', 'dimas.pratama@outlook.com', '081234567803', 'https://drive.google.com/resume_dimas'),
(4, 'Nadia Fitri', 'nadia.fitri@gmail.com', '081234567804', 'https://linkedin.com/in/nadiafitri'),
(5, 'Kevin Sanjaya', 'kevin.sanjaya@gmail.com', '081234567805', 'https://drive.google.com/resume_kevin'),
(6, 'Putri Ramadhani', 'putri.rama@gmail.com', '081234567806', 'https://drive.google.com/resume_putri'),
(7, 'Muhammad Tulus', 'm.tulus@yahoo.com', '081234567807', 'https://linkedin.com/in/mtulus'),
(8, 'Raisa Andriana', 'raisa.andriana@gmail.com', '081234567808', 'https://drive.google.com/resume_raisa'),
(9, 'Isyana Sarasvati', 'isyana.s@gmail.com', '081234567809', 'https://linkedin.com/in/isyanas'),
(10, 'Afgan Syahreza', 'afgan.s@gmail.com', '081234567810', 'https://drive.google.com/resume_afgan'),
(11, 'Vidi Aldiano', 'vidi.aldiano@outlook.com', '081234567811', 'https://drive.google.com/resume_vidi'),
(12, 'Maudy Ayunda', 'maudy.ayunda@gmail.com', '081234567812', 'https://linkedin.com/in/maudyayunda'),
(13, 'Bastian Steel', 'bastian.s@gmail.com', '081234567813', 'https://drive.google.com/resume_bastian'),
(14, 'Chelsea Islan', 'chelsea.islan@gmail.com', '081234567814', 'https://linkedin.com/in/chelseaislan');

-- --------------------------------------------------------

--
-- Table structure for table `m_lowongan`
--

CREATE TABLE `m_lowongan` (
  `id_lowongan` int NOT NULL,
  `id_dept` int DEFAULT NULL,
  `nama_posisi` varchar(100) DEFAULT NULL,
  `deskripsi_pekerjaan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `m_lowongan`
--

INSERT INTO `m_lowongan` (`id_lowongan`, `id_dept`, `nama_posisi`, `deskripsi_pekerjaan`) VALUES
(1, 1, 'Backend Developer', 'Mengembangkan API dan arsitektur server-side menggunakan Node.js/PHP'),
(2, 1, 'Frontend Developer', 'Membangun antarmuka web interaktif dengan React.js/Vue.js'),
(3, 2, 'Recruitment Specialist', 'Mencari kandidat terbaik dan mengelola proses seleksi dari awal hingga akhir'),
(4, 3, 'Akuntan Perusahaan', 'Menyusun laporan laba rugi dan neraca keuangan bulanan'),
(5, 4, 'Digital Marketing Staff', 'Mengelola kampanye di media sosial, Google Ads, dan optimasi SEO'),
(6, 5, 'Sales Representative', 'Memenuhi target akuisisi klien di area operasional yang ditentukan'),
(7, 6, 'Operations Supervisor', 'Melakukan supervisi pada tim operasional harian di lapangan'),
(8, 7, 'UI/UX Designer', 'Membuat wireframe, prototype, dan desain user experience yang intuitif'),
(9, 8, 'Data Researcher', 'Menganalisis tren pasar dan melakukan pengumpulan data kualitatif'),
(10, 9, 'Legal Officer', 'Melakukan review kontrak kerja sama (MoU/PKS) dengan klien dan vendor'),
(11, 10, 'Customer Support', 'Melayani tiket keluhan pelanggan via email, chat, dan telepon'),
(12, 11, 'Purchasing Staff', 'Membuat PO (Purchase Order) dan mencari vendor terbaik untuk perusahaan'),
(13, 12, 'Warehouse Admin', 'Mencatat arus keluar masuk barang dan melakukan stock opname'),
(14, 13, 'QA Engineer', 'Melakukan pengujian manual dan otomatis pada aplikasi sebelum rilis');

-- --------------------------------------------------------

--
-- Table structure for table `m_rekruter`
--

CREATE TABLE `m_rekruter` (
  `id_rekruter` int NOT NULL,
  `nama_rekruter` varchar(100) DEFAULT NULL,
  `jabatan` varchar(100) DEFAULT NULL,
  `email_rekruter` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `m_rekruter`
--

INSERT INTO `m_rekruter` (`id_rekruter`, `nama_rekruter`, `jabatan`, `email_rekruter`) VALUES
(1, 'Andi Wijaya', 'HR Manager', 'andi.wijaya@company.com'),
(2, 'Siti Aminah', 'Senior Recruiter', 'siti.aminah@company.com'),
(3, 'Budi Santoso', 'Talent Acquisition', 'budi.santoso@company.com'),
(4, 'Rina Sari', 'HR Generalist', 'rina.sari@company.com'),
(5, 'Joko Susilo', 'Technical Recruiter', 'joko.susilo@company.com'),
(6, 'Maya Indah', 'Junior Recruiter', 'maya.indah@company.com'),
(7, 'Surya Pratama', 'Head of HR', 'surya.pratama@company.com'),
(8, 'Dewi Lestari', 'Recruitment Specialist', 'dewi.lestari@company.com'),
(9, 'Hendra Gunawan', 'Talent Sourcer', 'hendra.gunawan@company.com'),
(10, 'Fitriani', 'HR Officer', 'fitriani@company.com'),
(11, 'Eko Prasetyo', 'Campus Recruiter', 'eko.prasetyo@company.com'),
(12, 'Dian Kusuma', 'HR Business Partner', 'dian.kusuma@company.com'),
(13, 'Reza Pahlevi', 'Executive Search', 'reza.pahlevi@company.com'),
(14, 'Nisa Aprilia', 'HR Admin', 'nisa.aprilia@company.com');

-- --------------------------------------------------------

--
-- Table structure for table `m_tahapan`
--

CREATE TABLE `m_tahapan` (
  `id_tahapan` int NOT NULL,
  `nama_tahapan` varchar(100) DEFAULT NULL,
  `keterangan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `m_tahapan`
--

INSERT INTO `m_tahapan` (`id_tahapan`, `nama_tahapan`, `keterangan`) VALUES
(1, 'Screening CV', 'Proses penyaringan awal berdasarkan dokumen resume dan portofolio'),
(2, 'Interview HR', 'Wawancara awal oleh tim rekrutmen untuk menilai kecocokan karakter'),
(3, 'Psikotes', 'Ujian tertulis untuk mengetahui logika, kepribadian, dan minat kandidat'),
(4, 'Tes Teknis (Technical Test)', 'Ujian spesifik terkait kemampuan teknis pekerjaan (coding, akuntansi, dll)'),
(5, 'Interview User', 'Wawancara dengan calon atasan langsung terkait pemahaman studi kasus'),
(6, 'Focus Group Discussion (FGD)', 'Diskusi kelompok memecahkan suatu masalah simulasi dari perusahaan'),
(7, 'Tes Bahasa Inggris', 'Mengukur kemampuan bahasa Inggris (TOEFL/IELTS equivalent)'),
(8, 'Background Check', 'Verifikasi riwayat pekerjaan, pendidikan, dan rekam jejak kriminal'),
(9, 'Medical Check Up (MCU)', 'Pemeriksaan kesehatan di klinik rekanan perusahaan'),
(10, 'Culture Fit Interview', 'Wawancara dengan manajemen tingkat atas (VP/Direktur)'),
(11, 'Final Interview', 'Tahapan persetujuan tahap akhir dengan pihak pimpinan/CEO'),
(12, 'Negosiasi Gaji', 'Proses tawar-menawar paket kompensasi dan benefit'),
(13, 'Offering Letter', 'Pengiriman dan penandatanganan surat penawaran kerja resmi'),
(14, 'Verifikasi Dokumen Asli', 'Pengecekan ijazah, transkrip, dan dokumen identitas fisik asli sebelum hari H');

-- --------------------------------------------------------

--
-- Table structure for table `t_lamaran`
--

CREATE TABLE `t_lamaran` (
  `id_lamaran` int NOT NULL,
  `id_kandidat` int DEFAULT NULL,
  `id_lowongan` int DEFAULT NULL,
  `tanggal_melamar` date DEFAULT NULL,
  `status_lamaran` enum('Lolos','Gagal','Diproses') DEFAULT 'Diproses'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `t_lamaran`
--

INSERT INTO `t_lamaran` (`id_lamaran`, `id_kandidat`, `id_lowongan`, `tanggal_melamar`, `status_lamaran`) VALUES
(1, 1, 1, '2026-05-01', 'Lolos'),
(2, 2, 2, '2026-05-02', 'Lolos'),
(3, 3, 3, '2026-05-03', 'Gagal'),
(4, 4, 4, '2026-05-05', 'Lolos'),
(5, 5, 5, '2026-05-07', 'Gagal'),
(6, 6, 6, '2026-05-10', 'Lolos'),
(7, 7, 7, '2026-05-12', 'Lolos'),
(8, 8, 8, '2026-05-14', 'Gagal'),
(9, 9, 9, '2026-05-15', 'Lolos'),
(10, 10, 10, '2026-05-18', 'Lolos'),
(11, 11, 11, '2026-05-20', 'Gagal'),
(12, 12, 12, '2026-05-21', 'Lolos'),
(13, 13, 13, '2026-05-22', 'Lolos'),
(14, 14, 14, '2026-05-25', 'Gagal');

-- --------------------------------------------------------

--
-- Table structure for table `t_offering`
--

CREATE TABLE `t_offering` (
  `id_offering` int NOT NULL,
  `id_lamaran` int DEFAULT NULL,
  `tanggal_bergabung` date DEFAULT NULL,
  `status_offering` enum('Lolos','Gagal','Diproses') DEFAULT 'Diproses'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `t_offering`
--

INSERT INTO `t_offering` (`id_offering`, `id_lamaran`, `tanggal_bergabung`, `status_offering`) VALUES
(1, 1, '2026-07-01', 'Lolos'),
(2, 2, '2026-07-01', 'Lolos'),
(3, 3, NULL, 'Gagal'),
(4, 4, '2026-07-15', 'Lolos'),
(5, 5, NULL, 'Gagal'),
(6, 6, '2026-08-01', 'Lolos'),
(7, 7, '2026-07-15', 'Lolos'),
(8, 8, NULL, 'Gagal'),
(9, 9, '2026-08-01', 'Lolos'),
(10, 10, '2026-08-15', 'Lolos'),
(11, 11, NULL, 'Gagal'),
(12, 12, '2026-07-20', 'Lolos'),
(13, 13, '2026-08-05', 'Gagal'),
(14, 14, NULL, 'Gagal');

-- --------------------------------------------------------

--
-- Table structure for table `t_proses_seleksi`
--

CREATE TABLE `t_proses_seleksi` (
  `id_proses` int NOT NULL,
  `id_lamaran` int DEFAULT NULL,
  `id_tahapan` int DEFAULT NULL,
  `id_rekruter` int DEFAULT NULL,
  `tanggal_proses` datetime DEFAULT NULL,
  `catatan_rekruter` text,
  `status_proses` enum('Lolos','Gagal','Diproses') DEFAULT 'Diproses'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `t_proses_seleksi`
--

INSERT INTO `t_proses_seleksi` (`id_proses`, `id_lamaran`, `id_tahapan`, `id_rekruter`, `tanggal_proses`, `catatan_rekruter`, `status_proses`) VALUES
(1, 1, 1, 2, '2026-05-05 10:00:00', 'CV sangat relevan dengan kebutuhan tech stack.', 'Lolos'),
(2, 2, 1, 2, '2026-05-06 11:30:00', 'Portofolio UI/UX dan web apps bagus.', 'Lolos'),
(3, 3, 2, 1, '2026-05-08 09:00:00', 'Kandidat kurang komunikasi yang asertif saat interview.', 'Gagal'),
(4, 4, 3, 3, '2026-05-10 13:00:00', 'Hasil tes kepribadian sesuai standar akuntan.', 'Lolos'),
(5, 5, 2, 4, '2026-05-12 14:00:00', 'Ekspektasi gaji terlalu tinggi di luar budget.', 'Gagal'),
(6, 6, 5, 5, '2026-05-15 10:00:00', 'User sangat suka dengan pengalaman sales sebelumnya.', 'Lolos'),
(7, 7, 4, 6, '2026-05-18 15:30:00', 'Memiliki pemahaman alur distribusi operasional yang solid.', 'Lolos'),
(8, 8, 4, 2, '2026-05-20 09:30:00', 'Hasil technical test untuk desain kurang rapi.', 'Gagal'),
(9, 9, 6, 7, '2026-05-22 13:00:00', 'Aktif dan solutif selama Focus Group Discussion.', 'Lolos'),
(10, 10, 2, 8, '2026-05-24 11:00:00', 'Pemahaman hukum korporat sangat baik.', 'Lolos'),
(11, 11, 2, 9, '2026-05-26 14:45:00', 'Kurang fasih dalam bahasa Inggris dasar.', 'Gagal'),
(12, 12, 1, 10, '2026-05-28 10:15:00', 'Pengalaman mencari vendor internasional cukup baik.', 'Lolos'),
(13, 13, 4, 11, '2026-05-30 08:30:00', 'Score automation testing tools sempurna.', 'Lolos'),
(14, 14, 1, 12, '2026-06-01 13:00:00', 'Pengalaman kerja tidak linear dengan kualifikasi PR.', 'Gagal');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_analitik_lowongan`
-- (See below for the actual view)
--
CREATE TABLE `v_analitik_lowongan` (
`departemen` varchar(100)
,`posisi` varchar(100)
,`total_pelamar` bigint
,`lolos_seleksi` decimal(23,0)
,`gugur_seleksi` decimal(23,0)
,`berhasil_join` decimal(23,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_beban_rekruter`
-- (See below for the actual view)
--
CREATE TABLE `v_beban_rekruter` (
`nama_rekruter` varchar(100)
,`jabatan` varchar(100)
,`total_proses_ditangani` bigint
,`jumlah_diloloskan` decimal(23,0)
,`jumlah_digagalkan` decimal(23,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_kandidat_gagal_per_lowongan`
-- (See below for the actual view)
--
CREATE TABLE `v_kandidat_gagal_per_lowongan` (
`posisi` varchar(100)
,`departemen` varchar(100)
,`nama_kandidat` varchar(100)
,`email` varchar(100)
,`tanggal_melamar` date
,`status_lamaran` enum('Lolos','Gagal','Diproses')
,`catatan_gagal_terakhir` mediumtext
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_kandidat_lolos_per_lowongan`
-- (See below for the actual view)
--
CREATE TABLE `v_kandidat_lolos_per_lowongan` (
`posisi` varchar(100)
,`departemen` varchar(100)
,`nama_kandidat` varchar(100)
,`email` varchar(100)
,`nomor_telepon` varchar(15)
,`tanggal_melamar` date
,`status_lamaran` enum('Lolos','Gagal','Diproses')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_lamaran_gagal`
-- (See below for the actual view)
--
CREATE TABLE `v_lamaran_gagal` (
`id_lamaran` int
,`nama_kandidat` varchar(100)
,`departemen` varchar(100)
,`posisi` varchar(100)
,`tanggal_melamar` date
,`status_lamaran` enum('Lolos','Gagal','Diproses')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_lamaran_lolos`
-- (See below for the actual view)
--
CREATE TABLE `v_lamaran_lolos` (
`id_lamaran` int
,`nama_kandidat` varchar(100)
,`departemen` varchar(100)
,`posisi` varchar(100)
,`tanggal_melamar` date
,`status_lamaran` enum('Lolos','Gagal','Diproses')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_lowongan_ramai_peminat`
-- (See below for the actual view)
--
CREATE TABLE `v_lowongan_ramai_peminat` (
`departemen` varchar(100)
,`posisi` varchar(100)
,`total_pelamar` bigint
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_lowongan_sepi_peminat`
-- (See below for the actual view)
--
CREATE TABLE `v_lowongan_sepi_peminat` (
`departemen` varchar(100)
,`posisi` varchar(100)
,`total_pelamar` bigint
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_offering_ditolak`
-- (See below for the actual view)
--
CREATE TABLE `v_offering_ditolak` (
`id_lamaran` int
,`nama_kandidat` varchar(100)
,`posisi` varchar(100)
,`departemen` varchar(100)
,`tanggal_bergabung` date
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_offering_gagal`
-- (See below for the actual view)
--
CREATE TABLE `v_offering_gagal` (
`id_offering` int
,`nama_kandidat` varchar(100)
,`departemen` varchar(100)
,`posisi` varchar(100)
,`status_offering` enum('Lolos','Gagal','Diproses')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_offering_lolos`
-- (See below for the actual view)
--
CREATE TABLE `v_offering_lolos` (
`id_offering` int
,`nama_kandidat` varchar(100)
,`departemen` varchar(100)
,`posisi` varchar(100)
,`tanggal_bergabung` date
,`status_offering` enum('Lolos','Gagal','Diproses')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_proses_seleksi_gagal`
-- (See below for the actual view)
--
CREATE TABLE `v_proses_seleksi_gagal` (
`id_proses` int
,`nama_kandidat` varchar(100)
,`posisi` varchar(100)
,`tahapan` varchar(100)
,`pic_rekruter` varchar(100)
,`tanggal_proses` datetime
,`status_proses` enum('Lolos','Gagal','Diproses')
,`catatan_rekruter` text
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_proses_seleksi_lolos`
-- (See below for the actual view)
--
CREATE TABLE `v_proses_seleksi_lolos` (
`id_proses` int
,`nama_kandidat` varchar(100)
,`posisi` varchar(100)
,`tahapan` varchar(100)
,`pic_rekruter` varchar(100)
,`tanggal_proses` datetime
,`status_proses` enum('Lolos','Gagal','Diproses')
,`catatan_rekruter` text
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_ringkasan_lamaran`
-- (See below for the actual view)
--
CREATE TABLE `v_ringkasan_lamaran` (
`id_lamaran` int
,`nama_kandidat` varchar(100)
,`email` varchar(100)
,`nomor_telepon` varchar(15)
,`departemen` varchar(100)
,`nama_posisi` varchar(100)
,`tanggal_melamar` date
,`status_lamaran` enum('Lolos','Gagal','Diproses')
,`status_offering` enum('Lolos','Gagal','Diproses')
,`tanggal_bergabung` date
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_riwayat_seleksi`
-- (See below for the actual view)
--
CREATE TABLE `v_riwayat_seleksi` (
`id_proses` int
,`nama_kandidat` varchar(100)
,`nama_posisi` varchar(100)
,`tahapan_seleksi` varchar(100)
,`pic_rekruter` varchar(100)
,`tanggal_proses` datetime
,`status_proses` enum('Lolos','Gagal','Diproses')
,`catatan_rekruter` text
);

-- --------------------------------------------------------

--
-- Structure for view `v_analitik_lowongan`
--
DROP TABLE IF EXISTS `v_analitik_lowongan`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_analitik_lowongan`  AS SELECT `md`.`nama_dept` AS `departemen`, `ml`.`nama_posisi` AS `posisi`, count(`tl`.`id_lamaran`) AS `total_pelamar`, sum((case when (`tl`.`status_lamaran` = 'Lolos') then 1 else 0 end)) AS `lolos_seleksi`, sum((case when (`tl`.`status_lamaran` = 'Gagal') then 1 else 0 end)) AS `gugur_seleksi`, sum((case when (`tof`.`status_offering` = 'Lolos') then 1 else 0 end)) AS `berhasil_join` FROM (((`m_lowongan` `ml` join `m_departemen` `md` on((`ml`.`id_dept` = `md`.`id_dept`))) left join `t_lamaran` `tl` on((`ml`.`id_lowongan` = `tl`.`id_lowongan`))) left join `t_offering` `tof` on((`tl`.`id_lamaran` = `tof`.`id_lamaran`))) GROUP BY `md`.`nama_dept`, `ml`.`nama_posisi``nama_posisi`  ;

-- --------------------------------------------------------

--
-- Structure for view `v_beban_rekruter`
--
DROP TABLE IF EXISTS `v_beban_rekruter`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_beban_rekruter`  AS SELECT `mr`.`nama_rekruter` AS `nama_rekruter`, `mr`.`jabatan` AS `jabatan`, count(`tps`.`id_proses`) AS `total_proses_ditangani`, sum((case when (`tps`.`status_proses` = 'Lolos') then 1 else 0 end)) AS `jumlah_diloloskan`, sum((case when (`tps`.`status_proses` = 'Gagal') then 1 else 0 end)) AS `jumlah_digagalkan` FROM (`m_rekruter` `mr` left join `t_proses_seleksi` `tps` on((`mr`.`id_rekruter` = `tps`.`id_rekruter`))) GROUP BY `mr`.`id_rekruter`, `mr`.`nama_rekruter`, `mr`.`jabatan``jabatan`  ;

-- --------------------------------------------------------

--
-- Structure for view `v_kandidat_gagal_per_lowongan`
--
DROP TABLE IF EXISTS `v_kandidat_gagal_per_lowongan`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_kandidat_gagal_per_lowongan`  AS SELECT `ml`.`nama_posisi` AS `posisi`, `md`.`nama_dept` AS `departemen`, `mk`.`nama_lengkap` AS `nama_kandidat`, `mk`.`email` AS `email`, `tl`.`tanggal_melamar` AS `tanggal_melamar`, `tl`.`status_lamaran` AS `status_lamaran`, (select `tps`.`catatan_rekruter` from `t_proses_seleksi` `tps` where (`tps`.`id_lamaran` = `tl`.`id_lamaran`) order by `tps`.`tanggal_proses` desc limit 1) AS `catatan_gagal_terakhir` FROM (((`t_lamaran` `tl` join `m_kandidat` `mk` on((`tl`.`id_kandidat` = `mk`.`id_kandidat`))) join `m_lowongan` `ml` on((`tl`.`id_lowongan` = `ml`.`id_lowongan`))) join `m_departemen` `md` on((`ml`.`id_dept` = `md`.`id_dept`))) WHERE (`tl`.`status_lamaran` = 'Gagal')  ;

-- --------------------------------------------------------

--
-- Structure for view `v_kandidat_lolos_per_lowongan`
--
DROP TABLE IF EXISTS `v_kandidat_lolos_per_lowongan`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_kandidat_lolos_per_lowongan`  AS SELECT `ml`.`nama_posisi` AS `posisi`, `md`.`nama_dept` AS `departemen`, `mk`.`nama_lengkap` AS `nama_kandidat`, `mk`.`email` AS `email`, `mk`.`nomor_telepon` AS `nomor_telepon`, `tl`.`tanggal_melamar` AS `tanggal_melamar`, `tl`.`status_lamaran` AS `status_lamaran` FROM (((`t_lamaran` `tl` join `m_kandidat` `mk` on((`tl`.`id_kandidat` = `mk`.`id_kandidat`))) join `m_lowongan` `ml` on((`tl`.`id_lowongan` = `ml`.`id_lowongan`))) join `m_departemen` `md` on((`ml`.`id_dept` = `md`.`id_dept`))) WHERE (`tl`.`status_lamaran` = 'Lolos')  ;

-- --------------------------------------------------------

--
-- Structure for view `v_lamaran_gagal`
--
DROP TABLE IF EXISTS `v_lamaran_gagal`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_lamaran_gagal`  AS SELECT `tl`.`id_lamaran` AS `id_lamaran`, `mk`.`nama_lengkap` AS `nama_kandidat`, `md`.`nama_dept` AS `departemen`, `ml`.`nama_posisi` AS `posisi`, `tl`.`tanggal_melamar` AS `tanggal_melamar`, `tl`.`status_lamaran` AS `status_lamaran` FROM (((`t_lamaran` `tl` join `m_kandidat` `mk` on((`tl`.`id_kandidat` = `mk`.`id_kandidat`))) join `m_lowongan` `ml` on((`tl`.`id_lowongan` = `ml`.`id_lowongan`))) join `m_departemen` `md` on((`ml`.`id_dept` = `md`.`id_dept`))) WHERE (`tl`.`status_lamaran` = 'Gagal')  ;

-- --------------------------------------------------------

--
-- Structure for view `v_lamaran_lolos`
--
DROP TABLE IF EXISTS `v_lamaran_lolos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_lamaran_lolos`  AS SELECT `tl`.`id_lamaran` AS `id_lamaran`, `mk`.`nama_lengkap` AS `nama_kandidat`, `md`.`nama_dept` AS `departemen`, `ml`.`nama_posisi` AS `posisi`, `tl`.`tanggal_melamar` AS `tanggal_melamar`, `tl`.`status_lamaran` AS `status_lamaran` FROM (((`t_lamaran` `tl` join `m_kandidat` `mk` on((`tl`.`id_kandidat` = `mk`.`id_kandidat`))) join `m_lowongan` `ml` on((`tl`.`id_lowongan` = `ml`.`id_lowongan`))) join `m_departemen` `md` on((`ml`.`id_dept` = `md`.`id_dept`))) WHERE (`tl`.`status_lamaran` = 'Lolos')  ;

-- --------------------------------------------------------

--
-- Structure for view `v_lowongan_ramai_peminat`
--
DROP TABLE IF EXISTS `v_lowongan_ramai_peminat`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_lowongan_ramai_peminat`  AS SELECT `md`.`nama_dept` AS `departemen`, `ml`.`nama_posisi` AS `posisi`, count(`tl`.`id_lamaran`) AS `total_pelamar` FROM ((`m_lowongan` `ml` join `m_departemen` `md` on((`ml`.`id_dept` = `md`.`id_dept`))) left join `t_lamaran` `tl` on((`ml`.`id_lowongan` = `tl`.`id_lowongan`))) GROUP BY `ml`.`id_lowongan`, `md`.`nama_dept`, `ml`.`nama_posisi` ORDER BY `total_pelamar` AS `DESCdesc` ASC  ;

-- --------------------------------------------------------

--
-- Structure for view `v_lowongan_sepi_peminat`
--
DROP TABLE IF EXISTS `v_lowongan_sepi_peminat`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_lowongan_sepi_peminat`  AS SELECT `md`.`nama_dept` AS `departemen`, `ml`.`nama_posisi` AS `posisi`, count(`tl`.`id_lamaran`) AS `total_pelamar` FROM ((`m_lowongan` `ml` join `m_departemen` `md` on((`ml`.`id_dept` = `md`.`id_dept`))) left join `t_lamaran` `tl` on((`ml`.`id_lowongan` = `tl`.`id_lowongan`))) GROUP BY `ml`.`id_lowongan`, `md`.`nama_dept`, `ml`.`nama_posisi` ORDER BY `total_pelamar` ASC  ;

-- --------------------------------------------------------

--
-- Structure for view `v_offering_ditolak`
--
DROP TABLE IF EXISTS `v_offering_ditolak`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_offering_ditolak`  AS SELECT `tl`.`id_lamaran` AS `id_lamaran`, `mk`.`nama_lengkap` AS `nama_kandidat`, `ml`.`nama_posisi` AS `posisi`, `md`.`nama_dept` AS `departemen`, `tof`.`tanggal_bergabung` AS `tanggal_bergabung` FROM ((((`t_offering` `tof` join `t_lamaran` `tl` on((`tof`.`id_lamaran` = `tl`.`id_lamaran`))) join `m_kandidat` `mk` on((`tl`.`id_kandidat` = `mk`.`id_kandidat`))) join `m_lowongan` `ml` on((`tl`.`id_lowongan` = `ml`.`id_lowongan`))) join `m_departemen` `md` on((`ml`.`id_dept` = `md`.`id_dept`))) WHERE ((`tof`.`status_offering` = 'Gagal') AND (`tl`.`status_lamaran` = 'Lolos'))  ;

-- --------------------------------------------------------

--
-- Structure for view `v_offering_gagal`
--
DROP TABLE IF EXISTS `v_offering_gagal`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_offering_gagal`  AS SELECT `tof`.`id_offering` AS `id_offering`, `mk`.`nama_lengkap` AS `nama_kandidat`, `md`.`nama_dept` AS `departemen`, `ml`.`nama_posisi` AS `posisi`, `tof`.`status_offering` AS `status_offering` FROM ((((`t_offering` `tof` join `t_lamaran` `tl` on((`tof`.`id_lamaran` = `tl`.`id_lamaran`))) join `m_kandidat` `mk` on((`tl`.`id_kandidat` = `mk`.`id_kandidat`))) join `m_lowongan` `ml` on((`tl`.`id_lowongan` = `ml`.`id_lowongan`))) join `m_departemen` `md` on((`ml`.`id_dept` = `md`.`id_dept`))) WHERE (`tof`.`status_offering` = 'Gagal')  ;

-- --------------------------------------------------------

--
-- Structure for view `v_offering_lolos`
--
DROP TABLE IF EXISTS `v_offering_lolos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_offering_lolos`  AS SELECT `tof`.`id_offering` AS `id_offering`, `mk`.`nama_lengkap` AS `nama_kandidat`, `md`.`nama_dept` AS `departemen`, `ml`.`nama_posisi` AS `posisi`, `tof`.`tanggal_bergabung` AS `tanggal_bergabung`, `tof`.`status_offering` AS `status_offering` FROM ((((`t_offering` `tof` join `t_lamaran` `tl` on((`tof`.`id_lamaran` = `tl`.`id_lamaran`))) join `m_kandidat` `mk` on((`tl`.`id_kandidat` = `mk`.`id_kandidat`))) join `m_lowongan` `ml` on((`tl`.`id_lowongan` = `ml`.`id_lowongan`))) join `m_departemen` `md` on((`ml`.`id_dept` = `md`.`id_dept`))) WHERE (`tof`.`status_offering` = 'Lolos')  ;

-- --------------------------------------------------------

--
-- Structure for view `v_proses_seleksi_gagal`
--
DROP TABLE IF EXISTS `v_proses_seleksi_gagal`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_proses_seleksi_gagal`  AS SELECT `tps`.`id_proses` AS `id_proses`, `mk`.`nama_lengkap` AS `nama_kandidat`, `ml`.`nama_posisi` AS `posisi`, `mt`.`nama_tahapan` AS `tahapan`, `mr`.`nama_rekruter` AS `pic_rekruter`, `tps`.`tanggal_proses` AS `tanggal_proses`, `tps`.`status_proses` AS `status_proses`, `tps`.`catatan_rekruter` AS `catatan_rekruter` FROM (((((`t_proses_seleksi` `tps` join `t_lamaran` `tl` on((`tps`.`id_lamaran` = `tl`.`id_lamaran`))) join `m_kandidat` `mk` on((`tl`.`id_kandidat` = `mk`.`id_kandidat`))) join `m_lowongan` `ml` on((`tl`.`id_lowongan` = `ml`.`id_lowongan`))) join `m_tahapan` `mt` on((`tps`.`id_tahapan` = `mt`.`id_tahapan`))) left join `m_rekruter` `mr` on((`tps`.`id_rekruter` = `mr`.`id_rekruter`))) WHERE (`tps`.`status_proses` = 'Gagal')  ;

-- --------------------------------------------------------

--
-- Structure for view `v_proses_seleksi_lolos`
--
DROP TABLE IF EXISTS `v_proses_seleksi_lolos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_proses_seleksi_lolos`  AS SELECT `tps`.`id_proses` AS `id_proses`, `mk`.`nama_lengkap` AS `nama_kandidat`, `ml`.`nama_posisi` AS `posisi`, `mt`.`nama_tahapan` AS `tahapan`, `mr`.`nama_rekruter` AS `pic_rekruter`, `tps`.`tanggal_proses` AS `tanggal_proses`, `tps`.`status_proses` AS `status_proses`, `tps`.`catatan_rekruter` AS `catatan_rekruter` FROM (((((`t_proses_seleksi` `tps` join `t_lamaran` `tl` on((`tps`.`id_lamaran` = `tl`.`id_lamaran`))) join `m_kandidat` `mk` on((`tl`.`id_kandidat` = `mk`.`id_kandidat`))) join `m_lowongan` `ml` on((`tl`.`id_lowongan` = `ml`.`id_lowongan`))) join `m_tahapan` `mt` on((`tps`.`id_tahapan` = `mt`.`id_tahapan`))) left join `m_rekruter` `mr` on((`tps`.`id_rekruter` = `mr`.`id_rekruter`))) WHERE (`tps`.`status_proses` = 'Lolos')  ;

-- --------------------------------------------------------

--
-- Structure for view `v_ringkasan_lamaran`
--
DROP TABLE IF EXISTS `v_ringkasan_lamaran`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_ringkasan_lamaran`  AS SELECT `tl`.`id_lamaran` AS `id_lamaran`, `mk`.`nama_lengkap` AS `nama_kandidat`, `mk`.`email` AS `email`, `mk`.`nomor_telepon` AS `nomor_telepon`, `md`.`nama_dept` AS `departemen`, `ml`.`nama_posisi` AS `nama_posisi`, `tl`.`tanggal_melamar` AS `tanggal_melamar`, `tl`.`status_lamaran` AS `status_lamaran`, `to_off`.`status_offering` AS `status_offering`, `to_off`.`tanggal_bergabung` AS `tanggal_bergabung` FROM ((((`t_lamaran` `tl` join `m_kandidat` `mk` on((`tl`.`id_kandidat` = `mk`.`id_kandidat`))) join `m_lowongan` `ml` on((`tl`.`id_lowongan` = `ml`.`id_lowongan`))) join `m_departemen` `md` on((`ml`.`id_dept` = `md`.`id_dept`))) left join `t_offering` `to_off` on((`tl`.`id_lamaran` = `to_off`.`id_lamaran`)))  ;

-- --------------------------------------------------------

--
-- Structure for view `v_riwayat_seleksi`
--
DROP TABLE IF EXISTS `v_riwayat_seleksi`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_riwayat_seleksi`  AS SELECT `tps`.`id_proses` AS `id_proses`, `mk`.`nama_lengkap` AS `nama_kandidat`, `ml`.`nama_posisi` AS `nama_posisi`, `mt`.`nama_tahapan` AS `tahapan_seleksi`, `mr`.`nama_rekruter` AS `pic_rekruter`, `tps`.`tanggal_proses` AS `tanggal_proses`, `tps`.`status_proses` AS `status_proses`, `tps`.`catatan_rekruter` AS `catatan_rekruter` FROM (((((`t_proses_seleksi` `tps` join `t_lamaran` `tl` on((`tps`.`id_lamaran` = `tl`.`id_lamaran`))) join `m_kandidat` `mk` on((`tl`.`id_kandidat` = `mk`.`id_kandidat`))) join `m_lowongan` `ml` on((`tl`.`id_lowongan` = `ml`.`id_lowongan`))) join `m_tahapan` `mt` on((`tps`.`id_tahapan` = `mt`.`id_tahapan`))) left join `m_rekruter` `mr` on((`tps`.`id_rekruter` = `mr`.`id_rekruter`)))  ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `m_alur_lowongan`
--
ALTER TABLE `m_alur_lowongan`
  ADD PRIMARY KEY (`id_alur`),
  ADD KEY `id_lowongan` (`id_lowongan`),
  ADD KEY `id_tahapan` (`id_tahapan`);

--
-- Indexes for table `m_departemen`
--
ALTER TABLE `m_departemen`
  ADD PRIMARY KEY (`id_dept`);

--
-- Indexes for table `m_kandidat`
--
ALTER TABLE `m_kandidat`
  ADD PRIMARY KEY (`id_kandidat`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `m_lowongan`
--
ALTER TABLE `m_lowongan`
  ADD PRIMARY KEY (`id_lowongan`),
  ADD KEY `id_dept` (`id_dept`);

--
-- Indexes for table `m_rekruter`
--
ALTER TABLE `m_rekruter`
  ADD PRIMARY KEY (`id_rekruter`),
  ADD UNIQUE KEY `email_rekruter` (`email_rekruter`);

--
-- Indexes for table `m_tahapan`
--
ALTER TABLE `m_tahapan`
  ADD PRIMARY KEY (`id_tahapan`);

--
-- Indexes for table `t_lamaran`
--
ALTER TABLE `t_lamaran`
  ADD PRIMARY KEY (`id_lamaran`),
  ADD KEY `id_kandidat` (`id_kandidat`),
  ADD KEY `id_lowongan` (`id_lowongan`);

--
-- Indexes for table `t_offering`
--
ALTER TABLE `t_offering`
  ADD PRIMARY KEY (`id_offering`),
  ADD KEY `id_lamaran` (`id_lamaran`);

--
-- Indexes for table `t_proses_seleksi`
--
ALTER TABLE `t_proses_seleksi`
  ADD PRIMARY KEY (`id_proses`),
  ADD KEY `id_lamaran` (`id_lamaran`),
  ADD KEY `id_tahapan` (`id_tahapan`),
  ADD KEY `id_rekruter` (`id_rekruter`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `m_alur_lowongan`
--
ALTER TABLE `m_alur_lowongan`
  MODIFY `id_alur` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `m_departemen`
--
ALTER TABLE `m_departemen`
  MODIFY `id_dept` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `m_kandidat`
--
ALTER TABLE `m_kandidat`
  MODIFY `id_kandidat` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `m_lowongan`
--
ALTER TABLE `m_lowongan`
  MODIFY `id_lowongan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `m_rekruter`
--
ALTER TABLE `m_rekruter`
  MODIFY `id_rekruter` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `m_tahapan`
--
ALTER TABLE `m_tahapan`
  MODIFY `id_tahapan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `t_lamaran`
--
ALTER TABLE `t_lamaran`
  MODIFY `id_lamaran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `t_offering`
--
ALTER TABLE `t_offering`
  MODIFY `id_offering` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `t_proses_seleksi`
--
ALTER TABLE `t_proses_seleksi`
  MODIFY `id_proses` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `m_alur_lowongan`
--
ALTER TABLE `m_alur_lowongan`
  ADD CONSTRAINT `m_alur_lowongan_ibfk_1` FOREIGN KEY (`id_lowongan`) REFERENCES `m_lowongan` (`id_lowongan`) ON DELETE CASCADE,
  ADD CONSTRAINT `m_alur_lowongan_ibfk_2` FOREIGN KEY (`id_tahapan`) REFERENCES `m_tahapan` (`id_tahapan`) ON DELETE RESTRICT;

--
-- Constraints for table `m_lowongan`
--
ALTER TABLE `m_lowongan`
  ADD CONSTRAINT `m_lowongan_ibfk_1` FOREIGN KEY (`id_dept`) REFERENCES `m_departemen` (`id_dept`) ON DELETE RESTRICT;

--
-- Constraints for table `t_lamaran`
--
ALTER TABLE `t_lamaran`
  ADD CONSTRAINT `t_lamaran_ibfk_1` FOREIGN KEY (`id_kandidat`) REFERENCES `m_kandidat` (`id_kandidat`) ON DELETE RESTRICT,
  ADD CONSTRAINT `t_lamaran_ibfk_2` FOREIGN KEY (`id_lowongan`) REFERENCES `m_lowongan` (`id_lowongan`) ON DELETE RESTRICT;

--
-- Constraints for table `t_offering`
--
ALTER TABLE `t_offering`
  ADD CONSTRAINT `t_offering_ibfk_1` FOREIGN KEY (`id_lamaran`) REFERENCES `t_lamaran` (`id_lamaran`) ON DELETE CASCADE;

--
-- Constraints for table `t_proses_seleksi`
--
ALTER TABLE `t_proses_seleksi`
  ADD CONSTRAINT `t_proses_seleksi_ibfk_1` FOREIGN KEY (`id_lamaran`) REFERENCES `t_lamaran` (`id_lamaran`) ON DELETE CASCADE,
  ADD CONSTRAINT `t_proses_seleksi_ibfk_2` FOREIGN KEY (`id_tahapan`) REFERENCES `m_tahapan` (`id_tahapan`) ON DELETE RESTRICT,
  ADD CONSTRAINT `t_proses_seleksi_ibfk_3` FOREIGN KEY (`id_rekruter`) REFERENCES `m_rekruter` (`id_rekruter`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
