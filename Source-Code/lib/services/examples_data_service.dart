import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../models/practical_example.dart';

/// Fictional, plain-language case studies demonstrating how everyday people
/// check eligibility, prepare documents, and complete government applications.
abstract final class ExamplesDataService {
  static const List<PracticalExample> examples = [
    PracticalExample(
      id: 'ex-edu-anita',
      categoryId: 'education',
      title: 'Applying for a College Merit Scholarship',
      personaName: 'Anita (Fictional Student, Age 19)',
      personaRole: 'First-year college student from a modest-income household',
      schemeTitle: 'Higher Education Merit Scholarship (Sample)',
      icon: Icons.school_rounded,
      eligibilitySituation:
          'Anita is enrolled full-time in an accredited college, scored 82% in high school, and her family income is below the published limit.',
      likelyQualifies: true,
      eligibilityReason:
          'She meets the student enrollment, academic standing, age, and household income rules.',
      documentPreparation: [
        'She noticed her school mark sheet used "Anita K." while her bank passbook said "Anita Kumari", so she requested a corrected bank passbook first.',
        'She obtained a current-year income certificate from the local revenue portal.',
        'She scanned her student ID, enrollment letter, and mark sheet into clear PDF files under 1 MB each.',
      ],
      procedureDemo: [
        'Opened the official scholarship portal and registered with her own mobile number.',
        'Entered her name and date of birth exactly as printed on her photo ID.',
        'Uploaded the 4 prepared documents and checked the preview before clicking Submit.',
        'Saved the acknowledgment number in her notebook to track verification status.',
      ],
      keyTakeaway:
          'Fixing a small name mismatch before applying prevents weeks of verification delay.',
    ),
    PracticalExample(
      id: 'ex-agri-ramesh',
      categoryId: 'agriculture',
      title: 'Enrolling in Seasonal Farmer Income Support',
      personaName: 'Ramesh (Fictional Farmer, Age 46)',
      personaRole: 'Smallholder cultivating 1.5 acres of family farmland',
      schemeTitle: 'Small Farmer Income Support Guide (Sample)',
      icon: Icons.agriculture_rounded,
      eligibilitySituation:
          'Ramesh farms a small registered plot in his village and holds an active bank account linked to his photo ID.',
      likelyQualifies: true,
      eligibilityReason:
          'He satisfies adult age, active farmer status, and verified land record criteria.',
      documentPreparation: [
        'He visited the village land-record desk to print an updated copy of his cultivation record.',
        'He checked at his bank branch that direct benefit transfers (DBT) were enabled on his account.',
        'He placed his photo ID, land paper, and passbook copy in a plastic folder for the helpdesk visit.',
      ],
      procedureDemo: [
        'Visited the authorized local agriculture helpdesk with his document folder.',
        'Verified his land parcel number and spelling with the staff member.',
        'Confirmed the OTP sent to his mobile phone to link his bank account.',
        'Collected the stamped registration slip with his reference number.',
      ],
      keyTakeaway:
          'Confirming bank DBT readiness and updated land records makes in-person enrollment fast.',
    ),
    PracticalExample(
      id: 'ex-health-farida',
      categoryId: 'health_care',
      title: 'Getting a Family Health Coverage Card',
      personaName: 'Farida (Fictional Homemaker, Age 34)',
      personaRole: 'Parent applying on behalf of a 4-member household',
      schemeTitle: 'Family Health Coverage Card (Sample)',
      icon: Icons.health_and_safety_rounded,
      eligibilitySituation:
          'Farida’s family is listed on the local welfare household register and all members have valid photo IDs.',
      likelyQualifies: true,
      eligibilityReason:
          'Household registration and identity verification cover the whole family under one card.',
      documentPreparation: [
        'She gathered the family ration card and photo IDs for all four family members.',
        'She brought a recent electricity bill as current address proof.',
        'She checked that her youngest child’s name was already added to the household card.',
      ],
      procedureDemo: [
        'Checked her household listing on the official health portal using her ID number.',
        'Visited the nearest enrollment kiosk with her family’s original IDs.',
        'Completed quick verification for each member at the counter.',
        'Downloaded the digital family health card and saved a printed copy at home.',
      ],
      keyTakeaway:
          'Verify that every family member appears on the household card before visiting the kiosk.',
    ),
    PracticalExample(
      id: 'ex-housing-sanjay',
      categoryId: 'housing',
      title: 'Checking Eligibility When You Already Own a Home',
      personaName: 'Sanjay (Fictional Shopkeeper, Age 52)',
      personaRole: 'Homeowner asking about first-time housing grants',
      schemeTitle: 'Affordable Housing Subsidy Guide (Sample)',
      icon: Icons.home_work_rounded,
      eligibilitySituation:
          'Sanjay already owns a permanent concrete house registered in his name and wants a subsidy to buy a second property.',
      likelyQualifies: false,
      eligibilityReason:
          'First-time housing subsidies require that the applicant’s household does not already own a permanent house.',
      documentPreparation: [
        'Before spending money on property paperwork, Sanjay checked the eligibility rules first.',
        'He compared the Home Solar & Utility Upgrade Aid instead, which IS open to existing homeowners.',
        'For solar aid, he kept his recent electricity bill and property tax receipt ready.',
      ],
      procedureDemo: [
        'Read the eligibility examples in BENIVO to confirm he did not qualify for first-time housing.',
        'Switched to the Home Solar & Utility Upgrade Aid guide in the Housing category.',
        'Registered his electricity consumer number online and picked an approved local installer.',
      ],
      keyTakeaway:
          'Checking eligibility first saves time and helps you pick the scheme that actually fits your situation.',
    ),
    PracticalExample(
      id: 'ex-women-meera',
      categoryId: 'women_empowerment',
      title: 'Starter Capital for a Home Tailoring Unit',
      personaName: 'Meera (Fictional Tailor, Age 31)',
      personaRole: 'Self-employed artisan expanding her home tailoring work',
      schemeTitle: 'Women Self-Help & Micro-Enterprise Aid (Sample)',
      icon: Icons.volunteer_activism_rounded,
      eligibilitySituation:
          'Meera is 31, runs a small home tailoring service, and has an active bank account in her own name.',
      likelyQualifies: true,
      eligibilityReason:
          'She meets the adult woman entrepreneur age, occupation, and local residency rules.',
      documentPreparation: [
        'She wrote a simple 1-page plan listing 2 sewing machines, fabric cost, and expected monthly earnings.',
        'She kept her photo ID, address proof, and 6-month bank passbook copy ready.',
        'She asked her local self-help group coordinator for a brief membership confirmation letter.',
      ],
      procedureDemo: [
        'Attended a 1-hour orientation session at the community welfare center.',
        'Submitted her application form with the 1-page plan and ID copies.',
        'Completed a short phone verification call with the field officer.',
        'Received approval notice and tracking number for fund disbursement.',
      ],
      keyTakeaway:
          'A clear, honest 1-page cost and income outline makes micro-enterprise applications much smoother.',
    ),
    PracticalExample(
      id: 'ex-fin-gopal',
      categoryId: 'financial_assistance',
      title: 'Enrolling in Senior Citizen Welfare Pension',
      personaName: 'Gopal (Fictional Retiree, Age 66)',
      personaRole: 'Retired carpenter living with his family',
      schemeTitle: 'Senior Citizen Welfare Pension Guide (Sample)',
      icon: Icons.account_balance_wallet_rounded,
      eligibilitySituation:
          'Gopal is 66, a permanent resident of his town, receives no other government pension, and meets the income limit.',
      likelyQualifies: true,
      eligibilityReason:
          'He meets the senior age requirement, residence condition, and welfare income criteria.',
      documentPreparation: [
        'He used his government ID card and birth record to confirm his age (66).',
        'He updated his bank passbook so his name and account status were clearly printed.',
        'He signed a simple annual income self-declaration form.',
      ],
      procedureDemo: [
        'Asked his granddaughter to help open the official welfare pension portal on a phone.',
        'Filled out the form slowly using his ID card details and uploaded clear photos of each paper.',
        'Printed the acknowledgment slip so he could remember his application number.',
        'Completed his annual identity check to start receiving monthly transfers.',
      ],
      keyTakeaway:
          'Family members can help seniors submit online forms—just keep the receipt slip safe for tracking.',
    ),
  ];

  static List<PracticalExample> byCategory(String categoryId) {
    if (categoryId == AppConstants.categoryAll) return examples;
    return examples.where((e) => e.categoryId == categoryId).toList();
  }
}
