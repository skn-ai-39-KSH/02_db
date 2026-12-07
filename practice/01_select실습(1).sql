-- Q1
-- 상위 카테고리 코드가 null이 아닌 카테고리의 카테고리 코드와 카테고리명을 출력하세요. 
-- 단, 카테고리명을 기준으로 내림차순 정렬하여 출력하세요.

select category_code, category_name
from tbl_category
where ref_category_code is not null
order by category_name desc;

-- Q2.
-- 메뉴명에 '밥'이 포함되고, 가격이 20,000원 이상 30,000원 이하인 메뉴의 
-- 메뉴명과 가격을 출력하세요.

select menu_name, menu_price
from tbl_menu
where menu_name like '%밥%' and
      menu_price between 20000 and 30000;

-- Q3.
-- 가격이 10,000원 미만이거나, 메뉴명에 김치가 포함되는 메뉴의 모든 컬럼을 출력하세요.
-- 단, 가격을 기준으로 오름차순 정렬하고, 추가로 메뉴명을 기준으로 내림차순 정렬하여 출력하세요.

select *
from tbl_menu
where menu_price < 10000 or
      menu_name like '%김치%'
order by menu_price asc,
         menu_name desc;

-- Q4.
-- Q1에서 출력한 카테고리명 결과를 참고하여, 
-- 카테고리가 기타 (10), 쥬스(9), 커피(8)에 해당하지 않는 메뉴 중 
-- 메뉴 가격이 13,000원인 메뉴의 모든 컬럼을 출력하세요.
-- 단, 주문이 불가능한 상품은 출력하지 않습니다.

select *
from tbl_menu
where category_code not in(8,9,10) and
      menu_price = 13000 and
      orderable_status = 'Y';


-- Q5. 부서 미배정 직원
-- 부서코드가 `NULL`인 직원의 사원번호, 직원명, 부서코드를 조회하세요. 
-- 사원번호가 큰 순서로 정렬하세요.
use employeedb;

select EMP_NO, EMP_NAME, DEPT_CODE
from employee
where DEPT_CODE is null
order by EMP_NO desc;

-- Q6. 이름 첫 글자와 급여 범위
-- 직원명이 ‘전’으로 시작하고 급여가 2,000,000원 이상 4,000,000원 이하인 직원의 
-- 사원번호, 직원명, 급여를 조회하세요. 사원번호가 작은 순서로 정렬하세요.

select EMP_id, EMP_NAME, SALARY
from employee
where EMP_NAME like '전%' and
      SALARY between 2000000 and 4000000;

-- Q7. 급여 또는 부서 조건
-- 급여가 2,000,000원 이하이거나 부서코드가 `D8`인 직원의 
-- 사원번호, 직원명, 부서코드, 급여를 조회하세요. 
-- 급여가 낮은 순서로 정렬하고, 급여가 같으면 사원번호가 큰 직원을 먼저 표시하세요.

select emp_id, EMP_NAME, DEPT_CODE, SALARY
from employee
where SALARY <= 2000000 or
      DEPT_CODE = 'D8'
order by salary asc,
         emp_id desc;


-- Q8. 지정 부서를 제외한 재직 직원
-- 부서가 배정된 재직 직원 중 부서코드가 `D1`, `D5`, `D6`에 해당하지 않고, 
-- 급여가 2,400,000원 이상 4,000,000원 이하인 직원의 
-- 사원번호, 직원명, 부서코드, 급여를 조회하세요. 사원번호가 작은 순서로 정렬하세요.
-- 재직 직원의 `ENT_YN` 값은 `N`입니다.

select EMP_id, EMP_NAME, DEPT_CODE, salary
from employee
where DEPT_CODE is not null and
      ENT_YN = 'N' and
      DEPT_CODE not in ('D1','D5','D6') and
      salary between 2400000 and 4000000
order by emp_id asc;

-- Q9. 두 부서의 보너스율
-- 부서코드가 `D5` 또는 `D8`인 직원 중 보너스율이 등록된 직원의 
-- 사원번호, 직원명, 부서코드, 보너스율을 조회하세요. 보너스율이 높은 순서로 정렬하고, 
-- 보너스율이 같으면 사원번호가 작은 직원을 먼저 표시하세요.
-- 두 부서 조건은 `OR`로 묶으세요.

select emp_id, EMP_NAME, DEPT_CODE, BONUS
from employee
where BONUS is not null and
      DEPT_CODE = 'D5' or
      BONUS is not null and
      DEPT_CODE = 'D8' 
order by bonus desc,
         emp_id asc;


select *
from employee;







