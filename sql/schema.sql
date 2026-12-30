-- Enterprise HR & Payroll Engine — Requirements & Calculation Logic Spec
CREATE TABLE PayrollRunItem (
  RunID INT NOT NULL,
  EmployeeID INT NOT NULL,
  GrossPay DECIMAL(18,2) NOT NULL,
  StatutoryDeductions DECIMAL(18,2) NOT NULL,
  NetPay AS (GrossPay - StatutoryDeductions) PERSISTED,
  PRIMARY KEY (RunID, EmployeeID)
);
