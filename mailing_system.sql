-- phpMyAdmin SQL Dump
-- version 5.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 21, 2024 at 10:17 AM
-- Server version: 10.4.11-MariaDB
-- PHP Version: 7.2.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mailing_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `attachment`
--

CREATE TABLE `attachment` (
  `Attachment_ID` varchar(10) NOT NULL,
  `File_Name` varchar(30) DEFAULT NULL,
  `File_Type` varchar(20) DEFAULT NULL,
  `File_Size` int(10) DEFAULT NULL,
  `Email_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `attachment`
--

INSERT INTO `attachment` (`Attachment_ID`, `File_Name`, `File_Type`, `File_Size`, `Email_ID`) VALUES
('AT01', 'project_update.pdf', 'PDF', 2, 'E001'),
('AT02', 'meeting_agenda.docx', 'DOCX', 1, 'E002'),
('AT03', 'invoice_details.xlsx', 'XLSX', 500, 'E003'),
('AT04', 'holiday_plans.docx', 'DOCX', 2, 'E004'),
('AT05', 'job_offer.pdf', 'PDF', 3, 'E005'),
('AT06', 'newsletter_october.pdf', 'PDF', 3, 'E006'),
('AT07', 'security_alert_details.txt', 'TXT', 200, 'E007'),
('AT08', 'task_list.xlsx', 'XLSX', 750, 'E008'),
('AT09', 'birthday_card.jpg', 'JPG', 1, 'E009'),
('AT10', 'webinar_invitation.pdf', 'PDF', 2, 'E010');

-- --------------------------------------------------------

--
-- Table structure for table `authentication`
--

CREATE TABLE `authentication` (
  `Authentication_ID` varchar(10) NOT NULL,
  `Password_Hash` varchar(15) DEFAULT NULL,
  `Security_Question` varchar(30) DEFAULT NULL,
  `Security_Answer` varchar(30) DEFAULT NULL,
  `Two_Factor_Enabled` varchar(5) DEFAULT NULL,
  `Last_Login_Date` date DEFAULT NULL,
  `User_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `authentication`
--

INSERT INTO `authentication` (`Authentication_ID`, `Password_Hash`, `Security_Question`, `Security_Answer`, `Two_Factor_Enabled`, `Last_Login_Date`, `User_ID`) VALUES
('A001', 'hashpassword1', 'What is your pet’s name?', 'Max', 'True', '2024-10-01', 'U001'),
('A002', 'hashpassword2', 'What is your favorite color?', 'Blue', 'False', '2024-09-30', 'U002'),
('A003', 'hashpassword3', 'What was your first school?', 'St. Joseph', 'False', '2024-10-02', 'U003'),
('A004', 'hashpassword4', 'What is your birthplace?', 'New York', 'True', '2024-10-03', 'U004'),
('A005', 'hashpassword5', 'What is your mother’s name', 'Johnson', 'True', '2024-10-04', 'U005'),
('A006', 'hashpassword6', 'What is your first car model?', 'Honda', 'True', '2024-09-29', 'U006'),
('A007', 'hashpassword7', 'What is your childhood nicknam', 'Buddy', 'True', '2024-10-05', 'U007'),
('A008', 'hashpassword8', 'What is your friend’s name', 'Lucas', 'False', '2024-09-28', 'U008'),
('A009', 'hashpassword9', 'What is your dream job?', 'Pilot', 'True', '2024-10-06', 'U009'),
('A010', 'hashpassword10', 'What is your favorite book?', '1984', 'False', '2024-09-27', 'U010');

-- --------------------------------------------------------

--
-- Table structure for table `contact_list`
--

CREATE TABLE `contact_list` (
  `Contact_List_ID` varchar(10) NOT NULL,
  `Contact_Name` varchar(20) DEFAULT NULL,
  `Contact_Email` varchar(30) DEFAULT NULL,
  `Contact_Phone_No` int(10) DEFAULT NULL,
  `User_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `contact_list`
--

INSERT INTO `contact_list` (`Contact_List_ID`, `Contact_Name`, `Contact_Email`, `Contact_Phone_No`, `User_ID`) VALUES
('C001', 'Mark Smith', 'mark.smith@domain.com', 711234567, 'U001'),
('C002', 'Sarah Brown', 'sarah.brown@domain.com', 722345678, 'U002'),
('C003', 'Tommy Jones', 'tommy.j@domain.com', 733456789, 'U003'),
('C004', 'Lisa Wilson', 'lisa.w@domain.com', 744567890, 'U004'),
('C005', 'Alan Scott', 'alan.scott@domain.com', 755678901, 'U005'),
('C006', 'Natalie Kim', 'natalie.kim@domain.com', 766789012, 'U006'),
('C007', 'Jack Taylor', 'jack.taylor@domain.com', 777890123, 'U007'),
('C008', 'Grace Brown', 'grace.brown@domain.com', 788901234, 'U008'),
('C009', 'Lucas Adams', 'lucas.adams@domain.com', 799012345, 'U009'),
('C010', 'Mia Clark', 'mia.clark@domain.com', 700123456, 'U010');

-- --------------------------------------------------------

--
-- Table structure for table `domain`
--

CREATE TABLE `domain` (
  `Domain_ID` varchar(10) NOT NULL,
  `Domain_User_ID` varchar(10) DEFAULT NULL,
  `Domain_Name` varchar(20) DEFAULT NULL,
  `Domain_Type` varchar(25) DEFAULT NULL,
  `Domain_Discription` varchar(50) DEFAULT NULL,
  `System_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `domain`
--

INSERT INTO `domain` (`Domain_ID`, `Domain_User_ID`, `Domain_Name`, `Domain_Type`, `Domain_Discription`, `System_ID`) VALUES
('D001', 'U101', 'infor.com', 'Corporate', 'Infor Pvt Ltd domain for email communication.', 'S001');

-- --------------------------------------------------------

--
-- Table structure for table `email`
--

CREATE TABLE `email` (
  `Email_ID` varchar(10) NOT NULL,
  `Email_Date` date DEFAULT NULL,
  `Receiver_ID` varchar(10) DEFAULT NULL,
  `Sender_ID` varchar(10) DEFAULT NULL,
  `User_ID` varchar(10) DEFAULT NULL,
  `Folder_ID` varchar(10) DEFAULT NULL,
  `Mail_Box_ID` varchar(10) DEFAULT NULL,
  `Subject_ID` varchar(10) DEFAULT NULL,
  `Message_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `email`
--

INSERT INTO `email` (`Email_ID`, `Email_Date`, `Receiver_ID`, `Sender_ID`, `User_ID`, `Folder_ID`, `Mail_Box_ID`, `Subject_ID`, `Message_ID`) VALUES
('E001', '2024-10-01', 'RE01', 'SE01', 'U001', 'F001', 'M001', 'SU01', 'ME01'),
('E002', '2024-10-02', 'RE02', 'SE02', 'U002', 'F002', 'M002', 'SU02', 'ME02'),
('E003', '2024-10-03', 'RE03', 'SE03', 'U003', 'F003', 'M003', 'SU03', 'ME03'),
('E004', '2024-10-04', 'RE04', 'SE04', 'U004', 'F004', 'M004', 'SU04', 'ME04'),
('E005', '2024-10-05', 'RE05', 'SE05', 'U005', 'F005', 'M005', 'SU05', 'ME05'),
('E006', '2024-10-06', 'RE06', 'SE06', 'U006', 'F006', 'M006', 'SU06', 'ME06'),
('E007', '2024-10-07', 'RE07', 'SE07', 'U007', 'F007', 'M007', 'SU07', 'ME07'),
('E008', '2024-10-08', 'RE08', 'SE08', 'U008', 'F008', 'M008', 'SU08', 'ME08'),
('E009', '2024-10-09', 'RE09', 'SE09', 'U009', 'F009', 'M009', 'SU09', 'ME09'),
('E010', '2024-10-10', 'RE10', 'SE10', 'U010', 'F010', 'M010', 'SU10', 'ME10');

-- --------------------------------------------------------

--
-- Table structure for table `folder`
--

CREATE TABLE `folder` (
  `Folder_ID` varchar(10) NOT NULL,
  `Folder_Name` varchar(20) DEFAULT NULL,
  `Folder_Discription` varchar(50) DEFAULT NULL,
  `User_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `folder`
--

INSERT INTO `folder` (`Folder_ID`, `Folder_Name`, `Folder_Discription`, `User_ID`) VALUES
('F001', 'Inbox', 'Primary folder for received emails', 'U001'),
('F002', 'Sent', 'Folder for sent emails', 'U002'),
('F003', 'Drafts', 'Folder for drafted emails', 'U003'),
('F004', 'Trash', 'Folder for deleted emails', 'U004'),
('F005', 'Spam', 'Folder for spam emails', 'U005'),
('F006', 'Important', 'Folder for important emails', 'U006'),
('F007', 'Archives', 'Folder for archived emails', 'U007'),
('F008', 'Personal', 'Personal emails folder', 'U008'),
('F009', 'Work', 'Work-related emails folder', 'U009'),
('F010', 'Promotions', 'Folder for promotional emails', 'U010');

-- --------------------------------------------------------

--
-- Table structure for table `mail_box`
--

CREATE TABLE `mail_box` (
  `Mail_Box_ID` varchar(10) NOT NULL,
  `Name` varchar(20) DEFAULT NULL,
  `Type` varchar(25) DEFAULT NULL,
  `Mail_Box_Discription` varchar(50) DEFAULT NULL,
  `User_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `mail_box`
--

INSERT INTO `mail_box` (`Mail_Box_ID`, `Name`, `Type`, `Mail_Box_Discription`, `User_ID`) VALUES
('M001', 'John\'s Mailbox', 'Personal', 'John\'s personal email mailbox', 'U001'),
('M002', 'Jane\'s Mailbox', 'Work', 'Jane\'s work email mailbox', 'U002'),
('M003', 'Mike\'s Mailbox', 'Personal', 'Mike\'s personal email mailbox', 'U003'),
('M004', 'Emily\'s Mailbox', 'Work', 'Emily\'s work email mailbox', 'U004'),
('M005', 'Chris\'s Mailbox', 'Personal', 'Chris\'s personal email mailbox', 'U005'),
('M006', 'Sophia\'s Mailbox', 'Work', 'Sophia\'s work email mailbox', 'U006'),
('M007', 'David\'s Mailbox', 'Personal', 'David\'s personal email mailbox', 'U007'),
('M008', 'Laura\'s Mailbox', 'Work', 'Laura\'s work email mailbox', 'U008'),
('M009', 'Daniel\'s Mailbox', 'Personal', 'Daniel\'s personal email mailbox', 'U009'),
('M010', 'Olivia\'s Mailbox', 'Work', 'Olivia\'s work email mailbox', 'U010');

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `Message_ID` varchar(10) NOT NULL,
  `Message_Content` varchar(50) DEFAULT NULL,
  `Message_Type` varchar(25) DEFAULT NULL,
  `Message_Discription` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `message`
--

INSERT INTO `message` (`Message_ID`, `Message_Content`, `Message_Type`, `Message_Discription`) VALUES
('ME01', 'Please find the project updates in the attached do', 'Text', 'Project update email message'),
('ME02', 'The meeting is scheduled for next Monday at 10 AM', 'Text', 'Meeting schedule confirmation'),
('ME03', 'The payment is due by the end of this month', 'Text', 'Invoice payment reminder'),
('ME04', 'Looking forward to our trip next month!', 'Text', 'Holiday plan discussion'),
('ME05', 'We are excited to offer you the position', 'Text', 'Job offer details'),
('ME06', 'Check out our latest offers in the attached newsle', 'Text', 'Promotional email content'),
('ME07', 'Suspicious activity detected on your account', 'Text', 'Security alert message'),
('ME08', 'Complete your task by the end of the day', 'Text', 'Task reminder message'),
('ME09', 'Wishing you a very happy birthday!', 'Text', 'Birthday wishes message'),
('ME10', 'Upcoming webinar on technology trends', 'Text', 'Webinar invitation details');

-- --------------------------------------------------------

--
-- Table structure for table `server`
--

CREATE TABLE `server` (
  `Server_ID` varchar(10) NOT NULL,
  `Server_Name` varchar(20) DEFAULT NULL,
  `Server_Type` varchar(25) DEFAULT NULL,
  `Server_Address` int(10) DEFAULT NULL,
  `Server_Discription` varchar(50) DEFAULT NULL,
  `Domain_ID` varchar(10) DEFAULT NULL,
  `System_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `server`
--

INSERT INTO `server` (`Server_ID`, `Server_Name`, `Server_Type`, `Server_Address`, `Server_Discription`, `Domain_ID`, `System_ID`) VALUES
('SE01', 'MailComServer01', 'Linux', 192, 'Primary mail server for Mail Com system', 'D001', 'S001');

-- --------------------------------------------------------

--
-- Table structure for table `subject`
--

CREATE TABLE `subject` (
  `Subject_ID` varchar(10) NOT NULL,
  `Subject_Name` varchar(20) DEFAULT NULL,
  `Subject_Type` varchar(25) DEFAULT NULL,
  `Subject_Discription` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `subject`
--

INSERT INTO `subject` (`Subject_ID`, `Subject_Name`, `Subject_Type`, `Subject_Discription`) VALUES
('SU01', 'Project Update', 'Work', 'Email regarding the latest project update'),
('SU02', 'Meeting Schedule', 'Work', 'Email about scheduling a meeting'),
('SU03', 'Invoice Payment', 'Finance', 'Email related to invoice payment details'),
('SU04', 'Holiday Plans', 'Personal', 'Email about holiday travel arrangements'),
('SU05', 'New Job Offer', 'Work', 'Email containing details of a job offer'),
('SU06', 'Newsletter', 'Promotion', 'Promotional email newsletter'),
('SU07', 'Security Alert', 'Work', 'Email regarding account security alert'),
('SU08', 'Task Reminder', 'Work', 'Reminder for upcoming tasks'),
('SU09', 'Birthday Wishes', 'Personal', 'Email wishing birthday greetings'),
('SU10', 'Webinar Invitation', 'Work', 'Invitation to join a webinar');

-- --------------------------------------------------------

--
-- Table structure for table `system`
--

CREATE TABLE `system` (
  `System_ID` varchar(10) NOT NULL,
  `System_Name` varchar(20) DEFAULT NULL,
  `System_Type` varchar(25) DEFAULT NULL,
  `System_Discription` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `system`
--

INSERT INTO `system` (`System_ID`, `System_Name`, `System_Type`, `System_Discription`) VALUES
('S001', 'Mail Com', 'Mailing System', 'A comprehensive email management system for users');

-- --------------------------------------------------------

--
-- Table structure for table `tracking_records`
--

CREATE TABLE `tracking_records` (
  `Email_Tracking_ID` varchar(10) NOT NULL,
  `Sent_Date` date DEFAULT NULL,
  `Receive_Date` date DEFAULT NULL,
  `Read_Date` date DEFAULT NULL,
  `Status` varchar(10) DEFAULT NULL,
  `Email_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tracking_records`
--

INSERT INTO `tracking_records` (`Email_Tracking_ID`, `Sent_Date`, `Receive_Date`, `Read_Date`, `Status`, `Email_ID`) VALUES
('TR01', '2024-10-01', '2024-10-01', '2024-10-01', 'Read', 'E001'),
('TR02', '2024-10-02', '2024-10-02', '2024-10-02', 'Read', 'E002'),
('TR03', '2024-10-03', '2024-10-03', '2024-10-03', 'Read', 'E003'),
('TR04', '2024-10-04', '2024-10-04', '2024-10-04', 'Read', 'E004'),
('TR05', '2024-10-05', '2024-10-05', '2024-10-05', 'Read', 'E005'),
('TR06', '2024-10-06', '2024-10-06', '2024-10-06', 'Read', 'E006'),
('TR07', '2024-10-07', '2024-10-07', '2024-10-07', 'Read', 'E007'),
('TR08', '2024-10-08', '2024-10-08', '2024-10-08', 'Read', 'E008'),
('TR09', '2024-10-09', '2024-10-09', '2024-10-09', 'Read', 'E009'),
('TR10', '2024-10-10', '2024-10-10', '2024-10-10', 'Read', 'E010');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `User_ID` varchar(10) NOT NULL,
  `Name` varchar(20) DEFAULT NULL,
  `Username` varchar(30) DEFAULT NULL,
  `Birthdate` date DEFAULT NULL,
  `Gender` varchar(10) DEFAULT NULL,
  `Phone_No` int(10) DEFAULT NULL,
  `System_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`User_ID`, `Name`, `Username`, `Birthdate`, `Gender`, `Phone_No`, `System_ID`) VALUES
('U001', 'John Doe', 'john.doe@infor.com', '1985-05-10', 'Male', 771234567, 'S001'),
('U002', 'Jane Smith', 'jane.smith@infor.com', '1990-07-20', 'Female', 772345678, 'S001'),
('U003', 'Mike Johnson', 'mike.j@infor.com', '1988-08-15', 'Male', 773456789, 'S001'),
('U004', 'Emily Davis', 'emily.d@infor.com', '1992-09-10', 'Female', 774567890, 'S001'),
('U005', 'Rochell Fuso', 'rochell.fu@infor.com', '2000-02-23', 'Female', 776758776, 'S001'),
('U006', 'Sophia Lee', 'sophia.lee@infor.com', '1993-11-30', 'Female', 776789012, 'S001'),
('U007', 'David Wilson', 'david.w@infor.com', '1986-12-05', 'Male', 777890123, 'S001'),
('U008', 'Laura White', 'laura.white@infor.com', '1991-01-15', 'Female', 778901234, 'S001'),
('U009', 'Daniel Green', 'daniel.green@infor.com', '1989-02-18', 'Male', 779012345, 'S001'),
('U010', 'Olivia Black', 'olivia.b@infor.com', '1994-03-25', 'Female', 770123456, 'S001');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attachment`
--
ALTER TABLE `attachment`
  ADD PRIMARY KEY (`Attachment_ID`),
  ADD KEY `Email_ID` (`Email_ID`);

--
-- Indexes for table `authentication`
--
ALTER TABLE `authentication`
  ADD PRIMARY KEY (`Authentication_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `contact_list`
--
ALTER TABLE `contact_list`
  ADD PRIMARY KEY (`Contact_List_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `domain`
--
ALTER TABLE `domain`
  ADD PRIMARY KEY (`Domain_ID`),
  ADD KEY `System_ID` (`System_ID`);

--
-- Indexes for table `email`
--
ALTER TABLE `email`
  ADD PRIMARY KEY (`Email_ID`),
  ADD KEY `User_ID` (`User_ID`),
  ADD KEY `Folder_ID` (`Folder_ID`),
  ADD KEY `Mail_Box_ID` (`Mail_Box_ID`),
  ADD KEY `Subject_ID` (`Subject_ID`),
  ADD KEY `Message_ID` (`Message_ID`);

--
-- Indexes for table `folder`
--
ALTER TABLE `folder`
  ADD PRIMARY KEY (`Folder_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `mail_box`
--
ALTER TABLE `mail_box`
  ADD PRIMARY KEY (`Mail_Box_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`Message_ID`);

--
-- Indexes for table `server`
--
ALTER TABLE `server`
  ADD PRIMARY KEY (`Server_ID`),
  ADD KEY `Domain_ID` (`Domain_ID`),
  ADD KEY `System_ID` (`System_ID`);

--
-- Indexes for table `subject`
--
ALTER TABLE `subject`
  ADD PRIMARY KEY (`Subject_ID`);

--
-- Indexes for table `system`
--
ALTER TABLE `system`
  ADD PRIMARY KEY (`System_ID`);

--
-- Indexes for table `tracking_records`
--
ALTER TABLE `tracking_records`
  ADD PRIMARY KEY (`Email_Tracking_ID`),
  ADD KEY `Email_ID` (`Email_ID`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`User_ID`),
  ADD KEY `System_ID` (`System_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attachment`
--
ALTER TABLE `attachment`
  ADD CONSTRAINT `attachment_ibfk_1` FOREIGN KEY (`Email_ID`) REFERENCES `email` (`Email_ID`);

--
-- Constraints for table `authentication`
--
ALTER TABLE `authentication`
  ADD CONSTRAINT `authentication_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `user` (`User_ID`);

--
-- Constraints for table `contact_list`
--
ALTER TABLE `contact_list`
  ADD CONSTRAINT `contact_list_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `user` (`User_ID`);

--
-- Constraints for table `domain`
--
ALTER TABLE `domain`
  ADD CONSTRAINT `domain_ibfk_1` FOREIGN KEY (`System_ID`) REFERENCES `system` (`System_ID`);

--
-- Constraints for table `email`
--
ALTER TABLE `email`
  ADD CONSTRAINT `email_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `user` (`User_ID`),
  ADD CONSTRAINT `email_ibfk_2` FOREIGN KEY (`Folder_ID`) REFERENCES `folder` (`Folder_ID`),
  ADD CONSTRAINT `email_ibfk_3` FOREIGN KEY (`Mail_Box_ID`) REFERENCES `mail_box` (`Mail_Box_ID`),
  ADD CONSTRAINT `email_ibfk_4` FOREIGN KEY (`Subject_ID`) REFERENCES `subject` (`Subject_ID`),
  ADD CONSTRAINT `email_ibfk_5` FOREIGN KEY (`Message_ID`) REFERENCES `message` (`Message_ID`);

--
-- Constraints for table `folder`
--
ALTER TABLE `folder`
  ADD CONSTRAINT `folder_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `user` (`User_ID`);

--
-- Constraints for table `mail_box`
--
ALTER TABLE `mail_box`
  ADD CONSTRAINT `mail_box_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `user` (`User_ID`);

--
-- Constraints for table `server`
--
ALTER TABLE `server`
  ADD CONSTRAINT `server_ibfk_1` FOREIGN KEY (`Domain_ID`) REFERENCES `domain` (`Domain_ID`),
  ADD CONSTRAINT `server_ibfk_2` FOREIGN KEY (`System_ID`) REFERENCES `system` (`System_ID`);

--
-- Constraints for table `tracking_records`
--
ALTER TABLE `tracking_records`
  ADD CONSTRAINT `tracking_records_ibfk_1` FOREIGN KEY (`Email_ID`) REFERENCES `email` (`Email_ID`);

--
-- Constraints for table `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `user_ibfk_1` FOREIGN KEY (`System_ID`) REFERENCES `system` (`System_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
