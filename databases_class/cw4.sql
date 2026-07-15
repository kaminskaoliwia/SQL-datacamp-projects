use library

select CONCAT(m.lastname, ' ', m.firstname) as 'Imie i nazwisko', j.birth_date
from member m
inner join juvenile j on m.member_no = j.member_no
order by birth_date

select t.title, c.on_loan
from title t
inner join copy c on t.title_no = c.title_no
where c.on_loan LIKE 'Y'

 select r.isbn 
 from reservation r
 inner join member m on r.member_no = m.member_no
 where m.firstname like 'Stephen' and m.middleinitial like 'A' and m.lastname like 'Graff'

 select distinct a.street
 from adult a
 inner join juvenile j on a.member_no = j.adult_member_no
 WHERE j.birth_date < '1996-01-01';

 select distinct a.street
 from adult a
 inner join juvenile j on a.member_no = j.adult_member_no
 inner join loan l on a.member_no = l.member_no
 WHERE j.birth_date < '1996-01-01' and l.due_date < '2025-12-17'