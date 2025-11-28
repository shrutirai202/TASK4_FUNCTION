select * from pateint_records;

--Example 1

CREATE OR REPLACE FUNCTION age_group(check_age INT)
RETURNS TEXT AS $$
BEGIN
    IF check_age <= 18 THEN
        RETURN 'Teenager';
    ELSIF check_age <=35 THEN
        RETURN 'Adult';
    ELSE
        RETURN 'Senior';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT age_group(10);

alter table pateint_records add column Age_Group varchar(50)

update pateint_records set age_group = age_group(age)

--Example 2

--discharged,Admitted,Under observation

CREATE OR REPLACE FUNCTION room_no(check_room_no Numeric)
RETURNS TEXT AS $$
BEGIN
    IF check_room_no <= 200 THEN
        RETURN 'Discharged';
    ELSIF check_room_no <=400 THEN
        RETURN 'Admitted';
    ELSE
        RETURN 'Under Observation';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT room_no(300);

alter table pateint_records add column Status varchar(50)

update pateint_records set status = room_no(room_no);

select * from pateint_records;
