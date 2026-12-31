import 'package:material_ui/material_ui.dart';

import '../models/faq_item.dart';

class FaqTopicGroup {
  const FaqTopicGroup({
    required this.id,
    required this.label,
    required this.icon,
  });

  final String id;
  final String label;
  final IconData icon;
}

/// Plain-language FAQs organized by topic: Eligibility, Benefits, Documents,
/// Application Procedures, and Important Instructions.
abstract final class FaqDataService {
  static const String topicAll = 'All';

  static const List<FaqTopicGroup> topics = [
    FaqTopicGroup(id: 'Eligibility', label: 'Eligibility', icon: Icons.checklist_rounded),
    FaqTopicGroup(id: 'Benefits', label: 'Benefits', icon: Icons.verified_rounded),
    FaqTopicGroup(id: 'Documents', label: 'Documents', icon: Icons.folder_copy_outlined),
    FaqTopicGroup(
      id: 'Application Procedures',
      label: 'Application Procedures',
      icon: Icons.route_rounded,
    ),
    FaqTopicGroup(
      id: 'Important Instructions',
      label: 'Important Instructions',
      icon: Icons.info_outline_rounded,
    ),
  ];

  static const List<FaqItem> faqs = [
    // Eligibility
    FaqItem(
      id: 'faq-elig-1',
      topic: 'Eligibility',
      question: 'How do I know if I qualify for a government scheme?',
      answer:
          'Check the five main rules listed on each scheme page: age limit, household income, occupation, location, and any special conditions. If all five match your situation, you may qualify.',
    ),
    FaqItem(
      id: 'faq-elig-2',
      topic: 'Eligibility',
      question: 'Can I apply for more than one scheme at the same time?',
      answer:
          'Often yes, if the schemes cover different needs (for example, a health card and an education scholarship). However, some schemes do not allow receiving two similar benefits for the exact same purpose.',
    ),
    FaqItem(
      id: 'faq-elig-3',
      topic: 'Eligibility',
      question: 'What if my family income changed recently?',
      answer:
          'Apply using a current-year income certificate issued by your local revenue office or citizen portal so the review reflects your latest household income.',
    ),

    // Benefits
    FaqItem(
      id: 'faq-ben-1',
      topic: 'Benefits',
      question: 'How are financial benefits usually paid?',
      answer:
          'Most scholarships, pensions, and subsidies are sent directly to your linked bank account (Direct Benefit Transfer). Make sure your bank account is active and in your name.',
    ),
    FaqItem(
      id: 'faq-ben-2',
      topic: 'Benefits',
      question: 'How long does it take to receive benefits after approval?',
      answer:
          'Timelines vary by scheme—simple health cards may be issued in 1–2 weeks, while housing or scholarship verifications can take 4–12 weeks. Each scheme page shows an estimated timeline.',
    ),
    FaqItem(
      id: 'faq-ben-3',
      topic: 'Benefits',
      question: 'Do I have to repay a government grant or subsidy?',
      answer:
          'Grants, scholarships, pensions, and subsidies generally do not need to be repaid if used for the approved purpose. Only micro-loans or working-capital loans require scheduled repayment.',
    ),

    // Documents
    FaqItem(
      id: 'faq-doc-1',
      topic: 'Documents',
      question: 'Why should my name match across every document?',
      answer:
          'Most verification delays happen because of spelling differences, missing middle names, or initials between your photo ID, bank passbook, and certificates.',
    ),
    FaqItem(
      id: 'faq-doc-2',
      topic: 'Documents',
      question: 'What if I do not have a scanner for online uploads?',
      answer:
          'You can take a clear, flat photo in good daylight against a plain surface, making sure all four corners and text are sharp and readable, or scan at a local citizen service center.',
    ),
    FaqItem(
      id: 'faq-doc-3',
      topic: 'Documents',
      question: 'Should I carry original documents for in-person visits?',
      answer:
          'Yes. Always bring your original documents along with one clean set of photocopies so staff can verify your copies on the spot and return your originals immediately.',
    ),

    // Application Procedures
    FaqItem(
      id: 'faq-proc-1',
      topic: 'Application Procedures',
      question: 'Can I apply offline if I am not comfortable using a website?',
      answer:
          'Yes. Many services allow in-person applications at municipal offices, village desks, or authorized citizen service centers. Use the Offline Process tab in Application Guidance for step-by-step help.',
    ),
    FaqItem(
      id: 'faq-proc-2',
      topic: 'Application Procedures',
      question: 'What should I do right after submitting my application?',
      answer:
          'Save or write down your application / acknowledgment number immediately. You will need that number to track progress or download your approved certificate later.',
    ),
    FaqItem(
      id: 'faq-proc-3',
      topic: 'Application Procedures',
      question: 'What if I made a mistake after submitting my form?',
      answer:
          'Check if the official portal offers a correction window before verification closes. Otherwise, contact the listed department helpdesk with your acknowledgment number.',
    ),

    // Important Instructions
    FaqItem(
      id: 'faq-inst-1',
      topic: 'Important Instructions',
      question: 'How can I verify that a website is an official government portal?',
      answer:
          'Check the web address carefully—official portals typically end in .gov or .gov.in and use https://. Never enter personal details on look-alike websites or links from unknown messages.',
    ),
    FaqItem(
      id: 'faq-inst-2',
      topic: 'Important Instructions',
      question: 'Should I ever share my OTP, PIN, or pay extra unofficial fees?',
      answer:
          'No. Never share your OTP, bank PIN, or password with anyone—including people claiming to be officials. Pay only the official posted fee and always collect a receipt.',
    ),
    FaqItem(
      id: 'faq-inst-3',
      topic: 'Important Instructions',
      question: 'Does BENIVO work offline without internet access?',
      answer:
          'Yes. All guides, checklists, FAQs, bookmarks, and recently viewed items are stored locally on your device so you can read them anytime.',
    ),
  ];

  static List<FaqItem> filter({required String topic, required String query}) {
    final normalized = query.trim().toLowerCase();
    return faqs.where((item) {
      if (topic != topicAll && item.topic != topic) return false;
      if (normalized.isNotEmpty) {
        final haystack = '${item.question} ${item.answer} ${item.topic}'.toLowerCase();
        if (!haystack.contains(normalized)) return false;
      }
      return true;
    }).toList();
  }
}
