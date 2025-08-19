// Create Project Management Graph with Gantt-like structure

// Create Projects
CREATE (p1:Project {id: 'PROJ-001', name: 'Website Redesign', description: 'Complete website overhaul and modernization'})
CREATE (p2:Project {id: 'PROJ-002', name: 'Mobile App', description: 'Develop native mobile application for iOS Android'})
CREATE (p3:Project {id: 'PROJ-003', name: 'Database Migration', description: 'Migrate legacy database to cloud infrastructure'})
CREATE (p4:Project {id: 'PROJ-004', name: 'AI Integration', description: 'Implement machine learning features and analytics'})
CREATE (p5:Project {id: 'PROJ-005', name: 'Security Audit', description: 'Comprehensive security review and penetration testing'});

// Project 1: Website Redesign Tasks
CREATE (t1_1:Task {id: 'T1-001', name: 'Requirements Gathering', description: 'Collect and analyze business requirements for redesign', start_date: '2024-01-01', end_date: '2024-01-05'})
CREATE (t1_2:Task {id: 'T1-002', name: 'UI Wireframes', description: 'Create wireframes and user interface mockups', start_date: '2024-01-06', end_date: '2024-01-12'})
CREATE (t1_3:Task {id: 'T1-003', name: 'Design System', description: 'Develop comprehensive design system and style guide', start_date: '2024-01-08', end_date: '2024-01-15'})
CREATE (t1_4:Task {id: 'T1-004', name: 'Frontend Development', description: 'Implement responsive frontend using modern frameworks', start_date: '2024-01-16', end_date: '2024-01-30'})
CREATE (t1_5:Task {id: 'T1-005', name: 'Backend API', description: 'Develop REST API and backend services', start_date: '2024-01-20', end_date: '2024-02-05'})
CREATE (t1_6:Task {id: 'T1-006', name: 'Database Schema', description: 'Design and implement new database structure', start_date: '2024-01-18', end_date: '2024-01-25'})
CREATE (t1_7:Task {id: 'T1-007', name: 'Integration Testing', description: 'Test frontend backend and database integration', start_date: '2024-02-06', end_date: '2024-02-12'})
CREATE (t1_8:Task {id: 'T1-008', name: 'Performance Optimization', description: 'Optimize loading times and user experience', start_date: '2024-02-13', end_date: '2024-02-18'})
CREATE (t1_9:Task {id: 'T1-009', name: 'User Testing', description: 'Conduct user acceptance testing and feedback', start_date: '2024-02-19', end_date: '2024-02-25'})
CREATE (t1_10:Task {id: 'T1-010', name: 'Deployment Preparation', description: 'Prepare production environment and deployment scripts', start_date: '2024-02-26', end_date: '2024-03-01'})
CREATE (t1_11:Task {id: 'T1-011', name: 'Go Live', description: 'Deploy website to production environment', start_date: '2024-03-02', end_date: '2024-03-02'})
CREATE (t1_12:Task {id: 'T1-012', name: 'Post Launch', description: 'Monitor performance and fix critical issues', start_date: '2024-03-03', end_date: '2024-03-10'});

// Project 2: Mobile App Tasks
CREATE (t2_1:Task {id: 'T2-001', name: 'Market Research', description: 'Analyze competitor apps and market trends', start_date: '2024-01-15', end_date: '2024-01-20'})
CREATE (t2_2:Task {id: 'T2-002', name: 'Technical Architecture', description: 'Design app architecture and technology stack', start_date: '2024-01-21', end_date: '2024-01-28'})
CREATE (t2_3:Task {id: 'T2-003', name: 'UI UX', description: 'Create mobile user interface and experience', start_date: '2024-01-29', end_date: '2024-02-08'})
CREATE (t2_4:Task {id: 'T2-004', name: 'iOS Development', description: 'Develop native iOS application using Swift', start_date: '2024-02-09', end_date: '2024-03-05'})
CREATE (t2_5:Task {id: 'T2-005', name: 'Android Development', description: 'Develop native Android application using Kotlin', start_date: '2024-02-09', end_date: '2024-03-05'})
CREATE (t2_6:Task {id: 'T2-006', name: 'API Integration', description: 'Integrate mobile app with backend services', start_date: '2024-03-06', end_date: '2024-03-12'})
CREATE (t2_7:Task {id: 'T2-007', name: 'Device Testing', description: 'Test app on various devices and versions', start_date: '2024-03-13', end_date: '2024-03-20'})
CREATE (t2_8:Task {id: 'T2-008', name: 'Security Implementation', description: 'Implement authentication and data encryption', start_date: '2024-03-15', end_date: '2024-03-22'})
CREATE (t2_9:Task {id: 'T2-009', name: 'Beta Testing', description: 'Release beta version to test users', start_date: '2024-03-23', end_date: '2024-04-05'})
CREATE (t2_10:Task {id: 'T2-010', name: 'App Store', description: 'Prepare and submit to app stores', start_date: '2024-04-06', end_date: '2024-04-12'})
CREATE (t2_11:Task {id: 'T2-011', name: 'Launch Campaign', description: 'Execute marketing campaign for app launch', start_date: '2024-04-13', end_date: '2024-04-20'})
CREATE (t2_12:Task {id: 'T2-012', name: 'User Feedback', description: 'Collect and analyze initial user feedback', start_date: '2024-04-21', end_date: '2024-04-30'})
CREATE (t2_13:Task {id: 'T2-013', name: 'Version Updates', description: 'Release updates based on user feedback', start_date: '2024-05-01', end_date: '2024-05-15'});

// Project 3: Database Migration Tasks
CREATE (t3_1:Task {id: 'T3-001', name: 'Current Assessment', description: 'Analyze existing database structure and performance', start_date: '2024-02-01', end_date: '2024-02-07'})
CREATE (t3_2:Task {id: 'T3-002', name: 'Migration Strategy', description: 'Develop comprehensive database migration plan strategy', start_date: '2024-02-08', end_date: '2024-02-14'})
CREATE (t3_3:Task {id: 'T3-003', name: 'Cloud Setup', description: 'Configure cloud database infrastructure and security', start_date: '2024-02-15', end_date: '2024-02-22'})
CREATE (t3_4:Task {id: 'T3-004', name: 'Schema Migration', description: 'Migrate database schema to new environment', start_date: '2024-02-23', end_date: '2024-03-01'})
CREATE (t3_5:Task {id: 'T3-005', name: 'Data Transfer', description: 'Transfer existing data to new database', start_date: '2024-03-02', end_date: '2024-03-10'})
CREATE (t3_6:Task {id: 'T3-006', name: 'Validation Testing', description: 'Validate data integrity and consistency checks', start_date: '2024-03-11', end_date: '2024-03-15'})
CREATE (t3_7:Task {id: 'T3-007', name: 'Performance Tuning', description: 'Optimize database queries and index performance', start_date: '2024-03-16', end_date: '2024-03-22'})
CREATE (t3_8:Task {id: 'T3-008', name: 'Backup Strategy', description: 'Implement automated backup and recovery procedures', start_date: '2024-03-20', end_date: '2024-03-25'})
CREATE (t3_9:Task {id: 'T3-009', name: 'Application Updates', description: 'Update applications to use new database', start_date: '2024-03-26', end_date: '2024-04-02'})
CREATE (t3_10:Task {id: 'T3-010', name: 'Load Testing', description: 'Test database under expected production load', start_date: '2024-04-03', end_date: '2024-04-08'})
CREATE (t3_11:Task {id: 'T3-011', name: 'Cutover Planning', description: 'Plan final cutover from old database', start_date: '2024-04-09', end_date: '2024-04-12'})
CREATE (t3_12:Task {id: 'T3-012', name: 'Production Cutover', description: 'Execute final migration to production environment', start_date: '2024-04-13', end_date: '2024-04-13'})
CREATE (t3_13:Task {id: 'T3-013', name: 'Post Migration', description: 'Monitor performance and resolve migration issues', start_date: '2024-04-14', end_date: '2024-04-28'});

// Project 4: AI Integration Tasks
CREATE (t4_1:Task {id: 'T4-001', name: 'AI Requirements', description: 'Define artificial intelligence features and requirements', start_date: '2024-03-01', end_date: '2024-03-07'})
CREATE (t4_2:Task {id: 'T4-002', name: 'Data Collection', description: 'Gather and prepare training data sets', start_date: '2024-03-08', end_date: '2024-03-18'})
CREATE (t4_3:Task {id: 'T4-003', name: 'Model Selection', description: 'Research and select appropriate machine learning', start_date: '2024-03-15', end_date: '2024-03-22'})
CREATE (t4_4:Task {id: 'T4-004', name: 'Data Preprocessing', description: 'Clean and preprocess data for training', start_date: '2024-03-23', end_date: '2024-03-30'})
CREATE (t4_5:Task {id: 'T4-005', name: 'Model Training', description: 'Train machine learning models with data', start_date: '2024-03-31', end_date: '2024-04-10'})
CREATE (t4_6:Task {id: 'T4-006', name: 'Model Validation', description: 'Validate and test model accuracy performance', start_date: '2024-04-11', end_date: '2024-04-18'})
CREATE (t4_7:Task {id: 'T4-007', name: 'API Development', description: 'Develop APIs for AI model inference', start_date: '2024-04-19', end_date: '2024-04-26'})
CREATE (t4_8:Task {id: 'T4-008', name: 'Integration Layer', description: 'Create integration layer for existing systems', start_date: '2024-04-27', end_date: '2024-05-05'})
CREATE (t4_9:Task {id: 'T4-009', name: 'User Interface', description: 'Design user interface for AI features', start_date: '2024-05-06', end_date: '2024-05-13'})
CREATE (t4_10:Task {id: 'T4-010', name: 'Performance Testing', description: 'Test AI system performance under load', start_date: '2024-05-14', end_date: '2024-05-20'})
CREATE (t4_11:Task {id: 'T4-011', name: 'Production Deploy', description: 'Deploy AI features to production environment', start_date: '2024-05-21', end_date: '2024-05-25'})
CREATE (t4_12:Task {id: 'T4-012', name: 'Monitoring Setup', description: 'Setup monitoring and alerting for systems', start_date: '2024-05-26', end_date: '2024-05-30'})
CREATE (t4_13:Task {id: 'T4-013', name: 'Model Retraining', description: 'Establish continuous learning and model updates', start_date: '2024-05-31', end_date: '2024-06-07'});

// Project 5: Security Audit Tasks
CREATE (t5_1:Task {id: 'T5-001', name: 'Security Assessment', description: 'Conduct initial security posture assessment review', start_date: '2024-04-01', end_date: '2024-04-05'})
CREATE (t5_2:Task {id: 'T5-002', name: 'Vulnerability Scanning', description: 'Automated vulnerability scanning of all systems', start_date: '2024-04-06', end_date: '2024-04-12'})
CREATE (t5_3:Task {id: 'T5-003', name: 'Penetration Testing', description: 'Manual penetration testing of critical systems', start_date: '2024-04-13', end_date: '2024-04-22'})
CREATE (t5_4:Task {id: 'T5-004', name: 'Code Review', description: 'Security focused code review and analysis', start_date: '2024-04-15', end_date: '2024-04-25'})
CREATE (t5_5:Task {id: 'T5-005', name: 'Network Security', description: 'Analyze network security configuration and policies', start_date: '2024-04-23', end_date: '2024-04-30'})
CREATE (t5_6:Task {id: 'T5-006', name: 'Data Protection', description: 'Review data encryption and protection mechanisms', start_date: '2024-05-01', end_date: '2024-05-08'})
CREATE (t5_7:Task {id: 'T5-007', name: 'Access Controls', description: 'Audit user access controls and permissions', start_date: '2024-05-06', end_date: '2024-05-12'})
CREATE (t5_8:Task {id: 'T5-008', name: 'Compliance Check', description: 'Verify compliance with security standards regulations', start_date: '2024-05-13', end_date: '2024-05-20'})
CREATE (t5_9:Task {id: 'T5-009', name: 'Risk Assessment', description: 'Assess and prioritize identified security risks', start_date: '2024-05-21', end_date: '2024-05-25'})
CREATE (t5_10:Task {id: 'T5-010', name: 'Remediation Plan', description: 'Develop comprehensive security remediation action plan', start_date: '2024-05-26', end_date: '2024-05-30'})
CREATE (t5_11:Task {id: 'T5-011', name: 'Implementation', description: 'Implement critical security fixes and improvements', start_date: '2024-05-31', end_date: '2024-06-15'})
CREATE (t5_12:Task {id: 'T5-012', name: 'Final Report', description: 'Prepare comprehensive security audit final report', start_date: '2024-06-16', end_date: '2024-06-22'});

// Create Project-Task relationships
MATCH (p:Project), (t:Task)
WHERE p.id = 'PROJ-001' AND t.id STARTS WITH 'T1-'
CREATE (p)-[:HAS_TASK]->(t);

MATCH (p:Project), (t:Task)
WHERE p.id = 'PROJ-002' AND t.id STARTS WITH 'T2-'
CREATE (p)-[:HAS_TASK]->(t);

MATCH (p:Project), (t:Task)
WHERE p.id = 'PROJ-003' AND t.id STARTS WITH 'T3-'
CREATE (p)-[:HAS_TASK]->(t);

MATCH (p:Project), (t:Task)
WHERE p.id = 'PROJ-004' AND t.id STARTS WITH 'T4-'
CREATE (p)-[:HAS_TASK]->(t);

MATCH (p:Project), (t:Task)
WHERE p.id = 'PROJ-005' AND t.id STARTS WITH 'T5-'
CREATE (p)-[:HAS_TASK]->(t);

// Create Predecessor/Successor relationships for Project 1 (Website Redesign)
MATCH (t1:Task {id: 'T1-001'}), (t2:Task {id: 'T1-002'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T1-002'}), (t2:Task {id: 'T1-003'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T1-002'}), (t2:Task {id: 'T1-004'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T1-003'}), (t2:Task {id: 'T1-006'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T1-004'}), (t2:Task {id: 'T1-007'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T1-005'}), (t2:Task {id: 'T1-007'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T1-006'}), (t2:Task {id: 'T1-005'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T1-007'}), (t2:Task {id: 'T1-008'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T1-008'}), (t2:Task {id: 'T1-009'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T1-009'}), (t2:Task {id: 'T1-010'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T1-010'}), (t2:Task {id: 'T1-011'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T1-011'}), (t2:Task {id: 'T1-012'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

// Create Predecessor/Successor relationships for Project 2 (Mobile App) - with parallel tasks
MATCH (t1:Task {id: 'T2-001'}), (t2:Task {id: 'T2-002'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-002'}), (t2:Task {id: 'T2-003'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

// Parallel development for iOS and Android
MATCH (t1:Task {id: 'T2-003'}), (t2:Task {id: 'T2-004'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-003'}), (t2:Task {id: 'T2-005'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-004'}), (t2:Task {id: 'T2-006'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-005'}), (t2:Task {id: 'T2-006'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-006'}), (t2:Task {id: 'T2-007'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-006'}), (t2:Task {id: 'T2-008'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-007'}), (t2:Task {id: 'T2-009'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-008'}), (t2:Task {id: 'T2-009'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-009'}), (t2:Task {id: 'T2-010'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-010'}), (t2:Task {id: 'T2-011'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-011'}), (t2:Task {id: 'T2-012'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-012'}), (t2:Task {id: 'T2-013'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

// Create Predecessor/Successor relationships for Project 3 (Database Migration)
MATCH (t1:Task {id: 'T3-001'}), (t2:Task {id: 'T3-002'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-002'}), (t2:Task {id: 'T3-003'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-003'}), (t2:Task {id: 'T3-004'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-004'}), (t2:Task {id: 'T3-005'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-005'}), (t2:Task {id: 'T3-006'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-006'}), (t2:Task {id: 'T3-007'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

// Parallel tasks for backup strategy and performance tuning
MATCH (t1:Task {id: 'T3-006'}), (t2:Task {id: 'T3-008'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-007'}), (t2:Task {id: 'T3-009'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-008'}), (t2:Task {id: 'T3-009'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-009'}), (t2:Task {id: 'T3-010'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-010'}), (t2:Task {id: 'T3-011'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-011'}), (t2:Task {id: 'T3-012'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-012'}), (t2:Task {id: 'T3-013'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

// Create Predecessor/Successor relationships for Project 4 (AI Integration)
MATCH (t1:Task {id: 'T4-001'}), (t2:Task {id: 'T4-002'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T4-001'}), (t2:Task {id: 'T4-003'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T4-002'}), (t2:Task {id: 'T4-004'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T4-003'}), (t2:Task {id: 'T4-004'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T4-004'}), (t2:Task {id: 'T4-005'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T4-005'}), (t2:Task {id: 'T4-006'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T4-006'}), (t2:Task {id: 'T4-007'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T4-007'}), (t2:Task {id: 'T4-008'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

// Parallel development for API and UI
MATCH (t1:Task {id: 'T4-008'}), (t2:Task {id: 'T4-009'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T4-009'}), (t2:Task {id: 'T4-010'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T4-010'}), (t2:Task {id: 'T4-011'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T4-011'}), (t2:Task {id: 'T4-012'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T4-012'}), (t2:Task {id: 'T4-013'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

// Create Predecessor/Successor relationships for Project 5 (Security Audit) - with parallel tasks
MATCH (t1:Task {id: 'T5-001'}), (t2:Task {id: 'T5-002'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T5-002'}), (t2:Task {id: 'T5-003'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

// Parallel security testing
MATCH (t1:Task {id: 'T5-002'}), (t2:Task {id: 'T5-004'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T5-003'}), (t2:Task {id: 'T5-005'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T5-004'}), (t2:Task {id: 'T5-007'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T5-005'}), (t2:Task {id: 'T5-006'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T5-006'}), (t2:Task {id: 'T5-008'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T5-007'}), (t2:Task {id: 'T5-008'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T5-008'}), (t2:Task {id: 'T5-009'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T5-009'}), (t2:Task {id: 'T5-010'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T5-010'}), (t2:Task {id: 'T5-011'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T5-011'}), (t2:Task {id: 'T5-012'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

// Create some cross-project dependencies
MATCH (t1:Task {id: 'T1-005'}), (t2:Task {id: 'T3-001'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T3-013'}), (t2:Task {id: 'T4-002'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);

MATCH (t1:Task {id: 'T2-011'}), (t2:Task {id: 'T5-001'})
CREATE (t1)-[:PRECEDES]->(t2), (t2)-[:FOLLOWS]->(t1);