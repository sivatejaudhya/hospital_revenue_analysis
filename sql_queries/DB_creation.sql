create database hospital;

alter table hospital.patients
change column `Test Results` Results varchar(100);