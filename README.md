# 모모네 주말 - 블로그 브랜드 페이지

네이버 블로그 [blog.naver.com/drizzle2486](https://blog.naver.com/drizzle2486)의 협찬·광고 문의용 브랜드 페이지입니다.

- 정적 사이트 (index.html), Vercel 배포
- 문의 폼은 Supabase `inquiries` 테이블에 저장 (RLS: 익명 사용자는 insert만 가능)
- 테이블 생성 SQL: `supabase.sql`
- Supabase 연결 정보: `config.js`

문의 확인: Supabase 대시보드 > Table Editor > inquiries
