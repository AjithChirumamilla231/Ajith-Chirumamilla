create database clinical_Data

   select * from dbo.[Clinical Data];

  USE clinical_Data;
GO 

SELECT DB_NAME() AS Current_Database;

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
ORDER BY TABLE_NAME, ORDINAL_POSITION;

SELECT 'Departments' AS Table_Name, COUNT(*) AS Record_Count
FROM departments

UNION ALL

SELECT 'Patients', COUNT(*)
FROM Patients_Data

UNION ALL

SELECT 'Staff', COUNT(*)
FROM Staf_Data

UNION ALL

SELECT 'Rooms', COUNT(*)
FROM Rooms_Data

UNION ALL

SELECT 'Medicines', COUNT(*)
FROM Medicines_Data

UNION ALL

SELECT 'Procedures', COUNT(*)
FROM Procedure_Data

UNION ALL

SELECT 'Lab Tests', COUNT(*)
FROM Labtest_Data

UNION ALL

SELECT 'Lab Orders', COUNT(*)
FROM LabOrders_Data

UNION ALL

SELECT 'Prescriptions', COUNT(*)
FROM Prescriptions_Data

UNION ALL

SELECT 'Invoices', COUNT(*)
FROM Invoice_Data;

select count(*) as Total_Patients
from Patients_Data;

select * 
from Patients_Data;

SELECT
    patient_id,
    COUNT(*) AS Duplicate_Count
FROM Patients_Data
GROUP BY patient_id
HAVING COUNT(*) > 1;


SELECT
    staff_id,
    COUNT(*) AS Duplicate_Count
FROM Staf_Data
GROUP BY staff_id
HAVING COUNT(*) > 1;

select count(*) as Total_Patients
from dbo.Patients_Data;

SELECT COUNT(*) AS Total_Departments
FROM dbo.Department_Data;

select count (*) as Total_invoices
from dbo.Invoice_Data;

select count (*) as Total_Staf
from dbo.Staf_Data;

select count (*) as Total_Medicines 
from dbo.Medicines_Data;

select count (*) as Total_Producere
from dbo.Procedure_Data;

select count (*) as Total_Lab_count
from dbo.Labtest_Data;

select count (*) as Total_Precription
from dbo.Prescriptions_Data;

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Patients_Data';

SELECT
    patient_id,
    COUNT(*) AS Duplicate_Count
FROM dbo.Patients_Data
GROUP BY patient_id
HAVING COUNT(*) > 1;

SELECT
    patient_id,
    COUNT(*) AS Duplicate_Count
FROM dbo.Patients_Data
GROUP BY patient_id
HAVING COUNT(*) > 1;

select 
   invoice_date,
   count(*) as Duplicate_Count
   from dbo.Invoice_Data
   group by invoice_date
   having count(*) >1;

   select 
      sum( case when  patient_id is null then 1 else 0 end ) as Null_Patient_id,
      sum(case when full_name is null then 1 else 0 end) as Null_full_name,
      sum(case when gender is null then 1 else 0 end ) as Null_gender
   from dbo.Patients_Data

   select 
        gender,
        count(*) as patient_count
    from dbo.Patients_Data
    group by gender
    order by patient_count desc;

    
    select 
       city,
        count(*) as patient_count
    from dbo.Patients_Data
    group by city
    order by patient_count desc;

    select 
       role,
       count(*) as staf_count
    from dbo.Staf_Data
    group by role
    order by staf_count desc;


    select 
      Department_id,
      count(*) as staf_count 
    from dbo.Staf_Data
    group by department_id
    order by staf_count desc;

   select 
      Department_Name,
      count (*) as Department_count
    from dbo.Department_Data
    group by departments_name
    order by Department_count desc;
   

   select 
     procedure_name,
     count(*) as procedure_count
   from dbo.Procedure_Data
   group by procedure_name
   order by procedure_count desc;

   select 
     category,
     count (*) as medicine_count 
    from dbo.Medicines_Data
    group by category
    order by medicine_count desc ;

     select 
       status,
       count (*) as lab_order_count
     from dbo.Laborders_Data
     group by status
     order by lab_order_count desc ;
      
select count(*) as Total_prescriptions
from dbo.Prescriptions_Data;

     select 
       medicine_id,
       count(*) as medicine_count
    from dbo.Medicines_Data
    group by medicine_id
    order by medicine_count desc ;

    select 
      sum(Total_amount) as Total_Revunue
    from dbo.Invoice_Data;


select 
     category,
     count (*) as medicine_count 
    from dbo.Medicines_Data
    group by category
    order by medicine_count desc ;

    select 
        gender,
        count(*) as patient_count
    from dbo.Patients_Data
    group by gender
    order by patient_count desc;

    select 
       status,
       count (*) as lab_order_count
     from dbo.Laborders_Data
     group by status
     order by lab_order_count desc ;

select 
   patient_id 
  count(*)  as Total_patients
  from d
 




SELECT DB_NAME() AS Current_Database;

SELECT 
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME LIKE '%Appointment%';

SELECT OBJECT_ID('dbo.Appointment_Data') AS Table_ID;

USE clinical_Data;
GO

SELECT TOP 10 *
FROM dbo.Appontiment_Data;

SELECT 
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
ORDER BY TABLE_NAME;

SELECT
    city,
    COUNT(*) AS Patient_Count
 from  dbo.Patients_Data
 group by city
 order by Patient_Count desc;

select 
  department_id,
  count(*) as Total_Appontiments
 from dbo.Appontiment_Data
 group by department_id
 order by Total_Appontiments desc;

 select 
   severity,
   count(*) as Appontiment_count
 from dbo.Appontiment_Data
 group by severity
 order by Appontiment_count desc;

select 
   appointment_id,
   count(*) as Appontiment_count
from dbo.Appontiment_Data
group by appointment_id
order by Appontiment_count desc ;





 select top 5*
 from dbo.Appontiment_Data;

 select top 5 *
 from dbo.Department_Data;

 SELECT
    a.appointment_id,
    a.patient_id,
    a.department_id,
    d.departments_name,
    a.appointment_date,
    a.appointment_type,
    a.status
FROM dbo.Appontiment_Data as a
inner join dbo.Department_Data as d
   on a.department_id = 
 d.Departments_id;

 select 
     SUM(total_amount) as 
 TotalRevenue
 from Invoice_Data;

 select
   payment_mode,
   SUM(total_amount) as 
 TotalRevenue
 from Invoice_Data
 group by payment_mode
 order by TotalRevenue desc;

 select 
   pr.procedure_name,
   count(pp.patient_procedure_id)
 as procedurecount,
   SUM(pr.price) as 
 TotalProcedureValue
 from Procedure_Data pr
 left join Patientprocedure_Data pp
    on pr.procedure_id = 
 pp.procedure_id
 group by pr.procedure_name ;

 select 
    AVG(total_amount) as 
 AverageInvoiceValue
 from Invoice_Data;

 select
    AVG(DATEDIFF(DAY,admit_date,
 discharge_date))
          as AverageLenghtOfStay
 from Addmission_Data
 where discharge_date is not null;

 select 
    AVG(price) as 
    AverageProcedurePrice
 from Procedure_Data;

 select 
   payment_status,
   count(invoice_id) as
 InvoiceCount,
   sum(total_amount) as
TotalRevenue,
  AVG(total_amount) as 
AverageInvoiceValue
from Invoice_Data
group by payment_status;

 select 
      YEAR(appointment_date) as
  AppointmentYear,
    MONTH(appointment_date) as 
  AppointmentMonth,
    COUNT(appointment_id) as 
  TotalAppointments
  from Appontiment_Data
  group by 
         YEAR(appointment_date),
         MONTH(appointment_date)
  order by
         AppointmentYear,
         AppointmentMonth;

 
  select 
      YEAR(admit_date) as 
   AdmissionYear,
      MONTH(admit_date) as 
    AdmissionMonth,
      COUNT(admission_id) as 
    TotalAdmissions
    from Addmission_Data
    group by
           YEAR(admit_date),
           MONTH(admit_date)
    order by
           AdmissionYear,
           AdmissionMonth;

  select 
    YEAR(invoice_date) as
  InvoiceYear,
    MONTH(invoice_date) as 
  InvoiceMonth,
     COUNT(invoice_id) as 
  InvoiceCount,
     SUM(total_amount) as 
   TotalRevunueAmount
  from Invoice_Data
  group by 
        YEAR(invoice_date),
        MONTH(invoice_date)
 order by 
        InvoiceYear,
        InvoiceMonth ;

select * 
from dbo.Laborderitems_Data


   select 
    AVG(total_amount) as 
 AverageInvoiceValue
 from Invoice_Data;

 select
    AVG(DATEDIFF(DAY,admit_date,
 discharge_date))
          as AverageLenghtOfStay
 from Addmission_Data
 where discharge_date is not null;

 
create view 
vw_Patient_Hospital_Operations
as
select 
    p.patient_id,
    p.full_name as PatientName,
    COUNT(distinct a.appointment_id)
as TotalAppointments,
     COUNT(distinct ad.admission_id)
as TotalAdmissions
from Patients_Data as p
left join Appontiment_Data as a
     on p.patient_id = a.patient_id
left join Addmission_Data as ad
     on p.patient_id = ad.patient_id
group by 
     p.patient_id,
     p.full_name;
go

select* 
from vw_Patient_Hospital_Operations;



CREATE VIEW
vw_AppointmentStaffUtilization
AS
SELECT
    a.appointment_id,
    a.appointment_date,
    a.status AS AppointmentStatus,

    p.patient_id,
    p.full_name AS PatientName,

    s.staff_id,
    s.full_name AS DoctorName,
    d.departments_name

from Appontiment_Data as a

left join Patients_Data as p 
   on a.patient_id = p.patient_id 
left join staf_Data as s
   on a.doctor_id = s.staff_id 
left join Department_Data as d
   on a.department_id = 
d.Departments_id;
GO

select *
from vw_AppointmentStaffUtilization;

select 
    DoctorName,
    departments_name,
    COUNT(appointment_id) as 
TotalAppointmens
from 
vw_AppointmentStaffUtilization
group by 
    DoctorName,
    departments_name
order by TotalAppointmens desc;

CREATE VIEW
vw_Clinical_Services
AS
SELECT
    pp.patient_procedure_id,

    pp.patient_id,
    p.full_name AS PatientName,

    pp.procedure_id,
    pr.procedure_name,
    pr.price AS ProcedurePrice,
    pr.duration_minutes,

    pp.performed_by,
    s.full_name AS PerformedBy,

    pp.performed_at,
    pp.status AS ProcedureStatus,
    pp.notes

FROM Patientprocedure_Data as pp

LEFT JOIN Patients_Data as p
  ON pp.patient_id = p.patient_id
LEFT JOIN Procedure_Data as pr
  ON pp.procedure_id = 
pr.procedure_id

LEFT JOIN staf_Data as s 
 ON pp.performed_by = s.staff_id;
GO

SELECT * 
FROM vw_Clinical_Services ;

CREATE VIEW vw_pharmacy_analysis
AS
SELECT
     pr.prescription_id,
     pr.created_at,

     pr.patient_id,
     p.full_name as PatientName,

     pr.doctor_id,
     s.full_name as DoctorName,

     pi.item_id,

     m.medicine_id,
     m.medicine_name,
     m.generic_name,
     m.category,

     pi.dosage,
     pi.frequency,
     pi.duration,
     pi.quantity,

     m.price,

     pi.quantity * m.price AS
 MedicineValue

 FROM Prescriptions_Data AS pr

 LEFT JOIN  Patients_Data AS p
    ON pr.patient_id = p.patient_id
LEFT JOIN staf_Data AS s
    ON pr.doctor_id = s.staff_id
LEFT JOIN Prescriptionitems_Data AS pi
    ON pr.prescription_id = 
pi.prescription_id

LEFT JOIN Medicines_Data AS m
   ON pi.medicine_id = 
m.medicine_id;
GO

select *
from vw_pharmacy_analysis

select 
   medicine_name,
   SUM (quantity) AS TotalQuantity
FROM vw_pharmacy_analysis
group by medicine_name
order by TotalQuantity desc;

select 
    medicine_name,
    SUM(MedicineValue) as
TotalMedicineValue
from vw_pharmacy_analysis
group by medicine_name
order by TotalMedicineValue desc;

create view vw_Billing
as
select
     i.invoice_id,
     i.invoice_number,

     i.patient_id,
     p.full_name as PatientName,

     i.appointment_id,
     i.admission_id,
     
     i.invoice_date,

     i.sub_total,
     i.tax,
     i.discount,
     i.total_amount,

     i.payment_mode,
     i.payment_status,

     ii.item_id,
     ii.item_type,
     ii.description,
     ii.quantity,
     ii.unit_price,
     ii.total_price

from Invoice_Data as i 

left join Patients_Data as p 
   on i.patient_id = p.patient_id

left join Invoiceitems_Data as ii
   on i.invoice_id = ii.invoice_id ;
go

select * 
from vw_Billing;

select 
    payment_status,
    COUNT(distinct invoice_id) as 
TotalInvoices,
      SUM(total_amount) as 
TotalRevunue,
      AVG(total_amount) as 
AverageInvoiceValue
from vw_Billing
group by payment_status;

select
    YEAR(invoice_date) as
InvoiceYear,
     MONTH(invoice_date) as 
InvoiceMonth,
     COUNT(distinct invoice_id) as 
TotalInvoices,
     SUM(total_amount) as 
TotalRevunue
from vw_Billing
group by 
      YEAR(invoice_date),
      MONTH(invoice_date)
order by 
      InvoiceYear,
      InvoiceMonth

     