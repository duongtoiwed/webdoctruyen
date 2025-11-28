--
-- PostgreSQL database dump
--

\restrict eJ5ZfxHX02r6HaW4Jt94JUgvRl5nWyYFMD25igKh7o8UEyadyef7rYfh3q7HPmP

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2025-11-23 20:59:35

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 226 (class 1259 OID 16796)
-- Name: chapters; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chapters (
    id integer NOT NULL,
    comic_id integer NOT NULL,
    chapter_number numeric(10,2) NOT NULL,
    title character varying(255),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    content text
);


ALTER TABLE public.chapters OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16795)
-- Name: chapters_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.chapters_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.chapters_id_seq OWNER TO postgres;

--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 225
-- Name: chapters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.chapters_id_seq OWNED BY public.chapters.id;


--
-- TOC entry 229 (class 1259 OID 16835)
-- Name: comic_genres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comic_genres (
    comic_id integer NOT NULL,
    genre_id integer NOT NULL
);


ALTER TABLE public.comic_genres OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16697)
-- Name: comics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comics (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    cover_image character varying(500),
    latest_chapter character varying(100),
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    status character varying(50) DEFAULT 'published'::character varying NOT NULL,
    author character varying(255),
    description text,
    views integer DEFAULT 0,
    progress_status character varying(100) DEFAULT 'Đang Cập Nhật'::character varying
);


ALTER TABLE public.comics OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16696)
-- Name: comics_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comics_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.comics_id_seq OWNER TO postgres;

--
-- TOC entry 5079 (class 0 OID 0)
-- Dependencies: 219
-- Name: comics_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comics_id_seq OWNED BY public.comics.id;


--
-- TOC entry 228 (class 1259 OID 16812)
-- Name: comments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comments (
    id integer NOT NULL,
    user_id integer NOT NULL,
    comic_id integer NOT NULL,
    content text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.comments OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16811)
-- Name: comments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.comments_id_seq OWNER TO postgres;

--
-- TOC entry 5080 (class 0 OID 0)
-- Dependencies: 227
-- Name: comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comments_id_seq OWNED BY public.comments.id;


--
-- TOC entry 224 (class 1259 OID 16783)
-- Name: genres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genres (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text
);


ALTER TABLE public.genres OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16782)
-- Name: genres_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.genres_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.genres_id_seq OWNER TO postgres;

--
-- TOC entry 5081 (class 0 OID 0)
-- Dependencies: 223
-- Name: genres_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.genres_id_seq OWNED BY public.genres.id;


--
-- TOC entry 222 (class 1259 OID 16765)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(100) NOT NULL,
    email character varying(255) NOT NULL,
    password_hash character varying(255) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    full_name character varying(255),
    phone_number character varying(20),
    role character varying(50) DEFAULT 'user'::character varying NOT NULL,
    status character varying(50) DEFAULT 'active'::character varying NOT NULL,
    google_id character varying(255),
    avatar character varying(255)
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16764)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 5082 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4890 (class 2604 OID 16799)
-- Name: chapters id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chapters ALTER COLUMN id SET DEFAULT nextval('public.chapters_id_seq'::regclass);


--
-- TOC entry 4880 (class 2604 OID 16700)
-- Name: comics id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comics ALTER COLUMN id SET DEFAULT nextval('public.comics_id_seq'::regclass);


--
-- TOC entry 4892 (class 2604 OID 16815)
-- Name: comments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments ALTER COLUMN id SET DEFAULT nextval('public.comments_id_seq'::regclass);


--
-- TOC entry 4889 (class 2604 OID 16786)
-- Name: genres id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres ALTER COLUMN id SET DEFAULT nextval('public.genres_id_seq'::regclass);


--
-- TOC entry 4885 (class 2604 OID 16768)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 5069 (class 0 OID 16796)
-- Dependencies: 226
-- Data for Name: chapters; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.chapters (id, comic_id, chapter_number, title, created_at, content) VALUES (2, 4, 1.00, 'Giâc mộng của thần hủy diệt', '2025-11-17 20:31:10.611727+07', 'https://i.imgur.com/O2shpgS.jpg
https://i.imgur.com/KvEnvdf.jpg
https://i.imgur.com/i9oZol5.jpg
https://i.imgur.com/N1HEW5A.jpg
https://i.imgur.com/cfABD8w.jpg
https://i.imgur.com/GbOWsTO.jpg
https://i.imgur.com/axB9VMB.jpg
https://i.imgur.com/fZuPS6D.jpg
https://i.imgur.com/7WOTJwU.jpg
https://i.imgur.com/JPHMdXx.jpg
https://i.imgur.com/BBmdBoW.jpg
https://i.imgur.com/yLmC4IE.jpg
https://i.imgur.com/eDQzYFY.jpg
https://i.imgur.com/aOUvZD1.jpg

');
INSERT INTO public.chapters (id, comic_id, chapter_number, title, created_at, content) VALUES (3, 9, 1.00, 'Bị quái vật kí sinh ', '2025-11-18 16:28:17.546213+07', 'https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/yAGclAlDcq
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/xQGC3AVS9p
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/FW5OVEAcJ7
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/Rz5Ort4fUG
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/uAEmHIivlz
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/M65NG0T6YI
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/RWn27Pl2O5
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/3fBTpy1FGb
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/HFHSo4oluz
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/5utB4TGEY9
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/hijIdftHhs
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/JTN2XeZ2bg
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/RWXVyxa15a
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/WiCwFoeKwA
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/eUB3MpsvE5
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/DSWWfvfbJk
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/I7fcxlUfpU
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/rrCF42RZYd
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/EtdlBaBUZS
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/b4StToSY3N
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/wcgsfv6ERJ
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/ZWVxhL9AYY
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/UZaeIW8fA8
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/zKstj7DzBY
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/8Ancf6JpWm
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/KthypXiKHz
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/YxKzOcxDCp
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/NxxIy0gOSc
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/xGKsbAPx4L
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/Qkpu8MFLdh
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/9dPAzNeUp1
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/NgghOcmQ6O
https://cdn.truyennganhay.net/90htr/content/1269991/1952313/2025-06-02/U0XVJWNeMO
');
INSERT INTO public.chapters (id, comic_id, chapter_number, title, created_at, content) VALUES (10, 4, 2.00, 'Giao lưu với thần hủy diệt', '2025-11-22 09:13:40.69134+07', 'https://newwiki.s3-hcm-r2.s3cloud.vn/manga/dbsuper/2/0.jpg
https://newwiki.s3-hcm-r2.s3cloud.vn/manga/dbsuper/2/2.jpg
https://newwiki.s3-hcm-r2.s3cloud.vn/manga/dbsuper/2/3.jpg
https://newwiki.s3-hcm-r2.s3cloud.vn/manga/dbsuper/2/4.jpg');


--
-- TOC entry 5072 (class 0 OID 16835)
-- Dependencies: 229
-- Data for Name: comic_genres; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (13, 8);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (13, 7);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (6, 2);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (6, 8);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (7, 2);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (7, 8);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (7, 10);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (5, 1);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (5, 2);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (5, 8);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (3, 1);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (3, 2);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (11, 1);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (11, 2);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (11, 3);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (12, 6);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (12, 2);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (12, 4);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (12, 8);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (12, 12);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (11, 4);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (11, 12);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (4, 6);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (4, 1);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (4, 2);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (10, 2);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (10, 3);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (10, 7);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (10, 10);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (8, 1);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (8, 2);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (9, 1);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (9, 2);
INSERT INTO public.comic_genres (comic_id, genre_id) VALUES (9, 10);


--
-- TOC entry 5063 (class 0 OID 16697)
-- Dependencies: 220
-- Data for Name: comics; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.comics (id, title, cover_image, latest_chapter, updated_at, status, author, description, views, progress_status) VALUES (8, 'One punch man ', 'uploads/691ae28da1ce1-81NXSwvq5JL.jpg', 'Chapter 1', '2025-11-17 15:53:33.720132+07', 'published', 'Yusuke Murata', 'Một siêu anh hùng tên Saitama, người có khả năng đánh bại mọi đối thủ chỉ bằng một cú đấm, dẫn đến việc anh cảm thấy nhàm chán vì không có thử thách. Bộ truyện, bắt nguồn từ một webcomic của tác giả ONE, sau đó được làm lại bởi họa sĩ Murata Yusuke. Cốt truyện xoay quanh cuộc sống của Saitama, một siêu anh hùng độc hành và đệ tử của anh là người máy Genos, khi họ gia nhập Hiệp hội Anh hùng và tham gia vào các cuộc chiến chống lại quái vật, dù Saitama hiếm khi được công nhận đúng với sức mạnh của mình', 12, 'Đang Cập Nhật');
INSERT INTO public.comics (id, title, cover_image, latest_chapter, updated_at, status, author, description, views, progress_status) VALUES (12, 'Tôi thăng cấp một mình', 'uploads/691c35abdac0b-65d166e68621bb1a965cde24-solo-leveling-vol-8-comic-solo.jpg', 'Chapter 1', '2025-11-18 16:00:27.948971+07', 'published', 'Chugong', 'Một thế giới nơi con người phải chiến đấu với quái vật từ các hầm ngục bí ẩn xuất hiện khắp nơi. Câu chuyện tập trung vào nhân vật chính, Sung Jin-woo, người từng là thợ săn yếu nhất nhưng lại vô tình nhận được một hệ thống giống trò chơi cho phép anh ta tăng cấp và trở nên mạnh mẽ hơn bao giờ hết. ', 34, 'Đang Cập Nhật');
INSERT INTO public.comics (id, title, cover_image, latest_chapter, updated_at, status, author, description, views, progress_status) VALUES (11, 'Viral hit', 'uploads/691c344b005af-images.jpg', 'Chapter 1', '2025-11-18 15:54:35.050594+07', '0', 'Taejun Pak', 'Là một bộ truyện tranh Hàn Quốc (manhwa) và là một bộ anime chuyển thể, xoay quanh câu chuyện của Hobin Yoo, một nam sinh trung học bị bắt nạt trở thành hiện tượng mạng xã hội nhờ các trận chiến đường phố được quay lại và phát trực tiếp. Cốt truyện tập trung vào hành trình của anh ấy để cải thiện kỹ năng chiến đấu, kiếm tiền và đối mặt với thế giới khắc nghiệt của mạng xã hội. ', 17, 'Đang Cập Nhật');
INSERT INTO public.comics (id, title, cover_image, latest_chapter, updated_at, status, author, description, views, progress_status) VALUES (7, 'One piece ', 'uploads/68fdc25fd3e09-MV5BMTNjNGU4NTUtYmVjMy00YjRiLTkxMWUtNzZkMDNiYjZhNmViXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg', 'Chapter 1', '2025-10-26 13:40:31.940145+07', '0', 'Eiichiro Oda', 'Monkey D. Luffy và băng Mũ Rơm lên đường ra biển để tìm kho báu One Piece và trở thành Vua Hải Tặc. Hành trình đầy cảm xúc, đồng đội và những trận chiến hoành tráng.', 7, 'Đang Cập Nhật');
INSERT INTO public.comics (id, title, cover_image, latest_chapter, updated_at, status, author, description, views, progress_status) VALUES (4, 'Dragon Ball Super', 'uploads/691b2206140b1-Dragon_Ball_Super_Poster-1.jpg', 'Chapter 2', '2025-10-26 13:27:53.33906+07', '1', 'Toriyama Akira', 'Là manga tiếp theo của bộ Dragon Ball gốc, lấy bối cảnh sau khi nhân vật chính Goku đánh bại Majin Buu. Loạt phim tập trung vào những cuộc phiêu lưu mới của Goku và bạn bè khi họ đối mặt với các vị thần và đối thủ mạnh mẽ hơn, khám phá các vũ trụ song song và nâng cấp sức mạnh của mình lên những cấp độ mới. ', 88, 'Đang Cập Nhật');
INSERT INTO public.comics (id, title, cover_image, latest_chapter, updated_at, status, author, description, views, progress_status) VALUES (10, 'Học viện anh hùng', 'uploads/691c336b4077d-hoc-vien-sieu-anh-hung-tap-26_3e5ffeeb69b54aad8c33830f83313287_master.jpg', 'Chapter 1', '2025-11-18 15:50:51.315973+07', 'published', 'Horikoshi Kohei', 'Là một bộ truyện tranh và anime của Nhật Bản, xoay quanh một thế giới nơi 80% dân số có siêu năng lực gọi là "Quirk". Truyện theo chân Midoriya Izuku, một cậu bé không có Quirk nhưng luôn ao ước trở thành anh hùng, và hành trình cậu gia nhập Học viện Anh hùng để đào tạo thành một người hùng chuyên nghiệp sau khi được thần tượng của mình, All Might, ban tặng sức mạnh.', 14, 'Đang Cập Nhật');
INSERT INTO public.comics (id, title, cover_image, latest_chapter, updated_at, status, author, description, views, progress_status) VALUES (9, 'Kaiju số 8', 'uploads/691c30408d5ea-59c8c65bd8b0f8896d6808a5b3e273b3.jpg', 'Chapter 1', '2025-11-18 15:37:20.631636+07', '1', 'Naoya Matsumoto', 'Câu chuyện xoay quanh Kafka, một người đàn ông làm công việc vệ sinh, bị biến thành một quái vật do ăn phải một con kaiju. Anh phải học cách sử dụng sức mạnh mới của mình để thực hiện ước mơ gia nhập Lực lượng Phòng vệ', 32, 'Đang Cập Nhật');
INSERT INTO public.comics (id, title, cover_image, latest_chapter, updated_at, status, author, description, views, progress_status) VALUES (3, 'Ushio to tora', 'uploads/68fdc8efd2f37-ushio-and-tora.jpg', 'Chapter 1', '2025-10-26 13:27:53.33906+07', '0', 'Kazuhiro Fujita', 'Ushio vô tình giải phong ấn yêu quái Tora, rồi hai kẻ trái ngược nhau buộc phải hợp tác để chống lại những thế lực tà ác đe doạ nhân gian.', 11, 'Đang Cập Nhật');
INSERT INTO public.comics (id, title, cover_image, latest_chapter, updated_at, status, author, description, views, progress_status) VALUES (13, 'Chúa tể học đường', 'uploads/691c3735ac4fd-86795cbeffd247935275b70cd888d772.jpg', 'Chapter 1', '2025-11-18 16:07:01.759405+07', '1', 'Yongje Park', 'à một bộ truyện tranh và phim hoạt hình về một giải đấu võ thuật cấp trung học, nơi các võ sĩ trẻ tài năng chiến đấu để giành danh hiệu "Chúa tể học đường". Nhân vật chính là Jin Mo-ri, một học sinh trung học tự tin vào sức mạnh của mình, đã tham gia giải đấu này và gặp gỡ những đối thủ mạnh mẽ, mở ra một cuộc hành trình đầy kịch tính. ', 41, 'Đang Cập Nhật');
INSERT INTO public.comics (id, title, cover_image, latest_chapter, updated_at, status, author, description, views, progress_status) VALUES (6, 'Thanh Gươm Diệt Quỷ', 'uploads/68fdca0a4c814-2y10nd8w_660x946-thanhguomdietquy-kyvientran-demo_360_534.jpg', 'Chapter 1', '2025-10-26 13:27:53.33906+07', '0', 'Koyoharu Gotouge', 'Tanjiro gia nhập đội Diệt Quỷ để cứu em gái Nezuko – người bị biến thành quỷ. Câu chuyện cảm động, hình ảnh đẹp và các trận chiến mãn nhãn giữa con người và lũ quỷ.', 6, 'Đang Cập Nhật');
INSERT INTO public.comics (id, title, cover_image, latest_chapter, updated_at, status, author, description, views, progress_status) VALUES (5, 'Naruto ', 'uploads/68fdc97737631-MV5BZTNjOWI0ZTAtOGY1OS00ZGU0LWEyOWYtMjhkYjdlYmVjMDk2XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg', 'Chapter 1', '2025-10-26 13:27:53.33906+07', '0', 'Masashi Kishimoto', 'Naruto Uzumaki – cậu bé mang trong mình Cửu Vĩ Hồ Ly – quyết tâm trở thành Hokage mạnh nhất làng Lá. Truyện xoay quanh tình bạn, nỗ lực vượt lên số phận và những trận đấu ninja kinh điển.', 12, 'Đang Cập Nhật');


--
-- TOC entry 5071 (class 0 OID 16812)
-- Dependencies: 228
-- Data for Name: comments; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.comments (id, user_id, comic_id, content, created_at) VALUES (2, 2, 4, 'hay', '2025-11-20 16:50:34.828215+07');
INSERT INTO public.comments (id, user_id, comic_id, content, created_at) VALUES (3, 2, 12, 'hay', '2025-11-21 21:06:42.993291+07');
INSERT INTO public.comments (id, user_id, comic_id, content, created_at) VALUES (4, 10, 13, 'hay quá', '2025-11-23 11:07:31.492025+07');


--
-- TOC entry 5067 (class 0 OID 16783)
-- Dependencies: 224
-- Data for Name: genres; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.genres (id, name, description) VALUES (1, 'Hài', 'Hài hước');
INSERT INTO public.genres (id, name, description) VALUES (2, 'Hành Động', 'Đánh đấm');
INSERT INTO public.genres (id, name, description) VALUES (3, 'Học Đường', 'Nói về nhũng chuyện ở trường học');
INSERT INTO public.genres (id, name, description) VALUES (4, 'Manhwa', NULL);
INSERT INTO public.genres (id, name, description) VALUES (6, 'Fantasy', NULL);
INSERT INTO public.genres (id, name, description) VALUES (8, 'Phiêu Lưu', NULL);
INSERT INTO public.genres (id, name, description) VALUES (7, 'Siêu Anh Hùng', NULL);
INSERT INTO public.genres (id, name, description) VALUES (10, 'Viễn Tưởng', NULL);
INSERT INTO public.genres (id, name, description) VALUES (11, 'Ninja', NULL);
INSERT INTO public.genres (id, name, description) VALUES (12, 'Võ Thuật', NULL);


--
-- TOC entry 5065 (class 0 OID 16765)
-- Dependencies: 222
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users (id, username, email, password_hash, created_at, full_name, phone_number, role, status, google_id, avatar) VALUES (2, 'toanle', 'toan@gmail.com', '$2y$10$ECq/St.T.d6vorhpk5RRYO5LXkQ5h.RrurPU77A2CaMQJy1Spk/5O', '2025-11-17 16:40:19.837669+07', 'LeMinhToan', '0343333888', 'user', 'active', NULL, NULL);
INSERT INTO public.users (id, username, email, password_hash, created_at, full_name, phone_number, role, status, google_id, avatar) VALUES (4, 'han123', 'han@gmail.com', '$2y$10$u1AIE9NCJRpnAc4/pIRBtuX/szq6uenAw/rd1rnnczKk1mBcKfnsm', '2025-11-21 22:29:47.265378+07', 'duonghieuhan', '0231234444', 'user', 'banned', NULL, NULL);
INSERT INTO public.users (id, username, email, password_hash, created_at, full_name, phone_number, role, status, google_id, avatar) VALUES (1, 'toikoki123', 'toikoki4455@gmail.com', '$2y$10$nvszvN4ea9RSzq.zPWZfl.XUegsEhjrWIJThp4ZlKUzBmhq00VaDi', '2025-11-13 12:05:55.392766+07', 'DUONG LIEM TOI', '0343333862', 'admin', 'active', '114700751168454422896', 'https://lh3.googleusercontent.com/a/ACg8ocKiniL3oBjpz_71lK_DctW1mfLHI6OfPrGtgWPybdROyw9y9w=s96-c');
INSERT INTO public.users (id, username, email, password_hash, created_at, full_name, phone_number, role, status, google_id, avatar) VALUES (8, 'hieuhan9523_5996', 'hieuhan9523@gmail.com', '$2y$10$gmHDzet/hGEl1qbkJB43nerqoAoEEjEhe3rTk8O3YUeRQ1vp5nT9m', '2025-11-22 15:39:06.478449+07', 'Han Duong', NULL, 'user', 'active', '105090287591764867288', 'https://lh3.googleusercontent.com/a/ACg8ocLDVRJbfSCrxo1SHXUUOvQ0DBIbGu3oz5g31A4Af0x0eg_SznA=s96-c');
INSERT INTO public.users (id, username, email, password_hash, created_at, full_name, phone_number, role, status, google_id, avatar) VALUES (5, 'honghieu', 'hieu@gmail.com', '$2y$10$FcaUYoucy/DrIStnSmQI.uTxjKvwM15ctty.XjOv0Tp9n9rSOJHjm', '2025-11-22 08:06:57.260431+07', 'honghieu', '0123456789', 'user', 'banned', NULL, NULL);
INSERT INTO public.users (id, username, email, password_hash, created_at, full_name, phone_number, role, status, google_id, avatar) VALUES (3, 'han332', 'han332@gmail.com', '$2y$10$05fR6hnO2rYyK2UOPA3FpeJu/TkWyZFh7sR9z6AYVDd1uk3V.ur8O', '2025-11-18 18:14:08.998101+07', 'Duong Hieu Han', '0312333333', 'user', 'banned', NULL, NULL);
INSERT INTO public.users (id, username, email, password_hash, created_at, full_name, phone_number, role, status, google_id, avatar) VALUES (10, 'hieu123', 'hieuhong123@gmail.com', '$2y$10$dCiehXNOP/VSAcpxryu89ueN4iOagiD4rxQddfeKQT1QQb7tqaG9G', '2025-11-23 11:05:39.660772+07', 'HongHieu', '0123456789', 'user', 'banned', NULL, NULL);


--
-- TOC entry 5083 (class 0 OID 0)
-- Dependencies: 225
-- Name: chapters_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.chapters_id_seq', 10, true);


--
-- TOC entry 5084 (class 0 OID 0)
-- Dependencies: 219
-- Name: comics_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comics_id_seq', 14, true);


--
-- TOC entry 5085 (class 0 OID 0)
-- Dependencies: 227
-- Name: comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comments_id_seq', 4, true);


--
-- TOC entry 5086 (class 0 OID 0)
-- Dependencies: 223
-- Name: genres_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.genres_id_seq', 16, true);


--
-- TOC entry 5087 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 10, true);


--
-- TOC entry 4905 (class 2606 OID 16805)
-- Name: chapters chapters_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chapters
    ADD CONSTRAINT chapters_pkey PRIMARY KEY (id);


--
-- TOC entry 4909 (class 2606 OID 16841)
-- Name: comic_genres comic_genres_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comic_genres
    ADD CONSTRAINT comic_genres_pkey PRIMARY KEY (comic_id, genre_id);


--
-- TOC entry 4895 (class 2606 OID 16707)
-- Name: comics comics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comics
    ADD CONSTRAINT comics_pkey PRIMARY KEY (id);


--
-- TOC entry 4907 (class 2606 OID 16824)
-- Name: comments comments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_pkey PRIMARY KEY (id);


--
-- TOC entry 4901 (class 2606 OID 16794)
-- Name: genres genres_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_name_key UNIQUE (name);


--
-- TOC entry 4903 (class 2606 OID 16792)
-- Name: genres genres_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_pkey PRIMARY KEY (id);


--
-- TOC entry 4897 (class 2606 OID 16779)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4899 (class 2606 OID 16777)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4910 (class 2606 OID 16806)
-- Name: chapters fk_comic; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chapters
    ADD CONSTRAINT fk_comic FOREIGN KEY (comic_id) REFERENCES public.comics(id) ON DELETE CASCADE;


--
-- TOC entry 4911 (class 2606 OID 16830)
-- Name: comments fk_comic; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT fk_comic FOREIGN KEY (comic_id) REFERENCES public.comics(id) ON DELETE CASCADE;


--
-- TOC entry 4913 (class 2606 OID 16842)
-- Name: comic_genres fk_comic; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comic_genres
    ADD CONSTRAINT fk_comic FOREIGN KEY (comic_id) REFERENCES public.comics(id) ON DELETE CASCADE;


--
-- TOC entry 4914 (class 2606 OID 16847)
-- Name: comic_genres fk_genre; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comic_genres
    ADD CONSTRAINT fk_genre FOREIGN KEY (genre_id) REFERENCES public.genres(id) ON DELETE CASCADE;


--
-- TOC entry 4912 (class 2606 OID 16825)
-- Name: comments fk_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


-- Completed on 2025-11-23 20:59:35

--
-- PostgreSQL database dump complete
--

\unrestrict eJ5ZfxHX02r6HaW4Jt94JUgvRl5nWyYFMD25igKh7o8UEyadyef7rYfh3q7HPmP

