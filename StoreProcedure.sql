-- creating parameterized procedure

create procedure update_salaries(in percent_increase numeric)
language plpgsql
as $$
begin
	update staff
	set salary = salary + (salary* percent_increase /100);
    raise notice 'Salaries update successfully by % percent.',percent_increase;

end;
$$;

call update_salaries(5);


-- Salaries update successfully by 5 percent.

CREATE OR REPLACE PROCEDURE update_salaries1()
LANGUAGE plpgsql
AS $$
DECLARE
    v_percent NUMERIC := 5;
BEGIN
    UPDATE staff
    SET salary = salary + (salary * v_percent / 100);

    RAISE NOTICE 'Salaries updated successfully by % percent.', v_percent;
END;
$$;

CALL update_salaries1();

-- Salaries updated successfully by 5 percent.

-- without parameter 
create or replace function get_staff()
returns table (department text, name text)
language sql
stable
as $$
    select lower(s.department), lower(s.name)
    from staff s
    order by 1, 2;
$$;

select * from get_staff();


-- withparameter

create or replace function get_staff(p_department text)
returns table (department text, name text)
language sql
stable
as $$
    select lower(s.department), lower(s.name)
    from staff s
    where lower(s.department) = lower(p_department)
    order by 2;
$$;

select * from get_staff('IT');