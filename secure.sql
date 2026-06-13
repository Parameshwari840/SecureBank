create database virtual1_bank;
use virtual1_bank;

-- Branch Table
create table branch(
Branch_id int auto_increment primary key,
Branch_name varchar(100) not null,
Manager_name varchar(100),
created_at timestamp default current_timestamp);

-- Account Table
create table accounts(
Account_id bigint primary key,
Name varchar(100) not null,
Email varchar(100) unique,
Phone varchar(15) unique,
Pin varchar(255) not null,
Balance decimal(15,2) default 0,
Acount_type enum('Savings', 'Current') default 'Savings',
Branch_id int,
status enum('ACTIVE', 'FROZEN', 'CLOSED') default 'ACTIVE',
failed_attempts int default 0,
reward_points int default 0,
credit_score int default 650,
created_at timestamp default current_timestamp,
foreign key(Branch_id)
references branch(Branch_id));

-- Payees
create table payees(
Payee_id int auto_increment primary key,
Account_id bigint,
 foreign key(Account_id)
 references accounts(Account_id));
 
 
 -- Transactions
 create table transaction(
 Transaction_id int auto_increment primary key,
 Account_id bigint,
 Transaction_type enum(
 'Deposit',
 'Withdraw',
 'Transfer sent',
 'Transfer received',
 'Bill payment',
 'Loan Payment',
 'FD Creation'),
 Amount decimal(15,2),
 Remarks varchar(255),
 transaction_date timestamp default current_timestamp,
 foreign key(Account_id)
 references accounts(Account_id));
 
 -- FIXED DEPOSIT
 create table fixed_deposit(
 fd_id int auto_increment primary key,
 Account_id bigint,
 amount decimal(15,2),
 interest_rate decimal(5,2),
 duration_months int,
 start_date date,
 maturity_date date,
 status enum('ACTIVE', 'MATURED','CLOSED') default 'ACTIVE',
 foreign key (Account_id)
 references accounts(Account_id));
 
 -- LOANS
 create table loans(
 loan_id int auto_increment primary key,
 Account_id bigint,
 loan_amount decimal(15,2),
 loan_status enum('PENDING','APPROVED', 'REJECTED','CLOSED') default'PENDING',
 created_at timestamp default current_timestamp,
 foreign key(Account_id)
 references accounts(Account_id));
 
 -- EMI Payments
 
 create table emi_payments(
 payment_id int auto_increment primary key,
 loan_id int,
 amount_paid decimal(15,2),
 payment_date timestamp default current_timestamp,
 foreign key (loan_id)
 references loans(loan_id));
 
 -- ATM CARDS
 
 create table atm_cards(
 card_no bigint primary key,
 Account_id bigint,
 cvv int,
 expiry_date date,
 status enum('ACTIVE', 'BLOCKED','EXPIRED') default 'ACTIVE',
 foreign key(Account_id)
 references accounts(Account_id));
 
 -- UPI ACCOUNTS
 create table upi_accounts(
 upi_id varchar(100) primary key,
 Account_id bigint unique,
 foreign key(Account_id)
 references accounts(Account_id));
 
 -- Saving goals
 create table savings_goal(
 goal_id int auto_increment primary key,
 Account_id bigint,
 goal_name varchar(100),
 target_amount decimal(15,2),
 saved_amount decimal(15,2),
 foreign key(Account_id)
 references accounts(Account_id));
 
 -- NOMINEES
 create table nominees(
 nominee_id int auto_increment primary key,
 Account_id bigint,
 nominee_name varchar(100),
 relation_type varchar(50),
 nominee_phone varchar(15),
 foreign key(Account_id)
 references accounts(Account_id));
 
 -- BILL PAYMENTS
 create table bill_payments(
 bill_id int auto_increment primary key,
 Account_id bigint,
 bill_type varchar(50),
 amount decimal(15,2),
 payment_date timestamp default current_timestamp,
 foreign key(Account_id)
 references accounts(Account_id));
 
 
 -- INVESTMENTS
 create table investments(
 investment_id int auto_increment primary key,
 Account_id bigint,
 investment_type varchar(100),
 amount decimal(15,2),
 investment_date date,
 foreign key(Account_id)
 references accounts(Account_id));
 
 
 -- SUPPORT TICKETS
 
 create table support_tickets(
 ticket_id int auto_increment primary key,
 Account_id bigint,
 issue_description text,
 status enum('OPEN','IN PROGRESS', 'RESOLVED') default 'OPEN',
 created_at timestamp default current_timestamp,
 foreign key(Account_id)
 references accounts(Account_id));
 
 
 -- AUDIT LOGS
 create table audit_logs(
 log_id int auto_increment primary key,
 Account_id bigint,
 points_added int,
 description varchar(255),
 created_at timestamp default current_timestamp,
 foreign key(Account_id)
 references accounts(Account_id));
 
 -- REWARD POINTS HISTORY
 create table reward_history(
 reward_id int auto_increment primary key,
 Account_id bigint,
 points_added int,
 description varchar(255),
 created_at timestamp default current_timestamp,
 foreign key(Account_id)
 references accounts(Account_id));
 
 -- CREDIT SCORE HISTORY
 create table credit_history(
 history_id int auto_increment primary key,
 Account_id bigint,
 score int,
 updated_at timestamp default current_timestamp,
 foreign key(Account_id)
 references accounts(Account_id));
 
 -- FRAUD ALERTS
 create table fraud_alerts(
 alert_id int auto_increment primary key,
 Account_id bigint,
 Transaction_id int,
 alert_message varchar(255),
 alert_time timestamp default current_timestamp,
 foreign key(Transaction_id)
 references transaction(Transaction_id));
 
 -- OTP Verification
 create table otp_verifications(
 otp_id int auto_increment primary key,
 Account_id bigint,
 otp_code varchar(10),
 created_at timestamp default current_timestamp,
 expires_at timestamp,
 foreign key(Account_id)
 references accounts(Account_id));
 
 -- SCHEDULED TRANSFERS
 create table scheduled_transfers(
 transfer_id int auto_increment primary key,
 sender_account bigint,
 receiver_account bigint,
 amount decimal(15,2),
 scheduled_date date,
 status enum('PENDING','COMPLETEDD','FAILED') default 'PENDING');
 
 
 -- CHEQUE BOOK REQUESTS
 create table cheque_request(
 request_id int auto_increment primary key,
 Account_id bigint,
 request_date timestamp default current_timestamp,
 status enum('PENDING','APPROVED','DISPATCHED') default 'PENDING',
 foreign key(Account_id)
 references accounts(Account_id));
 
 
 -- ADMIN USERS
 create table admins(
 admin_id int auto_increment primary key,
 username varchar(50) unique,
 password varchar(255),
 role varchar(50),
 created_at timestamp default current_timestamp);
 
 
 
 
 
 
 
 
 
 
 
