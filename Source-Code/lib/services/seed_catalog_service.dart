import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../models/category_item.dart';
import '../models/faq_item.dart';
import '../models/scheme_model.dart';
import '../models/service_procedure_model.dart';

/// Sample seed catalog organized across the 7 core government scheme categories.
/// Replace or expand with verified regional datasets in later phases.
abstract final class SeedCatalogService {
  static const List<CategoryItem> categories = [
    CategoryItem(
      id: AppConstants.categoryAll,
      label: 'All',
      icon: Icons.grid_view_rounded,
      description: 'Browse all government schemes and services',
      shortHint: 'Every topic',
    ),
    CategoryItem(
      id: 'education',
      label: 'Education',
      icon: Icons.school_rounded,
      description: 'Scholarships, fee waivers, books, and student learning grants.',
      shortHint: 'Scholarships & aid',
    ),
    CategoryItem(
      id: 'agriculture',
      label: 'Agriculture',
      icon: Icons.agriculture_rounded,
      description: 'Farmer income support, crop insurance, seeds, and equipment aid.',
      shortHint: 'Farming & crop aid',
    ),
    CategoryItem(
      id: 'health_care',
      label: 'Health Care',
      icon: Icons.health_and_safety_rounded,
      description: 'Cashless hospital coverage, medicines, and family wellness support.',
      shortHint: 'Medical coverage',
    ),
    CategoryItem(
      id: 'employment',
      label: 'Employment',
      icon: Icons.work_rounded,
      description: 'Skill training, job placement programs, and livelihood opportunities.',
      shortHint: 'Skills & jobs',
    ),
    CategoryItem(
      id: 'women_empowerment',
      label: 'Women Empowerment',
      icon: Icons.volunteer_activism_rounded,
      description: 'Safety, maternal care, savings, and business support for women.',
      shortHint: 'Support & growth',
    ),
    CategoryItem(
      id: 'housing',
      label: 'Housing',
      icon: Icons.home_work_rounded,
      description: 'Affordable homes, construction subsidies, and utility connections.',
      shortHint: 'Home assistance',
    ),
    CategoryItem(
      id: 'financial_assistance',
      label: 'Financial Assistance',
      icon: Icons.account_balance_wallet_rounded,
      description: 'Pensions, direct benefit transfers, micro-loans, and welfare aid.',
      shortHint: 'Pensions & relief',
    ),
  ];

  static List<CategoryItem> get schemeCategories =>
      categories.where((c) => c.id != AppConstants.categoryAll).toList();

  static const List<GovernmentScheme> schemes = [
    // Education
    GovernmentScheme(
      id: 'scheme-edu-scholarship',
      title: 'Higher Education Merit Scholarship (Sample)',
      department: 'Department of Higher Education',
      categoryId: 'education',
      summary: 'Simplifies tuition assistance, book allowances, and renewal rules for eligible students.',
      overview: 'This scholarship helps students pay for college tuition and study costs so money worries do not stop them from continuing their education.',
      purpose: 'To encourage deserving students from eligible families to complete higher studies with steady financial support.',
      benefitHighlight: 'Annual tuition & book allowance',
      benefits: [
        'Helps cover college tuition fees each academic year.',
        'Provides a fixed allowance for textbooks and supplies.',
        'Money is transferred directly to the student bank account.',
      ],
      officialLinks: [
        OfficialLink(label: 'Scholarship Portal', url: 'https://example.gov/scholarships', note: 'Submit new applications and renewals'),
        OfficialLink(label: 'Eligibility & Rules Guide', url: 'https://example.gov/scholarships/guide', note: 'Read income limits and deadlines'),
      ],
      eligibilitySummary: 'Enrolled college students meeting income & academic criteria.',
      applicationMode: 'Online',
      estimatedWeeks: 6,
      tags: ['Students', 'Low Income'],
      eligibility: [
        'Resident enrolled in an accredited college or university.',
        'Household income within the published threshold.',
        'Meets minimum academic standing requirement.',
      ],
      requiredDocuments: [
        'Student ID and enrollment proof',
        'Income certificate',
        'Previous academic mark sheet',
        'Bank passbook copy for direct transfer',
      ],
      applicationSteps: [
        'Check eligibility criteria before starting your form.',
        'Scan and name each required document clearly.',
        'Complete the online scholarship registration form.',
        'Upload documents and submit before the deadline.',
        'Save the acknowledgment number to track status.',
      ],
      estimatedTimeline: '4–8 weeks for verification',
      officialPortal: 'https://example.gov/scholarships',
    ),
    GovernmentScheme(
      id: 'scheme-edu-school-kit',
      title: 'Digital Device & Study Kit Grant (Sample)',
      department: 'School & Youth Learning Board',
      categoryId: 'education',
      summary: 'Supports school and polytechnic learners with textbooks, uniforms, and basic learning tools.',
      overview: 'A simple learning-support grant that gives students free textbooks and helpful digital study tools at the start of the academic year.',
      purpose: 'To make sure every student has essential books and study materials ready on day one.',
      benefitHighlight: 'Free textbooks & subsidized study tablet',
      benefits: [
        'Free core textbooks and basic school supplies.',
        'Subsidized study device for eligible older students.',
        'Collected easily through your school or college office.',
      ],
      officialLinks: [
        OfficialLink(label: 'Study Kit Program Page', url: 'https://example.gov/study-kit', note: 'View distribution schedule'),
        OfficialLink(label: 'School Helpdesk Info', url: 'https://example.gov/study-kit/help', note: 'Check district office contact details'),
      ],
      eligibilitySummary: 'Full-time school or diploma students from eligible families.',
      applicationMode: 'In-Person',
      estimatedWeeks: 3,
      tags: ['Students', 'Youth'],
      eligibility: [
        'Enrolled full-time in a recognized public or aided school.',
        'Attendance meets the minimum school requirement.',
      ],
      requiredDocuments: [
        'School enrollment letter',
        'Student ID card',
        'Parent identity proof',
      ],
      applicationSteps: [
        'Request the study kit form from your school office.',
        'Attach enrollment proof and parent ID copy.',
        'Collect acknowledgment slip after submission.',
        'Receive the kit at the scheduled distribution day.',
      ],
      estimatedTimeline: '2–4 weeks during term start',
      officialPortal: 'https://example.gov/study-kit',
    ),
    // Agriculture
    GovernmentScheme(
      id: 'scheme-agri-income',
      title: 'Small Farmer Income Support Guide (Sample)',
      department: 'Department of Agriculture & Welfare',
      categoryId: 'agriculture',
      summary: 'Plain-language overview of direct seasonal support and land-record verification for farmers.',
      overview: 'This program sends regular financial support directly to small and marginal farmers to help pay for seeds, fertilizers, and basic farm expenses.',
      purpose: 'To give farming families reliable seasonal income before planting and harvesting.',
      benefitHighlight: 'Seasonal direct income assistance',
      benefits: [
        'Direct cash support credited into the farmer bank account.',
        'Can be used freely for seeds, tools, or household farm needs.',
        'No middlemen required once land records are verified.',
      ],
      officialLinks: [
        OfficialLink(label: 'Farmer Support Portal', url: 'https://example.gov/agriculture', note: 'Register or check installment status'),
        OfficialLink(label: 'Land Record Check', url: 'https://example.gov/agriculture/records', note: 'Verify your name and parcel details'),
      ],
      eligibilitySummary: 'Small & marginal farmers with verified land records.',
      applicationMode: 'Online / Office',
      estimatedWeeks: 5,
      tags: ['Farmers', 'Direct Benefit'],
      eligibility: [
        'Small or marginal landholding farmer registered in state records.',
        'Active bank account linked to identity verification.',
      ],
      requiredDocuments: [
        'Government photo ID',
        'Land ownership or cultivation record',
        'Bank account passbook copy',
        'Linked mobile number for alerts',
      ],
      applicationSteps: [
        'Verify your name and land parcel details with the local office.',
        'Confirm your bank account supports direct benefit transfers.',
        'Submit enrollment online or through the agriculture helpdesk.',
        'Save the registration receipt and check installment status.',
      ],
      estimatedTimeline: '3–6 weeks for approval',
      officialPortal: 'https://example.gov/agriculture',
    ),
    GovernmentScheme(
      id: 'scheme-agri-insurance',
      title: 'Crop Protection Insurance Overview (Sample)',
      department: 'National Crop Insurance Desk',
      categoryId: 'agriculture',
      summary: 'Explains how farmers protect seasonal crops against weather losses with clear claim steps.',
      overview: 'A low-cost insurance plan that helps farmers recover financially if heavy rain, drought, pests, or storms damage their crops.',
      purpose: 'To protect farmer livelihoods from sudden weather changes and unexpected crop loss.',
      benefitHighlight: 'Coverage for weather & yield loss',
      benefits: [
        'Subsidized premium so farmers pay only a small share.',
        'Financial payout when notified crops suffer severe damage.',
        'Covers both sowing-stage and post-harvest risks.',
      ],
      officialLinks: [
        OfficialLink(label: 'Crop Insurance Portal', url: 'https://example.gov/crop-insurance', note: 'Check notified crops and deadlines'),
        OfficialLink(label: 'Claim Filing Guide', url: 'https://example.gov/crop-insurance/claims', note: 'Steps to report weather damage'),
      ],
      eligibilitySummary: 'Farmers cultivating notified seasonal crops.',
      applicationMode: 'Online',
      estimatedWeeks: 3,
      tags: ['Farmers', 'Protection'],
      eligibility: [
        'Cultivator growing notified seasonal crops.',
        'Enrolled within the published sowing window.',
      ],
      requiredDocuments: [
        'Identity proof and bank passbook',
        'Land record or tenant agreement',
        'Crop sowing declaration certificate',
      ],
      applicationSteps: [
        'Check the notified crops and deadline for your district.',
        'Calculate the subsidized farmer premium share.',
        'Apply via your bank branch, service center, or official portal.',
        'Report any crop damage promptly to initiate inspection.',
      ],
      estimatedTimeline: '2–4 weeks for policy confirmation',
      officialPortal: 'https://example.gov/crop-insurance',
    ),
    // Health Care
    GovernmentScheme(
      id: 'scheme-health-cover',
      title: 'Family Health Coverage Card (Sample)',
      department: 'Ministry of Public Health',
      categoryId: 'health_care',
      summary: 'Example scheme record showing cashless hospital coverage guidance in plain language.',
      overview: 'A family health card that lets eligible households receive medical care at approved hospitals without paying large bills upfront.',
      purpose: 'To protect families from heavy hospital expenses during illnesses or emergencies.',
      benefitHighlight: 'Cashless treatment at empaneled hospitals',
      benefits: [
        'Cashless admission at approved public and private hospitals.',
        'Covers consultations, tests, medicines, and recovery stays.',
        'Usable by listed family members with one simple card.',
      ],
      officialLinks: [
        OfficialLink(label: 'Health Card Portal', url: 'https://example.gov/health-card', note: 'Check eligibility and download card'),
        OfficialLink(label: 'Hospital Directory', url: 'https://example.gov/health-card/hospitals', note: 'Find nearby approved hospitals'),
      ],
      eligibilitySummary: 'Registered resident households meeting welfare criteria.',
      applicationMode: 'Online / Office',
      estimatedWeeks: 2,
      tags: ['Families', 'Low Income'],
      eligibility: [
        'Registered resident household.',
        'Meets published family welfare criteria.',
      ],
      requiredDocuments: [
        'Government photo ID',
        'Family ration or household card',
        'Proof of current address',
      ],
      applicationSteps: [
        'Verify household listing using your ID number.',
        'Visit a listed enrollment kiosk or apply via the official portal.',
        'Complete identity verification for each family member.',
        'Download the digital health card once approved.',
      ],
      estimatedTimeline: '1–2 weeks after verification',
      officialPortal: 'https://example.gov/health-card',
    ),
    GovernmentScheme(
      id: 'scheme-health-maternal',
      title: 'Preventive Care & Medicine Subsidy (Sample)',
      department: 'Community Wellness Directorate',
      categoryId: 'health_care',
      summary: 'Outlines free periodic checkups and discounted essential medicines at public clinics.',
      overview: 'Local wellness clinics provide simple routine checkups and lower-cost medicines so people can manage health early before problems grow.',
      purpose: 'To keep everyday healthcare affordable and close to home for families and seniors.',
      benefitHighlight: 'Free screening & subsidized medicines',
      benefits: [
        'Free basic health screenings such as blood pressure and sugar checks.',
        'Essential generic medicines available at reduced rates.',
        'Walk-in support without complicated paperwork.',
      ],
      officialLinks: [
        OfficialLink(label: 'Wellness Center Locator', url: 'https://example.gov/wellness', note: 'Find clinic timings near you'),
        OfficialLink(label: 'Medicine Price List', url: 'https://example.gov/wellness/medicines', note: 'View subsidized essential medicines'),
      ],
      eligibilitySummary: 'All registered local residents with valid ID.',
      applicationMode: 'In-Person',
      estimatedWeeks: 1,
      tags: ['Families', 'Seniors'],
      eligibility: [
        'Resident visiting a listed public clinic or wellness center.',
        'Carries valid photo identification.',
      ],
      requiredDocuments: [
        'Government photo ID',
        'Previous prescription (for repeat medicines)',
      ],
      applicationSteps: [
        'Find the nearest public wellness center.',
        'Register at the reception desk with your ID.',
        'Complete screening and collect prescribed medicines.',
      ],
      estimatedTimeline: 'Same day to 1 week',
      officialPortal: 'https://example.gov/wellness',
    ),
    // Employment
    GovernmentScheme(
      id: 'scheme-emp-skill',
      title: 'Youth Skill & Job Readiness Grant (Sample)',
      department: 'Ministry of Skill Development & Employment',
      categoryId: 'employment',
      summary: 'Guides job seekers through free short-term vocational training and placement support.',
      overview: 'Short practical courses that teach useful job skills — such as electrical work, tailoring, healthcare aid, or computer basics — at no tuition cost.',
      purpose: 'To help youth and job seekers build confidence, earn a certificate, and qualify for steady work.',
      benefitHighlight: 'Free training & completion certificate',
      benefits: [
        'No tuition fee for approved short-term courses.',
        'Recognized certificate issued after assessment.',
        'Guidance for interviews and local job placements.',
      ],
      officialLinks: [
        OfficialLink(label: 'Skill Training Portal', url: 'https://example.gov/skills', note: 'Browse courses and nearby centers'),
        OfficialLink(label: 'Placement Support FAQ', url: 'https://example.gov/skills/faq', note: 'Learn about certificates and batches'),
      ],
      eligibilitySummary: 'Job seekers meeting age & basic education rules.',
      applicationMode: 'Online / Office',
      estimatedWeeks: 2,
      tags: ['Youth', 'Job Seekers'],
      eligibility: [
        'Resident seeking entry-level or upgraded job skills.',
        'Meets age and basic schooling requirement for chosen trade.',
      ],
      requiredDocuments: [
        'Government photo ID',
        'Education certificate',
        'Recent passport-size photograph',
        'Bank account details (if stipend applies)',
      ],
      applicationSteps: [
        'Pick an accredited trade aligned with local job demand.',
        'Locate a nearby training center or apply online.',
        'Attend counseling and confirm your batch schedule.',
        'Complete training and appear for certification assessment.',
      ],
      estimatedTimeline: '1–3 weeks for batch allocation',
      officialPortal: 'https://example.gov/skills',
    ),
    GovernmentScheme(
      id: 'scheme-emp-apprentice',
      title: 'Apprenticeship & First-Job Stipend (Sample)',
      department: 'Labor & Employment Exchange',
      categoryId: 'employment',
      summary: 'Explains how graduates and diploma holders register for paid workplace apprenticeships.',
      overview: 'Matches recent graduates and diploma holders with local employers for hands-on training where learners earn a monthly stipend while gaining experience.',
      purpose: 'To bridge the gap between school learning and a first full-time job.',
      benefitHighlight: 'Monthly on-the-job training stipend',
      benefits: [
        'Monthly stipend paid during the training period.',
        'Real workplace experience with experienced mentors.',
        'Stronger profile when applying for permanent roles.',
      ],
      officialLinks: [
        OfficialLink(label: 'Apprenticeship Portal', url: 'https://example.gov/apprenticeship', note: 'Create profile and browse openings'),
        OfficialLink(label: 'Agreement Guide', url: 'https://example.gov/apprenticeship/guide', note: 'Understand stipend and duration rules'),
      ],
      eligibilitySummary: 'Recent diploma or degree graduates registered online.',
      applicationMode: 'Online',
      estimatedWeeks: 4,
      tags: ['Youth', 'Students'],
      eligibility: [
        'Completed trade certificate, diploma, or degree.',
        'No prior full-time apprenticeship completed under the program.',
      ],
      requiredDocuments: [
        'Academic completion certificate',
        'Photo ID and bank passbook',
        'Updated resume summary',
      ],
      applicationSteps: [
        'Create a job-seeker profile on the employment portal.',
        'Browse open employer apprenticeship listings.',
        'Apply to matching roles and accept an interview slot.',
        'Sign the digital apprenticeship agreement to start.',
      ],
      estimatedTimeline: '3–5 weeks for placement',
      officialPortal: 'https://example.gov/apprenticeship',
    ),
    // Women Empowerment
    GovernmentScheme(
      id: 'scheme-women-enterprise',
      title: 'Women Self-Help & Micro-Enterprise Aid (Sample)',
      department: 'Department of Women & Child Development',
      categoryId: 'women_empowerment',
      summary: 'Shows how women entrepreneurs and self-help groups access starter capital and mentorship.',
      overview: 'Helps individual women and local self-help groups start or grow small businesses through affordable starter funds and simple business guidance.',
      purpose: 'To support financial independence and local entrepreneurship led by women.',
      benefitHighlight: 'Low-interest starter support & mentoring',
      benefits: [
        'Easy-to-repay starter support for small shops or home ventures.',
        'Free workshops on bookkeeping and selling locally.',
        'Group support options for self-help collectives.',
      ],
      officialLinks: [
        OfficialLink(label: 'Women Enterprise Portal', url: 'https://example.gov/women-enterprise', note: 'Apply and view workshop dates'),
        OfficialLink(label: 'Self-Help Group Handbook', url: 'https://example.gov/women-enterprise/shg', note: 'Checklist for group applications'),
      ],
      eligibilitySummary: 'Adult women entrepreneurs & self-help group members.',
      applicationMode: 'Online / Office',
      estimatedWeeks: 5,
      tags: ['Women', 'Business'],
      eligibility: [
        'Adult woman entrepreneur or active self-help group member.',
        'Basic plan for a home-based or local community enterprise.',
      ],
      requiredDocuments: [
        'Government photo ID and address proof',
        'Bank passbook copy',
        'Short activity or business outline',
        'Self-help group letter (if applying as a group)',
      ],
      applicationSteps: [
        'Attend a brief orientation at the community welfare center.',
        'Prepare your simple income and expense plan.',
        'Submit your application with supporting ID and bank proof.',
        'Complete verification to receive approved funding and guidance.',
      ],
      estimatedTimeline: '4–6 weeks for verification',
      officialPortal: 'https://example.gov/women-enterprise',
    ),
    GovernmentScheme(
      id: 'scheme-women-maternal',
      title: 'Maternal Nutrition & Wellness Support (Sample)',
      department: 'Family & Maternal Health Cell',
      categoryId: 'women_empowerment',
      summary: 'Clear milestones covering prenatal registration, checkups, and direct nutrition support.',
      overview: 'Offers expecting and new mothers direct financial aid for healthy food along with scheduled health checkups at nearby public clinics.',
      purpose: 'To promote safe motherhood, good nutrition, and healthy early growth for every child.',
      benefitHighlight: 'Direct nutrition grant & prenatal visits',
      benefits: [
        'Staged financial support paid directly to the mother bank account.',
        'Free checkups, guidance, and essential supplements.',
        'Simple tracking through the mother and child health card.',
      ],
      officialLinks: [
        OfficialLink(label: 'Maternal Care Portal', url: 'https://example.gov/maternal-care', note: 'Check milestone schedules'),
        OfficialLink(label: 'Clinic Support Desk', url: 'https://example.gov/maternal-care/clinics', note: 'Locate primary health units'),
      ],
      eligibilitySummary: 'Expecting and new mothers registered at local clinics.',
      applicationMode: 'In-Person',
      estimatedWeeks: 2,
      tags: ['Women', 'Families'],
      eligibility: [
        'Expecting or lactating mother registered at a public health unit.',
        'Active bank account in the applicant name.',
      ],
      requiredDocuments: [
        'Mother and child health card',
        'Government photo ID',
        'Bank account details',
      ],
      applicationSteps: [
        'Register early at the nearest primary health clinic.',
        'Complete the required checkup schedule.',
        'Submit the benefit claim form with bank copy.',
      ],
      estimatedTimeline: '2–3 weeks per milestone',
      officialPortal: 'https://example.gov/maternal-care',
    ),
    // Housing
    GovernmentScheme(
      id: 'scheme-housing-assist',
      title: 'Affordable Housing Subsidy Guide (Sample)',
      department: 'Urban & Rural Housing Mission',
      categoryId: 'housing',
      summary: 'Sample guide organizing home construction or upgrade grant rules into simple checkpoints.',
      overview: 'Helps eligible families buy, build, or upgrade a safe permanent home by reducing loan interest or contributing directly toward construction costs.',
      purpose: 'To ensure families have safe, weather-ready, and affordable housing.',
      benefitHighlight: 'Interest or construction subsidy',
      benefits: [
        'Direct grant or lower interest rate for eligible households.',
        'Supports building a first home or adding essential rooms.',
        'Clear inspection milestones help track release of funds.',
      ],
      officialLinks: [
        OfficialLink(label: 'Housing Mission Portal', url: 'https://example.gov/housing', note: 'Check income groups and application status'),
        OfficialLink(label: 'Subsidy Rules Summary', url: 'https://example.gov/housing/rules', note: 'Read required property documents'),
      ],
      eligibilitySummary: 'First-time buyers & eligible households without a permanent home.',
      applicationMode: 'Online / Office',
      estimatedWeeks: 9,
      tags: ['Families', 'Low Income'],
      eligibility: [
        'First-time homebuyer or eligible rural household.',
        'No existing permanent dwelling registered in the applicant name.',
      ],
      requiredDocuments: [
        'Identity and address proof',
        'Income declaration',
        'Property or land ownership documents (if applicable)',
        'Bank account details',
      ],
      applicationSteps: [
        'Confirm your household income category.',
        'Prepare property and identity documentation.',
        'Submit an application at the municipal office or portal.',
        'Track site inspection and approval milestones.',
      ],
      estimatedTimeline: '6–12 weeks depending on inspection',
      officialPortal: 'https://example.gov/housing',
    ),
    GovernmentScheme(
      id: 'scheme-housing-utility',
      title: 'Home Solar & Utility Upgrade Aid (Sample)',
      department: 'Energy & Civic Infrastructure Board',
      categoryId: 'housing',
      summary: 'Breaks down subsidies for rooftop solar panels and safe household electricity upgrades.',
      overview: 'Reduces the upfront cost of putting solar panels on a home roof so families can generate clean power and lower monthly electricity bills.',
      purpose: 'To make clean home energy affordable while lowering ongoing utility costs.',
      benefitHighlight: 'Partial subsidy on rooftop solar setup',
      benefits: [
        'Partial subsidy credited after approved installation.',
        'Lower monthly electricity bills over the long term.',
        'Guided safety inspection with authorized vendors.',
      ],
      officialLinks: [
        OfficialLink(label: 'Home Solar Portal', url: 'https://example.gov/solar-home', note: 'Register consumer number and apply'),
        OfficialLink(label: 'Approved Vendor List', url: 'https://example.gov/solar-home/vendors', note: 'Pick a verified local installer'),
      ],
      eligibilitySummary: 'Residential homeowners with an active power connection.',
      applicationMode: 'Online',
      estimatedWeeks: 4,
      tags: ['Families', 'Savings'],
      eligibility: [
        'Owns a residential dwelling with legal electricity connection.',
        'Uses an approved installation vendor.',
      ],
      requiredDocuments: [
        'Recent electricity bill',
        'Photo ID and ownership proof',
        'Bank passbook copy for subsidy credit',
      ],
      applicationSteps: [
        'Register using your electricity consumer number.',
        'Select an approved vendor for site inspection.',
        'Complete installation and safety meter check.',
      ],
      estimatedTimeline: '3–5 weeks after installation',
      officialPortal: 'https://example.gov/solar-home',
    ),
    // Financial Assistance
    GovernmentScheme(
      id: 'scheme-fin-pension',
      title: 'Senior Citizen Welfare Pension Guide (Sample)',
      department: 'Social Security & Welfare Department',
      categoryId: 'financial_assistance',
      summary: 'Easy-to-read checklist for monthly pension eligibility, age proof, and bank linking.',
      overview: 'Provides a steady monthly payment to eligible senior citizens so they can cover basic daily needs like food, medicine, and utility bills.',
      purpose: 'To offer dignity and dependable financial security to older adults in retirement.',
      benefitHighlight: 'Monthly direct pension transfer',
      benefits: [
        'Regular monthly amount transferred straight to the bank account.',
        'No need to visit an office every month once enrolled.',
        'Clear annual verification process with simple ID proof.',
      ],
      officialLinks: [
        OfficialLink(label: 'Welfare Pension Portal', url: 'https://example.gov/pension', note: 'Apply and track monthly payments'),
        OfficialLink(label: 'Annual Verification Guide', url: 'https://example.gov/pension/verify', note: 'Simple steps to keep pension active'),
      ],
      eligibilitySummary: 'Senior residents within the welfare income limit.',
      applicationMode: 'Online / Office',
      estimatedWeeks: 6,
      tags: ['Seniors', 'Direct Benefit'],
      eligibility: [
        'Resident meeting the published senior age criterion.',
        'Annual income within the welfare eligibility limit.',
      ],
      requiredDocuments: [
        'Age proof (ID card or birth record)',
        'Address and residence proof',
        'Income self-declaration or certificate',
        'Bank passbook copy',
      ],
      applicationSteps: [
        'Collect age, residence, and bank passbook copies.',
        'Submit the pension form online or at the local welfare office.',
        'Complete life/identity verification as instructed.',
        'Keep the receipt number to track monthly credit start date.',
      ],
      estimatedTimeline: '4–8 weeks for approval',
      officialPortal: 'https://example.gov/pension',
    ),
    GovernmentScheme(
      id: 'scheme-fin-microloan',
      title: 'Zero-Collateral Micro-Credit Support (Sample)',
      department: 'Financial Inclusion Directorate',
      categoryId: 'financial_assistance',
      summary: 'Explains how small shopkeepers and self-employed workers request starter working capital.',
      overview: 'Helps street vendors, small shopkeepers, and independent workers borrow small business amounts at fair interest rates without pledging property.',
      purpose: 'To help small earners keep stock running, grow income, and avoid high-interest private debt.',
      benefitHighlight: 'Subsidized interest on small working loans',
      benefits: [
        'No property collateral required for eligible small loans.',
        'Subsidized interest rate with clear monthly repayment plan.',
        'Builds a formal credit record for future business needs.',
      ],
      officialLinks: [
        OfficialLink(label: 'Micro-Credit Portal', url: 'https://example.gov/micro-credit', note: 'Check loan tiers and submit form'),
        OfficialLink(label: 'Repayment Calculator Info', url: 'https://example.gov/micro-credit/guide', note: 'Understand interest and timelines'),
      ],
      eligibilitySummary: 'Small vendors & self-employed workers with ID proof.',
      applicationMode: 'Online',
      estimatedWeeks: 3,
      tags: ['Business', 'Low Income'],
      eligibility: [
        'Active small vendor, artisan, or self-employed worker.',
        'Valid bank account and mobile number for repayment alerts.',
      ],
      requiredDocuments: [
        'Government photo ID',
        'Bank passbook or account statement',
        'Local trade or vendor certificate',
      ],
      applicationSteps: [
        'Check your eligible working-capital tier.',
        'Submit the simplified online application form.',
        'Complete bank verification to receive loan disbursement.',
      ],
      estimatedTimeline: '2–4 weeks for disbursement',
      officialPortal: 'https://example.gov/micro-credit',
    ),
  ];

  static const List<ServiceProcedure> services = [
    ServiceProcedure(
      id: 'service-address-update',
      title: 'Address Update Procedure (Sample)',
      agency: 'Citizen Identity Bureau',
      categoryId: 'financial_assistance',
      summary: 'Step-by-step walkthrough for updating your registered residential address without missed documents.',
      mode: ServiceMode.hybrid,
      feeSummary: 'Standard processing fee applies',
      estimatedTime: '7–14 business days',
      requiredDocuments: [
        'Current government photo ID',
        'Recent utility bill, lease agreement, or bank statement',
        'Registered mobile number for OTP confirmation',
      ],
      steps: [
        'Review accepted proof-of-address documents.',
        'Fill in the updated address matching your proof word-for-word.',
        'Upload a clear scan or visit an authorized service center.',
        'Save the tracking reference number after fee payment.',
        'Download the updated document after approval notification.',
      ],
      officeNote: 'Bring original documents if choosing in-person verification.',
    ),
    ServiceProcedure(
      id: 'service-income-cert',
      title: 'Income Certificate Application (Sample)',
      agency: 'Revenue & Civil Services Office',
      categoryId: 'financial_assistance',
      summary: 'Clear sequence covering document prep, submission, and officer verification for income certificates.',
      mode: ServiceMode.online,
      feeSummary: 'Nominal statutory fee',
      estimatedTime: '10–21 business days',
      requiredDocuments: [
        'Identity proof',
        'Address proof',
        'Salary slip or self-declaration of annual income',
        'Passport-size photograph',
      ],
      steps: [
        'Select the purpose (scholarship, housing, or general welfare).',
        'Enter household member and annual income details accurately.',
        'Attach signed declaration and supporting income documents.',
        'Complete submission and note the application ID.',
        'Download the signed certificate once issued.',
      ],
      officeNote: 'Ensure names match across all attached certificates.',
    ),
    ServiceProcedure(
      id: 'service-skill-enroll',
      title: 'Vocational Training Registration (Sample)',
      agency: 'Department of Skill Development',
      categoryId: 'employment',
      summary: 'Overview of how to find accredited training centers, check seats, and enroll in short-term courses.',
      mode: ServiceMode.hybrid,
      feeSummary: 'Free or subsidized for eligible applicants',
      estimatedTime: '1–2 weeks to confirm batch',
      requiredDocuments: [
        'Government photo ID',
        'Highest education certificate',
        'Recent photograph',
      ],
      steps: [
        'Browse accredited courses aligned to your location.',
        'Check minimum age and schooling requirements.',
        'Register interest online or at the nearest center.',
        'Confirm batch schedule and carry originals on day one.',
      ],
      officeNote: 'Confirm whether toolkits or travel stipends apply before starting.',
    ),
  ];

  static const List<FaqItem> faqs = [
    FaqItem(
      id: 'faq-1',
      topic: 'General',
      question: 'Are the entries shown right now final government data?',
      answer:
          'No. BENIVO currently includes clearly labeled sample entries to demonstrate layout, categories, navigation, and offline features. Always verify final details with official notices.',
    ),
    FaqItem(
      id: 'faq-2',
      topic: 'Documents',
      question: 'Why should names match across every document?',
      answer:
          'Most verification delays happen because of spelling differences, initials, or outdated addresses between ID proof, bank records, and certificates.',
    ),
    FaqItem(
      id: 'faq-3',
      topic: 'Offline Use',
      question: 'Does BENIVO work without an internet connection?',
      answer:
          'Yes. Saved bookmarks, recently viewed guides, theme preferences, and bundled guidance are stored locally on your device for quick offline reference.',
    ),
  ];

  static GovernmentScheme? schemeById(String id) {
    for (final scheme in schemes) {
      if (scheme.id == id) return scheme;
    }
    return null;
  }

  static ServiceProcedure? serviceById(String id) {
    for (final service in services) {
      if (service.id == id) return service;
    }
    return null;
  }

  static CategoryItem? categoryById(String id) {
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  static List<GovernmentScheme> schemesInCategory(String categoryId) {
    if (categoryId == AppConstants.categoryAll) return schemes;
    return schemes.where((s) => s.categoryId == categoryId).toList();
  }

  static String categoryLabel(String categoryId) {
    return categoryById(categoryId)?.label ?? 'General';
  }
}
