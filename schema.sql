CREATE TABLE IF NOT EXISTS users (
	user_id SERIAL PRIMARY KEY,
	username VARCHAR(50) not null UNIQUE,
	password VARCHAR(255)  not null
	);  

CREATE TABLE IF NOT EXISTS paket (
	paket_id SERIAL PRIMARY KEY,
	paket_name VARCHAR(25) NOT NULL,
	price DECIMAL(12,0) NOT NULL,
	max_accounts SMALLINT NOT NULL,
	no_ads BOOLEAN NOT NULL,
	max_resolution VARCHAR(10) NOT NULL,
	downloadable BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS movies (
	movie_id SERIAL PRIMARY KEY,
	movie_name VARCHAR(50) NOT NULL,
	movie_detail TEXT,
	rating DECIMAL(3,2),
	duration_minutes SMALLINT NOT NULL,
	total_episodes SMALLINT NOT NULL,
	image_potrait TEXT NOT NULL,
	image_landscape TEXT NOT NULL,
	short_video_url TEXT NOT NULL,
	full_video_url TEXT NOT NULL,
	is_new_episode BOOLEAN NOT NULL,
	is_top_10 BOOLEAN NOT NULL,
	added_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS genres (
	genre_id SERIAL PRIMARY KEY,
	genre_name VARCHAR(25) NOT NULL
);

CREATE TABLE IF NOT EXISTS subscribers (
	id_subscriber SERIAL PRIMARY KEY,
	user_id INT NOT NULL UNIQUE REFERENCES users(user_id) ON DELETE CASCADE,
	paket_id INT NOT NULL REFERENCES paket(paket_id) ON DELETE CASCADE,
	start_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	end_date TIMESTAMP NOT NULL
);

CREATE TABLE IF NOT EXISTS movie_genres (
	genre_id INT NOT NULL REFERENCES genres(genre_id) ON DELETE CASCADE,
	movie_id INT NOT NULL REFERENCES movies(movie_id) ON DELETE CASCADE,
	PRIMARY KEY (genre_id, movie_id)
);

CREATE TABLE IF NOT EXISTS movie_episodes (
	episode_id SERIAL PRIMARY KEY,
	movie_id INT NOT NULL REFERENCES movies(movie_id) ON DELETE CASCADE,
	episode_number SMALLINT NOT NULL CHECK (episode_number > 0),
	episode_title VARCHAR(255) NOT NULL 
);

CREATE TABLE IF NOT EXISTS melanjutkan_movies(
	continue_movie_id SERIAL PRIMARY KEY,
	user_id INT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
	movie_id INT NOT NULL REFERENCES movies(movie_id) ON DELETE CASCADE,
	episode_id INT REFERENCES movie_episodes(episode_id) ON DELETE CASCADE,
	last_position SMALLINT NOT NULL CHECK ( last_position >= 0),
	is_finished BOOLEAN NOT NULL DEFAULT FALSE,
	updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	UNIQUE (user_id, movie_id, episode_id)
);

CREATE TABLE IF NOT EXISTS daftar_saya (
	daftar_saya_id SERIAL PRIMARY KEY,
	user_id INT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
	movie_id INT NOT NULL REFERENCES movies(movie_id) ON DELETE CASCADE,
	added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	UNIQUE (user_id, movie_id)
);

CREATE TABLE IF NOT EXISTS orders (
	order_id SERIAL PRIMARY KEY,
	user_id INT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
	paket_id INT NOT NULL REFERENCES paket(paket_id),
	total_price DECIMAL(12,0) NOT NULL CHECK ( total_price >= 0),
	status_order VARCHAR(20) NOT NULL DEFAULT 'PENDING',
	create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS pembayaran (
	payment_id SERIAL PRIMARY KEY,
	order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE RESTRICT,
	payment_method VARCHAR(255) NOT NULL,
	voucher_code VARCHAR(255),
	subtotal DECIMAL(12,0) NOT NULL,
	admin_fee DECIMAL(12,0) NOT NULL,
	total_price DECIMAL(12,0) NOT NULL,
	payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, password) VALUES 
	('Nana', 'nana123456'),
	('Cici', 'cici123456'),
	('Nono', 'nono123456');

INSERT INTO paket (paket_name, price, max_accounts, no_ads, max_resolution, downloadable) VALUES
    ('Individual', 49990, 1, TRUE, '720p', TRUE),
    ('Berdua', 79990, 2, TRUE, '1080p', TRUE),
    ('Keluarga', 159990, 7, TRUE, '4K', TRUE);

INSERT INTO genres (genre_name) VALUES
    ('Aksi'),
    ('Anak-anak'),
    ('Anime'),
    ('Britania'),
    ('Drama'),
    ('Fantasi Ilmiah & Fantasi'),
    ('Kejahatan'),
    ('KDrama'),
    ('Komedi'),
    ('Petualangan'),
    ('Perang'),
    ('Romantis'),
    ('Sains & Alam'),
    ('Thriller');

INSERT INTO movies (movie_name, movie_detail, rating, duration_minutes, total_episodes, image_potrait, image_landscape, short_video_url, full_video_url, is_new_episode, is_top_10, added_at) VALUES
    ('Don''t Look Up', 'Dua astronom tingkat rendah menemukan komet raksasa yang meluncur menuju Bumi dan diprediksi akan memusnahkan umat manusia dalam enam bulan. Mereka melakukan tur media besar-besaran untuk memperingatkan dunia, namun harus menghadapi kenyataan pahit bahwa pemerintah, media, dan masyarakat justru acuh dan terlalu sibuk dengan urusan politik serta tren media sosial.', 4.5, 138, 1, '/images/dontlookup2.png', '/images/dontlookup1.png', 'https://www.youtube.com/watch?v=SL9aJcqrtnw&pp=ygUVZG9uJ3QgbG9vayB1cCB0cmFpbGVy0gcJCQQLAYcqIYzv', 'youtube.com/watch?v=1eYdz96wa9k&list=PLl37e3RMubrZPgdgbPcvPYLTVqQxbOsJw', FALSE, FALSE, '2021-12-10'),
    ('The Batman', 'Di tahun keduanya sebagai pemburu kejahatan bertopeng di Kota Gotham, Bruce Wayne bertindak sebagai detektif yang menyelidiki serangkaian pembunuhan berantai terhadap para pejabat elite. Melalui petunjuk teka-teki rumit yang ditinggalkan oleh sang pembunuh bernama The Riddler, Batman justru mengungkap jaringan korupsi besar yang mengakar di Gotham dan ternyata berkaitan erat dengan masa lalu keluarganya sendiri.', 4.6, 176, 1, '/images/batman2.png', '/images/batman1.png', 'https://www.youtube.com/watch?v=mqqft2x_Aa4&pp=ygUSdGhlIGJhdG1hbiB0cmFpbGVy', 'https://www.youtube.com/watch?v=mqqft2x_Aa4&pp=ygUSdGhlIGJhdG1hbiB0cmFpbGVy', FALSE, FALSE, '2022-03-02'),
    ('Blue Lock', 'Setelah kegagalan tragis Timnas Jepang di Piala Dunia 2018, Asosiasi Sepak Bola Jepang meluncurkan proyek eksperimental radikal bernama "Blue Lock". Proyek penjara khusus ini mengumpulkan 300 penyerang muda berbakat dari seluruh sekolah di Jepang untuk dilatih secara ekstrem, demi melahirkan satu striker tunggal yang paling egois dan mematikan di dunia.', 4.6, 24, 13, '/images/bluelock2.png', '/images/bluelock1.png', 'https://www.youtube.com/watch?v=p2QriyWhK00&pp=ygURYmx1ZSBsb2NrIHRyYWlsZXI%3D', 'https://www.youtube.com/watch?v=l4NiLn3LIoM&pp=ygUJYmx1ZSBsb2Nr0gcJCQQLAYcqIYzv', FALSE, FALSE, '2023-10-06'),
    ('A Man Called Otto', 'Otto Anderson (Tom Hanks) adalah seorang pria lansia pemarah dan perfeksionis yang kehilangan semangat hidup setelah istrinya meninggal dunia. Ia berulang kali mencoba mengakhiri hidupnya, namun rencananya selalu gagal karena terus diganggu oleh kehadiran tetangga baru yang sangat ramah dan ceria bernama Marisol. Hubungan tidak terduga ini perlahan mengubah cara pandang Otto terhadap kehidupan di sisa usianya', 4.4, 126, 1, '/images/otto2.png', '/images/otto1.png', 'https://www.youtube.com/watch?v=eFYUX9l-m5I', 'https://www.youtube.com/watch?v=eFYUX9l-m5I', FALSE, TRUE, '2023-01-13'),
    ('Suzume', 'Suzume Iwato adalah seorang gadis SMA berusia 17 tahun yang tinggal di kota tenang wilayah Kyushu. Pertemuannya dengan seorang pemuda misterius bernama Souta Munakata—yang sedang mencari sebuah pintu kuno—membawa Suzume ke area reruntuhan di tengah gunung. Setelah tidak sengaja membuka pintu lapuk tersebut, pintu-pintu serupa di seluruh penjuru Jepang mulai terbuka satu per satu dan melepaskan makhluk perusak yang memicu bencana alam. Perjalanan epik Suzume untuk mengunci kembali pintu-pintu tersebut demi menyelamatkan dunia pun dimulai', 4.5, 122, 1, '/images/suzume2.png', '/images/suzume1.png', 'https://www.youtube.com/watch?v=67EGk4kZRRs', 'https://www.youtube.com/watch?v=67EGk4kZRRs', TRUE, FALSE, '2023-03-08'),
    ('Jurassic World', '22 tahun setelah kegagalan proyek Jurassic Park, sebuah pulau bernama Isla Nublar kini sukses mengoperasikan taman hiburan dinosaurus skala penuh yang megah bernama Jurassic World. Demi mendongkrak jumlah pengunjung yang mulai bosan, para ilmuwan laboratorium menciptakan spesies hibrida rekayasa genetika baru yang sangat cerdas dan agresif bernama Indominus rex.', 4.5, 124, 1, '/images/jurassic2.png', '/images/jurassic1.png', 'https://www.youtube.com/watch?v=jan5CFWs9ic', 'https://www.youtube.com/watch?v=jan5CFWs9ic', TRUE, FALSE, '2025-06-15'),
    ('Sonic', 'Sonic adalah seekor landak antropomorfik biru dari luar angkasa yang memiliki kemampuan berlari dengan kecepatan supersonik. Setelah terpaksa bersembunyi di Bumi (tepatnya di kota kecil Green Hills, Montana), Sonic secara tidak sengaja memicu pemadaman listrik massal akibat energi kekuatannya.', 4.5, 99, 1, 'images/sonic2.png', 'images/sonic1.png', 'https://www.youtube.com/watch?v=J0JID1K6Kt4', 'https://www.youtube.com/watch?v=J0JID1K6Kt4', FALSE, FALSE, '2020-02-26'),
    ('All Of Us', 'Sebuah SMA pinggiran kota bernama SMA Hyosan menjadi titik nol dari merebaknya wabah virus zombie yang mematikan. Tanpa adanya bantuan dari luar, makanan, maupun jaringan komunikasi, para murid yang terperangkap di dalam gedung sekolah harus menggunakan barang-barang di sekitar mereka untuk bertahan hidup.', 4.5, 62, 12, '/images/allofus2.png', '/images/allofus1.png', 'https://www.youtube.com/watch?v=xVN-y9OaSag', 'https://www.youtube.com/watch?v=xVN-y9OaSag', TRUE, FALSE, '2022-01-28'),
    ('Big Hero 6', 'Hiro Hamada adalah seorang remaja jenius robotika berusia 14 tahun yang tinggal di kota futuristik San Fransokyo. Setelah kakak laki-lakinya, Tadashi, tewas dalam sebuah tragedi kebakaran laboratorium misterius, Hiro mewarisi Baymax, sebuah robot balon perawat kesehatan ciptaan kakaknya.', 4.5, 102, 1, '/images/bighero2.png', '/images/bighero1.png', 'https://www.youtube.com/watch?v=z3biFxZIJOQ', 'https://www.youtube.com/watch?v=z3biFxZIJOQ', FALSE, TRUE, '2014-11-07'),
    ('The Tomorrow War', 'Dunia digemparkan oleh kedatangan sekelompok penjelajah waktu dari tahun 2051 yang membawa pesan darurat: umat manusia berada di ambang kepunahan akibat kalah dalam perang global melawan spesies alien kejam bernama White Spikes.', 4.5, 138, 1, '/images/thetomorrowwar2.png', '/images/thetomorrowwar1.png', 'https://www.youtube.com/watch?v=QPistcpGB8o', 'https://www.youtube.com/watch?v=QPistcpGB8o', FALSE, TRUE, '2021-07-02'),
    ('Quantumania', 'Scott Lang (Ant-Man) dan Hope van Dyne (The Wasp) hidup bahagia setelah peristiwa besar melawan Thanos', 4.5, 124, 1, '/images/Quantumania2.png', '/images/Quantumania1.png', 'https://www.youtube.com/watch?v=5WfTEZJnv_8', 'https://www.youtube.com/watch?v=5WfTEZJnv_8', FALSE, TRUE, '2023-02-15'),
    ('Guardians of the Galaxy', 'Pasukan Guardians kini menetap di Knowhere untuk membangun kembali wilayah tersebut.', 4.5, 150, 1, '/images/GuardiansGalaxy2.png', '/images/GuardiansGalaxy1.png', 'https://www.youtube.com/watch?v=JqcncLPi9zw', 'https://www.youtube.com/watch?v=JqcncLPi9zw', FALSE, TRUE, '2023-05-03'),
    ('Little Mermaid', 'Ariel adalah seorang putri duyung muda berjiwa petualang sekaligus anak bungsu Raja Triton, penguasa lautan Atlantika. Terpikat oleh rasa ingin tahunya tentang dunia manusia, Ariel nekat membuat perjanjian berbahaya dengan penyihir laut jahat bernama Ursula. Ia menukarkan suara indahnya dengan sepasang kaki manusia agar bisa mendarat dan bertemu dengan Pangeran Eric, pangeran manusia yang pernah ia selamatkan dari badai laut.', 4.5, 135, 1, '/images/LittleMermaid2.png', '/images/LittleMermaid1.png', 'https://www.youtube.com/watch?v=O1dfTzpfXdo', 'https://www.youtube.com/watch?v=O1dfTzpfXdo', FALSE, TRUE, '2023-05-24'),
    ('Duty After School', 'Ketika makhluk asing berspesies bola misterius turun ke langit Bumi dan menyerang manusia, situasi menjadi tidak terkendali. Pemerintah terpaksa memobilisasi militer secara radikal dengan merekrut paksa para siswa kelas dua belas SMA. Diiming-imingi poin ekstra untuk ujian masuk universitas, para murid harus menukar buku pelajaran mereka dengan senjata api demi bertahan hidup melawan alien.', 4.5, 72, 10, '/images/dutyafterschool2.png', '/images/dutyafterschool1.png', 'https://www.youtube.com/watch?v=kZ5i8NyA4P4', 'https://www.youtube.com/watch?v=kZ5i8NyA4P4', TRUE, FALSE, '2023-03-31'),
    ('Missing (2023)', 'June Allen (Storm Reid) adalah seorang remaja era digital yang mendapati ibunya, Grace, mendadak hilang tanpa jejak saat sedang berlibur di Kolombia bersama pacar barunya. ', 4.5, 111, 1, '/images/missing2.png', '/images/missing1.png', 'https://www.youtube.com/watch?v=UFuDKFYaLjw', 'https://www.youtube.com/watch?v=UFuDKFYaLjw', FALSE, FALSE, '2023-02-22');

INSERT INTO "movie_genres" ("movie_id", "genre_id") VALUES
    (1, 5), (1, 6), (1, 8),
    (2, 1), (2, 5), (2, 7),
    (3, 1), (3, 5), (3, 10),
    (4, 5), (4, 6), (4, 12),
    (5, 1), (5, 5), (5, 10),
    (6, 1), (6, 5), (6, 10),
    (7, 1), (7, 5), (7, 10),
    (8, 1), (8, 5), (8, 10),
    (9, 1), (9, 5), (9, 10),
    (10, 1), (10, 5), (10, 10),
    (11, 1), (11, 5), (11, 10),
    (12, 1), (12, 5), (12, 10),
    (13, 1), (13, 5), (13, 10),
    (14, 1), (14, 5), (14, 10),
    (15, 1), (15, 5), (15, 10);  



