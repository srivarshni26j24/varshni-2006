import 'package:material_ui/material_ui.dart';

import '../models/document_info.dart';

/// Maps scheme document names to clear, plain-language guidance covering
/// why each document is needed, where to obtain it, and how to prepare it.
abstract final class DocumentDataService {
  static DocumentGuideItem describe(String rawName) {
    final lower = rawName.toLowerCase();

    if (lower.contains('income')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.receipt_long_rounded,
        whyNeeded: 'Confirms your household falls within the scheme income limit.',
        whereToGet: 'Local revenue office, municipal citizen portal, or authorized service center.',
        howToPrepare: 'Make sure the certificate is valid for the current year and shows exact annual income with an official stamp or digital signature.',
      );
    }
    if (lower.contains('bank') || lower.contains('passbook')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.account_balance_rounded,
        whyNeeded: 'Allows approved scholarships, subsidies, or pensions to be transferred directly to you.',
        whereToGet: 'Your bank branch or official mobile/internet banking app.',
        howToPrepare: 'Scan the first page showing your full name, account number, and branch IFSC code clearly. Check that the account is active.',
      );
    }
    if (lower.contains('land') || lower.contains('property') || lower.contains('ownership') || lower.contains('tenant')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.landscape_rounded,
        whyNeeded: 'Proves legal ownership, cultivation right, or plot eligibility for agriculture or housing support.',
        whereToGet: 'Village/land revenue office or the state land records website.',
        howToPrepare: 'Download or copy the latest updated record showing matching owner/cultivator name and survey or plot number.',
      );
    }
    if (lower.contains('sowing') || lower.contains('crop')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.agriculture_rounded,
        whyNeeded: 'Confirms the exact crop planted this season for insurance coverage.',
        whereToGet: 'Local agriculture officer, village office, or cooperative desk.',
        howToPrepare: 'List crop name, area planted, and sowing date accurately before the deadline.',
      );
    }
    if (lower.contains('ration') || lower.contains('household')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.groups_rounded,
        whyNeeded: 'Lists family members linked to one household for family-based welfare benefits.',
        whereToGet: 'Food & civil supplies office or authorized distribution portal.',
        howToPrepare: 'Ensure all eligible family members appear on the card with correct spelling.',
      );
    }
    if (lower.contains('electricity') || lower.contains('utility')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.bolt_rounded,
        whyNeeded: 'Verifies an active residential power connection and consumer number.',
        whereToGet: 'Your power utility app, email bill, or printed monthly bill.',
        howToPrepare: 'Use a recent bill (within 3 months) where your name, address, and consumer ID are easy to read.',
      );
    }
    if (lower.contains('mother') || lower.contains('health card')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.health_and_safety_rounded,
        whyNeeded: 'Tracks scheduled prenatal visits, checkups, and milestone payouts.',
        whereToGet: 'Nearest primary health clinic or maternity wellness center.',
        howToPrepare: 'Carry the original card to each checkup and scan the filled registration pages clearly.',
      );
    }
    if (lower.contains('prescription')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.medication_rounded,
        whyNeeded: 'Confirms prescribed dosage for discounted repeat medicines.',
        whereToGet: 'Your treating doctor at a public clinic or hospital.',
        howToPrepare: 'Bring the most recent signed prescription showing medicine names and date.',
      );
    }
    if (lower.contains('photo') && !lower.contains('id')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.portrait_rounded,
        whyNeeded: 'Used on your application file, certificate, or issued benefit card.',
        whereToGet: 'Any local photo studio or a clear phone photo against a plain light wall.',
        howToPrepare: 'Use a recent front-facing photo with good lighting and no glare or heavy cropping.',
      );
    }
    if (lower.contains('student') || lower.contains('school') || lower.contains('enrollment') || lower.contains('mark') || lower.contains('academic') || lower.contains('education') || lower.contains('resume')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.school_rounded,
        whyNeeded: 'Confirms your current enrollment, education level, or academic standing.',
        whereToGet: 'Your school, college, university administration office, or student portal.',
        howToPrepare: 'Keep both the front and back scanned cleanly, showing official seal, roll number, and passing year.',
      );
    }
    if (lower.contains('self-help') || lower.contains('business') || lower.contains('activity') || lower.contains('trade') || lower.contains('vendor')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.storefront_rounded,
        whyNeeded: 'Verifies your small enterprise, vendor status, or group membership.',
        whereToGet: 'Local municipal trade desk, community welfare center, or your self-help group coordinator.',
        howToPrepare: 'Write a short 1-page outline of what your work sells, estimated cost, and how the support helps.',
      );
    }
    if (lower.contains('age') || lower.contains('birth')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.cake_rounded,
        whyNeeded: 'Proves you meet the minimum or maximum age requirement for the scheme.',
        whereToGet: 'Municipal birth registry, school leaving record, or government photo ID office.',
        howToPrepare: 'Confirm the date of birth matches your bank record and photo ID exactly.',
      );
    }
    if (lower.contains('address') || lower.contains('residence')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.location_on_rounded,
        whyNeeded: 'Confirms you currently live inside the eligible state, city, or district.',
        whereToGet: 'Utility provider, bank statement, rental agreement, or government ID portal.',
        howToPrepare: 'Check that house number, street, and postal code match your form word-for-word.',
      );
    }
    if (lower.contains('id') || lower.contains('identity')) {
      return DocumentGuideItem(
        name: rawName,
        icon: Icons.badge_rounded,
        whyNeeded: 'Confirms who you are and prevents duplicate or incorrect applications.',
        whereToGet: 'Authorized citizen identity center or national ID portal.',
        howToPrepare: 'Scan both sides flat with all corners visible, no flash glare, and matching name spelling.',
      );
    }

    return DocumentGuideItem(
      name: rawName,
      icon: Icons.description_outlined,
      whyNeeded: 'Supports verification of your details during application review.',
      whereToGet: 'The issuing government office or official department portal.',
      howToPrepare: 'Keep a clear digital copy (PDF or JPG) plus the original paper if applying in person.',
    );
  }
}
