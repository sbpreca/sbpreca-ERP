-- 선수금·선급금(분할 입출금)이 쓰일 발주 번호.
-- 연결해 두면 세금계산서는 발행월에 선수금만큼, 납품월에는 잔금만 있다고 보고
-- 부가세 탭·마감 매출세액/매입세액을 맞춘다. 비워 두면 예전처럼 계산한다.
-- Supabase SQL Editor에서 실행하세요.

alter table public.split_payments
  add column if not exists order_no text;

comment on column public.split_payments.order_no is '이 선수금·선급금을 쓰는 발주 번호 (orders.no)';
