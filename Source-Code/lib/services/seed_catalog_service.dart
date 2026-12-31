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
      benefitHighlight: 'Annual tuition & book allowance',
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
      benefitHighlight: 'Free textbooks & subsidized study tablet',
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
      benefitHighlight: 'Seasonal direct income assistance',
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
      benefitHighlight: 'Coverage for weather & yield loss',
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
      benefitHighlight: 'Cashless treatment at empaneled hospitals',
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
      benefitHighlight: 'Free screening & subsidized medicines',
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
      benefitHighlight: 'Free training & completion certificate',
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
      benefitHighlight: 'Monthly on-the-job training stipend',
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
      benefitHighlight: 'Low-interest starter support & mentoring',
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
      benefitHighlight: 'Direct nutrition grant & prenatal visits',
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
      benefitHighlight: 'Interest or construction subsidy',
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
      benefitHighlight: 'Partial subsidy on rooftop solar setup',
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
      benefitHighlight: 'Monthly direct pension transfer',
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
      benefitHighlight: 'Subsidized interest on small working loans',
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
