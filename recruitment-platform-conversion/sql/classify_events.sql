-- 팀 제출용 전처리 SQL에서 발췌한 2022년 이벤트 분류 조회문입니다.
-- 입력 테이블: log_2022 (MySQL). URL 패턴과 분류값은 팀 원본을 따릅니다.
SELECT 
    user_uuid, 
    timestamp, 
    method,
    URL,
    CASE 
        WHEN URL LIKE '%@user_id/bookmark ' THEN '사용자_프로필_페이지_북마크내역'
        WHEN URL LIKE '%@user_id/job_offer/sent' THEN '사용자_프로필_페이지_보낸제안'
        WHEN URL LIKE '%@user_id/notifications' AND URL NOT LIKE 'api/%' THEN '사용자_프로필_페이지_알림메뉴'
        WHEN URL LIKE 'api/comapnies/id/follow_button%' THEN '기업_페이지_기업팔로우버튼'
        WHEN URL LIKE 'api/companies/company_id%' THEN '기업_페이지_선택한 기업의 정보'
        WHEN URL LIKE 'api/companies/id ' THEN '기업_페이지_기업의_채용_공고_페이지'
        WHEN URL LIKE 'api/companies/id/bookmark%' THEN '기업_페이지_기업_북마크'
        WHEN URL LIKE 'api/companies/id/overview%' THEN '기업_페이지_기업 소개'
        WHEN URL LIKE 'api/companies/id/reference%' THEN '기업_페이지_기업_추천_버튼'
        WHEN URL LIKE 'api/jobs/job_title%' THEN '채용_페이지_채용_공고_상세_페이지'
        WHEN URL LIKE 'api/jobs/id/apply/step1%' THEN '채용_페이지_공고_지원_1단계'
        WHEN URL LIKE 'api/jobs/id/apply/step2%' THEN '채용_페이지_공고_지원_2단계'
        WHEN URL LIKE 'api/jobs/id/apply/step3%' THEN '채용_페이지_공고_지원_3단계'
        WHEN URL LIKE 'api/jobs/id/apply/step4%' THEN '채용_페이지_공고_지원_4단계'
        WHEN URL LIKE 'api/jobs/id/bookmark%' THEN '채용_페이지_공고_북마크'
		WHEN URL LIKE 'api/jobs/user_filter/id%' THEN '채용_페이지_채용_정보_검색_필터'
        WHEN URL LIKE 'api/search/language%' THEN '검색_내용_페이지_"언어"_검색'
        WHEN URL LIKE 'api/search/people/job_title%' THEN '검색_내용_페이지_"공고"_검색'
        WHEN URL LIKE 'api/search/people/major%' THEN '검색_내용_페이지_사람검색:_전공'
        WHEN URL LIKE 'api/search/people/schools%' THEN '검색_내용_페이지_사람검색:_학교'
        WHEN URL LIKE 'api/search/specialty%' THEN '검색_내용_페이지_검색:_활동_분야'
        WHEN URL LIKE 'api/search/tag%' THEN '검색_내용_페이지_검색:_산업'
        WHEN URL LIKE 'api/users/id/award/id %' THEN '유저_기본_이력서_작성_페이지_수상_내역_내용_작성'
        WHEN URL LIKE 'api/users/id/career/id%' THEN '유저_기본_이력서_작성_페이지_경력_내용_작성'
        WHEN URL LIKE 'api/users/id/certification%' THEN '유저_기본_이력서_작성_페이지_자격증_내용_작성'
        WHEN URL LIKE 'api/users/id/education/id%' THEN '유저_기본_이력서_작성_페이지_학력_내용_수정'
        WHEN URL LIKE 'api/users/id/image%' THEN '유저_기본_이력서_작성_페이지_유저_이미지_등록'
        WHEN URL LIKE 'api/users/notifications/mark_all_read%' THEN '알림함_페이지_알림함_내용_모두_읽기'
        WHEN URL LIKE 'api/users/notifications/mark_read%' THEN '알림함_페이지_알림_내용_읽기'
        WHEN URL LIKE 'api/verify/career/id%' THEN '검증_마크_페이지_경력 부분 검증 마크'
        WHEN URL LIKE 'api/verify/education/id%' THEN '검증_마크_페이지_학력 부분 검증 마크'
        WHEN URL LIKE 'api/verify/experience/id/form%' THEN '검증_마크_페이지_경험사항 검증 마크'
        WHEN URL LIKE '%signup/step3/done%' THEN '회원가입_페이지_회원가입 단계3 마치기'
    END AS log_category
FROM log_2022
HAVING log_category IS NOT NULL;
