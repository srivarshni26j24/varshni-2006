import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../models/category_item.dart';
import '../models/faq_item.dart';
import '../models/scheme_model.dart';
import '../models/service_procedure_model.dart';

/// Sample seed catalog powering the Phase 1 foundation screens and navigation.
/// Replace or expand with verified regional datasets in later phases.
abstract final class SeedCatalogService {
  static const List<CategoryItem> categories = [
    CategoryItem(
      id: AppConstants.categoryAll,
      label: 'All',
      icon: Icons.grid_view_rounded,
      description: 'Browse all schemes and services',
    ),
    CategoryItem(
      id: 'education',
      label: 'Education',
      icon: Icons.school_outlined,
      description: 'Scholarships, grants, and student support',
    ),
    CategoryItem(
      id: 'health',
      label: 'Health',
      icon: Icons.health_and_safety_outlined,
      description: 'Medical coverage and wellness benefits',
    ),
    CategoryItem(
      id: 'housing',
      label: 'Housing',
      icon: Icons.home_work_outlined,
      description: 'Home assistance and utility connections',
    ),
    CategoryItem(
      id: 'identity',
      label: 'ID & Records',
      icon: Icons.badge_outlined,
      description: 'Certificates, address updates, and IDs',
    ),
    CategoryItem(
      id: 'livelihood',
      label: 'Livelihood',
      icon: Icons.work_outline_rounded,
      description: 'Skill training, micro-credit, and support',
    ),
  ];

  static const List<GovernmentScheme> schemes = [
    GovernmentScheme(
      id: 'scheme-edu-scholarship',
      title: 'Higher Education Merit Scholarship (Sample)',
      department: 'Department of Higher Education',
      categoryId: 'education',
      summary: 'Placeholder entry illustrating how tuition assistance and stipend details are simplified.',
      benefitHighlight: 'Annual tuition & book allowance',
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
      id: 'scheme-health-cover',
      title: 'Family Health Coverage Card (Sample)',
      department: 'Ministry of Public Health',
      categoryId: 'health',
      summary: 'Example scheme record showing cashless hospital coverage guidance in plain language.',
      benefitHighlight: 'Cashless treatment at empaneled hospitals',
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
      id: 'scheme-housing-assist',
      title: 'Affordable Housing Subsidy Guide (Sample)',
      department: 'Urban & Rural Housing Mission',
      categoryId: 'housing',
      summary: 'Sample guide organizing home construction or upgrade grant rules into simple checkpoints.',
      benefitHighlight: 'Interest or construction subsidy',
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
  ];

  static const List<ServiceProcedure> services = [
    ServiceProcedure(
      id: 'service-address-update',
      title: 'Address Update Procedure (Sample)',
      agency: 'Citizen Identity Bureau',
      categoryId: 'identity',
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
      categoryId: 'identity',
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
      categoryId: 'livelihood',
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
          'No. This Phase 1 foundation uses clearly labeled sample entries to validate project structure, navigation, theming, and local persistence. Verified scheme data will be loaded in the next phases.',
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
          'Yes. Saved bookmarks, theme preferences, and bundled guidance are stored locally on your device for quick offline reference.',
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

  static String categoryLabel(String categoryId) {
    for (final category in categories) {
      if (category.id == categoryId) return category.label;
    }
    return 'General';
  }
}
