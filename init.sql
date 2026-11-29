USE webdb;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS tips;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS notices;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category VARCHAR(30) NOT NULL,
    sub_type VARCHAR(50) NOT NULL,
    brand VARCHAR(50) NOT NULL,
    name VARCHAR(120) NOT NULL,
    price VARCHAR(30) DEFAULT NULL,
    is_minor TINYINT(1) NOT NULL DEFAULT 0,
    minor_issue VARCHAR(255) DEFAULT NULL,
    user_count INT NOT NULL DEFAULT 1,
    image_url VARCHAR(255) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    author VARCHAR(50) NOT NULL DEFAULT '익명사용자',
    usage_period VARCHAR(30) NOT NULL,
    pros TEXT NOT NULL,
    cons TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reviews_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE tips (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category VARCHAR(30) NOT NULL,
    badge_label VARCHAR(60) NOT NULL,
    cost_label VARCHAR(40) NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    checklist TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE notices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    notice_type VARCHAR(20) NOT NULL DEFAULT '안내',
    title VARCHAR(200) NOT NULL,
    content TEXT,
    created_at DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO products (id, category, sub_type, brand, name, price, is_minor, minor_issue, user_count, image_url) VALUES
(1, '마우스', '게이밍', 'LOGITECH', 'G PRO X SUPERLIGHT 2', '189,000원', 0, NULL, 128, 'https://images.unsplash.com/photo-1527814050087-3793815479db?auto=format&fit=crop&w=400&q=80'),
(2, '마우스', '게이밍', 'ENDGAME GEAR', 'OP1we 유무선 게이밍 마우스', '119,000원', 1, '정발 물량이 적어 A/S 대기가 길고 클릭압이 다소 무거운 편', 19, NULL),
(3, '마우스', '버티컬/인체공학', 'LOGITECH', 'LIFT VERTICAL 인체공학 무선', '79,000원', 0, NULL, 42, NULL),
(4, '키보드', '자석축', 'WOOTING', '60HE', '260,000원', 0, NULL, 91, 'https://images.unsplash.com/photo-1595225476474-87563907a212?auto=format&fit=crop&w=400&q=80'),
(5, '키보드', '자석축', 'ATK', 'ATK68 자석축 게이밍 키보드', '105,000원', 1, '웹 드라이버 한글 번역이 어색하고 스태빌 철심 소음 편차 존재', 14, NULL),
(6, '키보드', '기계식', 'LEOPOLD', 'FC750RBT 저소음적축', '165,000원', 0, NULL, 63, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?auto=format&fit=crop&w=400&q=80'),
(7, '헤드셋', '작업용', 'SONY', 'MDR-7506 스튜디오 헤드셋', '139,000원', 0, NULL, 52, 'https://images.unsplash.com/photo-1599669454699-248893623440?auto=format&fit=crop&w=400&q=80'),
(8, '헤드셋', '작업용', 'AUDIO-TECHNICA', 'ATH-M40x 모니터링 헤드폰', '145,000원', 1, '정수리 장력이 강한 편이라 안경 착용 시 2시간 이상 압박감', 11, NULL),
(9, '이어폰', '음감용', 'TANGZU', '상관완아 (Waner S.G) 유선 IEM', '29,000원', 1, '기본 케이블이 1.2m로 짧아 데스크톱 본체 연결 시 연장선 필수', 23, NULL),
(10, '마이크', '게이밍/디스코드', 'FIFINE', 'AM8 다이나믹 USB/XLR 마이크', '78,000원', 1, '입과 10cm 이상 멀어지면 수음량이 급감해 마이크 암 필수', 17, NULL);

INSERT INTO reviews (product_id, author, usage_period, pros, cons) VALUES
(3, '코딩하는직장인', '1년 이상', '손목이 자연스럽게 세워져서 하루 종일 코딩과 문서 작업을 해도 손목 통증이 거의 없습니다. 클릭 소음도 매우 조용합니다.', '폴링레이트가 낮고 무게 중심이 높아 FPS 게임용으로는 전혀 맞지 않으며, 손이 큰 남성에게는 크기가 다소 작게 느껴집니다.'),
(4, '발로란트유저', '6개월', '래피드 트리거 반응 속도가 압도적이고, 별도 프로그램 설치 없이 웹 브라우저에서 바로 키 감도를 조절할 수 있어 편리합니다.', '기본 플라스틱 하우징이라 타건음이 가볍고 통울림이 조금 느껴지며, 60% 배열이라 방향키가 없어 일반 문서 작업 시 불편합니다.'),
(10, '디스코드방장', '4개월', '다이나믹 마이크라 기계식 키보드 타건음이나 주변 선풍기 소음을 잘 걸러내 주어 디스코드 음성 채팅용으로 가성비가 뛰어납니다.', '입과 마이크 거리가 10cm 이상 멀어지면 목소리가 급격히 작아지므로 기본 스탠드 대신 마이크 암(거치대)을 따로 사야 편합니다.');

INSERT INTO tips (category, badge_label, cost_label, title, description, checklist) VALUES
('이어폰', '이어폰 (IEM) · 케이블 관리', '추가비용 1~2만 원대', '1.2m 짧은 기본선 해결 및 노이즈 잡기', '대부분의 유선 이어폰은 스마트폰 기준인 1.2m 케이블이 들어있어 데스크톱 본체 후면에 꽂으면 선이 팽팽해지거나 화이트 노이즈가 들릴 수 있습니다.', '책상 위 USB 허브나 꼬다리 DAC(CX31993 등)를 연결해 거리 확보\n2m 이상 8심/16심 커스텀 케이블(0.78 2핀 / MMCX 규격 확인) 교체\n사용 후 케이블을 8자로 말아 파우치에 보관해야 단선 방지'),
('커스텀 키보드', '커스텀 키보드 · 케이블 & 타건', '관리 난이도 중', '자석축·커스텀 키보드 전력 부족 및 철심 소음 관리', 'LED가 화려한 자석축·커스텀 키보드는 일반 USB 허브나 긴 항공 케이블을 사용할 때 전력 부족으로 키 씹힘이나 연결 끊김이 발생할 수 있습니다.', '고폴링레이트·자석축 모델은 메인보드 후면 USB 포트에 직결 권장\n스페이스바·엔터키 철심 소리가 나면 주사기 윤활제(크라이톡스)로 간이 보강\n키캡 사이 먼지는 주 1회 에어 블로어로 불어내야 스위치 접점 불량 예방'),
('헤드셋', '헤드셋 · 내구성 & 선 정리', '소모품 교체 주기 1년', '이어패드 가루 날림 방지 및 꼬임 없는 거치법', '인조가죽(프로틴 가죽) 이어패드는 땀과 유분에 약해 1년 전후로 표면이 벗겨지며, 유선 헤드셋은 의자 바퀴에 선이 밟혀 단선되는 경우가 많습니다.', '사용 직후 마른 극세사 천으로 이어패드의 땀·유분기 닦아내기\n여름철에는 통기성이 좋은 쿨링 젤이나 벨루어 소재 호환 패드로 교체\n책상 하단 부착형 헤드셋 걸이와 케이블 클립으로 선 처짐 방지'),
('마이크', '마이크 · 세팅 & 거치', '추가비용 2~3만 원대', '키보드 소리 안 들어가게 하는 마이크 거리와 Gain 세팅', '다이나믹 마이크는 책상 위 기본 스탠드로 쓰면 키보드 진동이 그대로 전달되고, 입과 거리가 멀어져 목소리가 작게 들립니다.', '관절형 마이크 암(거치대)을 사용해 입에서 주먹 1개(7~10cm) 거리 유지\n윈도우 마이크 볼륨(Gain)은 70~80%로 낮추고 입을 가까이 대는 것이 핵심\nXLR·USB 케이블은 전원선과 떨어뜨려 배선해야 웅웅거리는 험 노이즈 차단');

INSERT INTO notices (notice_type, title, content, created_at) VALUES
('중요', '[필독] 실사용자 리뷰 작성 기준 및 허위 후기 제한 안내', '직접 구매하거나 장기간 사용한 주변기기의 장점과 단점을 균형 있게 작성해 주세요.', '2026-11-29'),
('안내', '비주류·마이너 제품 등록 시 모델명 표기 방법 안내', '해외 직구 제품이나 마이너 브랜드 모델은 영문 정식 모델명을 함께 기입해 주시면 검색이 쉬워집니다.', '2026-11-28');USE webdb;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS tips;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS notices;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category VARCHAR(30) NOT NULL,
    sub_type VARCHAR(50) NOT NULL,
    brand VARCHAR(50) NOT NULL,
    name VARCHAR(120) NOT NULL,
    price VARCHAR(30) DEFAULT NULL,
    is_minor TINYINT(1) NOT NULL DEFAULT 0,
    minor_issue VARCHAR(255) DEFAULT NULL,
    user_count INT NOT NULL DEFAULT 1,
    image_url VARCHAR(255) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    author VARCHAR(50) NOT NULL DEFAULT '익명사용자',
    usage_period VARCHAR(30) NOT NULL,
    pros TEXT NOT NULL,
    cons TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reviews_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE tips (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category VARCHAR(30) NOT NULL,
    badge_label VARCHAR(60) NOT NULL,
    cost_label VARCHAR(40) NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    checklist TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE notices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    notice_type VARCHAR(20) NOT NULL DEFAULT '안내',
    title VARCHAR(200) NOT NULL,
    content TEXT,
    created_at DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO products (id, category, sub_type, brand, name, price, is_minor, minor_issue, user_count, image_url) VALUES
(1, '마우스', '게이밍', 'LOGITECH', 'G PRO X SUPERLIGHT 2', '189,000원', 0, NULL, 128, 'https://images.unsplash.com/photo-1527814050087-3793815479db?auto=format&fit=crop&w=400&q=80'),
(2, '마우스', '게이밍', 'ENDGAME GEAR', 'OP1we 유무선 게이밍 마우스', '119,000원', 1, '정발 물량이 적어 A/S 대기가 길고 클릭압이 다소 무거운 편', 19, NULL),
(3, '마우스', '버티컬/인체공학', 'LOGITECH', 'LIFT VERTICAL 인체공학 무선', '79,000원', 0, NULL, 42, NULL),
(4, '키보드', '자석축', 'WOOTING', '60HE', '260,000원', 0, NULL, 91, 'https://images.unsplash.com/photo-1595225476474-87563907a212?auto=format&fit=crop&w=400&q=80'),
(5, '키보드', '자석축', 'ATK', 'ATK68 자석축 게이밍 키보드', '105,000원', 1, '웹 드라이버 한글 번역이 어색하고 스태빌 철심 소음 편차 존재', 14, NULL),
(6, '키보드', '기계식', 'LEOPOLD', 'FC750RBT 저소음적축', '165,000원', 0, NULL, 63, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?auto=format&fit=crop&w=400&q=80'),
(7, '헤드셋', '작업용', 'SONY', 'MDR-7506 스튜디오 헤드셋', '139,000원', 0, NULL, 52, 'https://images.unsplash.com/photo-1599669454699-248893623440?auto=format&fit=crop&w=400&q=80'),
(8, '헤드셋', '작업용', 'AUDIO-TECHNICA', 'ATH-M40x 모니터링 헤드폰', '145,000원', 1, '정수리 장력이 강한 편이라 안경 착용 시 2시간 이상 압박감', 11, NULL),
(9, '이어폰', '음감용', 'TANGZU', '상관완아 (Waner S.G) 유선 IEM', '29,000원', 1, '기본 케이블이 1.2m로 짧아 데스크톱 본체 연결 시 연장선 필수', 23, NULL),
(10, '마이크', '게이밍/디스코드', 'FIFINE', 'AM8 다이나믹 USB/XLR 마이크', '78,000원', 1, '입과 10cm 이상 멀어지면 수음량이 급감해 마이크 암 필수', 17, NULL);

INSERT INTO reviews (product_id, author, usage_period, pros, cons) VALUES
(3, '코딩하는직장인', '1년 이상', '손목이 자연스럽게 세워져서 하루 종일 코딩과 문서 작업을 해도 손목 통증이 거의 없습니다. 클릭 소음도 매우 조용합니다.', '폴링레이트가 낮고 무게 중심이 높아 FPS 게임용으로는 전혀 맞지 않으며, 손이 큰 남성에게는 크기가 다소 작게 느껴집니다.'),
(4, '발로란트유저', '6개월', '래피드 트리거 반응 속도가 압도적이고, 별도 프로그램 설치 없이 웹 브라우저에서 바로 키 감도를 조절할 수 있어 편리합니다.', '기본 플라스틱 하우징이라 타건음이 가볍고 통울림이 조금 느껴지며, 60% 배열이라 방향키가 없어 일반 문서 작업 시 불편합니다.'),
(10, '디스코드방장', '4개월', '다이나믹 마이크라 기계식 키보드 타건음이나 주변 선풍기 소음을 잘 걸러내 주어 디스코드 음성 채팅용으로 가성비가 뛰어납니다.', '입과 마이크 거리가 10cm 이상 멀어지면 목소리가 급격히 작아지므로 기본 스탠드 대신 마이크 암(거치대)을 따로 사야 편합니다.');

INSERT INTO tips (category, badge_label, cost_label, title, description, checklist) VALUES
('이어폰', '이어폰 (IEM) · 케이블 관리', '추가비용 1~2만 원대', '1.2m 짧은 기본선 해결 및 노이즈 잡기', '대부분의 유선 이어폰은 스마트폰 기준인 1.2m 케이블이 들어있어 데스크톱 본체 후면에 꽂으면 선이 팽팽해지거나 화이트 노이즈가 들릴 수 있습니다.', '책상 위 USB 허브나 꼬다리 DAC(CX31993 등)를 연결해 거리 확보\n2m 이상 8심/16심 커스텀 케이블(0.78 2핀 / MMCX 규격 확인) 교체\n사용 후 케이블을 8자로 말아 파우치에 보관해야 단선 방지'),
('커스텀 키보드', '커스텀 키보드 · 케이블 & 타건', '관리 난이도 중', '자석축·커스텀 키보드 전력 부족 및 철심 소음 관리', 'LED가 화려한 자석축·커스텀 키보드는 일반 USB 허브나 긴 항공 케이블을 사용할 때 전력 부족으로 키 씹힘이나 연결 끊김이 발생할 수 있습니다.', '고폴링레이트·자석축 모델은 메인보드 후면 USB 포트에 직결 권장\n스페이스바·엔터키 철심 소리가 나면 주사기 윤활제(크라이톡스)로 간이 보강\n키캡 사이 먼지는 주 1회 에어 블로어로 불어내야 스위치 접점 불량 예방'),
('헤드셋', '헤드셋 · 내구성 & 선 정리', '소모품 교체 주기 1년', '이어패드 가루 날림 방지 및 꼬임 없는 거치법', '인조가죽(프로틴 가죽) 이어패드는 땀과 유분에 약해 1년 전후로 표면이 벗겨지며, 유선 헤드셋은 의자 바퀴에 선이 밟혀 단선되는 경우가 많습니다.', '사용 직후 마른 극세사 천으로 이어패드의 땀·유분기 닦아내기\n여름철에는 통기성이 좋은 쿨링 젤이나 벨루어 소재 호환 패드로 교체\n책상 하단 부착형 헤드셋 걸이와 케이블 클립으로 선 처짐 방지'),
('마이크', '마이크 · 세팅 & 거치', '추가비용 2~3만 원대', '키보드 소리 안 들어가게 하는 마이크 거리와 Gain 세팅', '다이나믹 마이크는 책상 위 기본 스탠드로 쓰면 키보드 진동이 그대로 전달되고, 입과 거리가 멀어져 목소리가 작게 들립니다.', '관절형 마이크 암(거치대)을 사용해 입에서 주먹 1개(7~10cm) 거리 유지\n윈도우 마이크 볼륨(Gain)은 70~80%로 낮추고 입을 가까이 대는 것이 핵심\nXLR·USB 케이블은 전원선과 떨어뜨려 배선해야 웅웅거리는 험 노이즈 차단');

INSERT INTO notices (notice_type, title, content, created_at) VALUES
('중요', '[필독] 실사용자 리뷰 작성 기준 및 허위 후기 제한 안내', '직접 구매하거나 장기간 사용한 주변기기의 장점과 단점을 균형 있게 작성해 주세요.', '2026-11-29'),
('안내', '비주류·마이너 제품 등록 시 모델명 표기 방법 안내', '해외 직구 제품이나 마이너 브랜드 모델은 영문 정식 모델명을 함께 기입해 주시면 검색이 쉬워집니다.', '2026-11-28');
