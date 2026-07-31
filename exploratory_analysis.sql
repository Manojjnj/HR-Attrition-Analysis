-- =============================================================================
-- HR ATTRITION ANALYSIS - DATABASE SCHEMA
-- Project: HR-Attrition-Analysis
-- Description: Creates the database and supporting schema objects
-- Compatible with: MySQL 8+, PostgreSQL 13+, SQL Server 2019+
-- =============================================================================

-- Create database (MySQL / PostgreSQL style)
-- Uncomment the appropriate block for your RDBMS

-- MySQL
CREATE DATABASE IF NOT EXISTS hr_attrition
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE hr_attrition;

-- PostgreSQL alternative:
-- CREATE DATABASE hr_attrition;
-- \c hr_attrition

-- SQL Server alternative:
-- CREATE DATABASE hr_attrition;
-- USE hr_attrition;
-- GO

-- =============================================================================
-- SCHEMA OVERVIEW
-- =============================================================================
-- Fact / Main table : employees
-- Dimension helpers : (created via views or lookup tables for readability)
-- Analysis views    : v_employee_clean, v_attrition_summary, etc.
-- =============================================================================

-- End of database_schema.sql
