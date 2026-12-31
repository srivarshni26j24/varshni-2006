import '../models/eligibility_info.dart';

/// Sample structured eligibility profiles with plain-language examples
/// covering age, income, occupation, location, and other conditions.
abstract final class EligibilityDataService {
  static const Map<String, EligibilityDetails> _profiles = {
    'scheme-edu-scholarship': EligibilityDetails(
      ageRequirement: 'Usually 17–25 years for undergraduate or postgraduate study.',
      incomeCriteria: 'Annual family income below the published scholarship limit (sample guide).',
      occupation: 'Full-time student enrolled in an accredited college or university.',
      location: 'Permanent resident of the eligible state or region.',
      otherConditions: 'Minimum academic grade & active bank account in the student name.',
      examples: [
        EligibilityExample(
          scenario: 'Maya (19) is a full-time college student from a modest-income family with good grades.',
          likelyQualifies: true,
          reason: 'She meets age, student enrollment, income, and academic conditions.',
        ),
        EligibilityExample(
          scenario: 'Arjun (21) is studying full-time in a non-recognized coaching course.',
          likelyQualifies: false,
          reason: 'The program requires enrollment in an accredited college or university.',
        ),
      ],
    ),
    'scheme-edu-school-kit': EligibilityDetails(
      ageRequirement: 'School-age learners, typically 6–18 years.',
      incomeCriteria: 'Priority given to low- and middle-income households.',
      occupation: 'Full-time student at a public or government-aided school.',
      location: 'Enrolled in a recognized school within the district.',
      otherConditions: 'Meets minimum classroom attendance during the academic term.',
      examples: [
        EligibilityExample(
          scenario: 'Ravi (14) attends a public high school with regular attendance.',
          likelyQualifies: true,
          reason: 'Public school enrollment and attendance match the core rules.',
        ),
        EligibilityExample(
          scenario: 'Neha (15) stopped attending classes before the term distribution date.',
          likelyQualifies: false,
          reason: 'Applicants must be actively enrolled with required attendance.',
        ),
      ],
    ),
    'scheme-agri-income': EligibilityDetails(
      ageRequirement: 'Adult farmer, 18 years or older.',
      incomeCriteria: 'No fixed cap for basic small-farmer tier, excluding specified high-income taxpayers.',
      occupation: 'Small or marginal farmer cultivating land.',
      location: 'Agricultural land located within the registered rural jurisdiction.',
      otherConditions: 'Land record verified and bank account linked for direct benefit transfer.',
      examples: [
        EligibilityExample(
          scenario: 'Suresh (42) farms a small registered plot and has an active linked bank account.',
          likelyQualifies: true,
          reason: 'He satisfies adult age, farmer occupation, and verified land record rules.',
        ),
        EligibilityExample(
          scenario: 'Kiran (38) works solely in an office job and does not cultivate land.',
          likelyQualifies: false,
          reason: 'This benefit is intended specifically for registered landholding farmers.',
        ),
      ],
    ),
    'scheme-agri-insurance': EligibilityDetails(
      ageRequirement: '18 years and older.',
      incomeCriteria: 'Open to eligible farmers regardless of income bracket.',
      occupation: 'Owner-farmer or registered tenant cultivator.',
      location: 'Cultivating crops inside a notified insurance district.',
      otherConditions: 'Enrolled before the seasonal sowing cutoff date.',
      examples: [
        EligibilityExample(
          scenario: 'Meena (36) grows a notified grain crop and enrolls before the sowing deadline.',
          likelyQualifies: true,
          reason: 'Notified crop, district location, and timely enrollment all qualify.',
        ),
        EligibilityExample(
          scenario: 'Dev (45) tries to buy insurance two months after the deadline passed.',
          likelyQualifies: false,
          reason: 'Applications must be submitted inside the published seasonal window.',
        ),
      ],
    ),
    'scheme-health-cover': EligibilityDetails(
      ageRequirement: 'No age limit — covers children, adults, and seniors in the family.',
      incomeCriteria: 'Household listed within the eligible welfare or income threshold.',
      occupation: 'Open to all occupations for qualifying families.',
      location: 'Resident household in the participating region.',
      otherConditions: 'Valid family card and ID verification completed for each member.',
      examples: [
        EligibilityExample(
          scenario: 'A family of four holding a valid welfare household card with updated IDs.',
          likelyQualifies: true,
          reason: 'The entire household meets welfare listing and identity verification rules.',
        ),
        EligibilityExample(
          scenario: 'A visitor traveling temporarily without local household registration.',
          likelyQualifies: false,
          reason: 'Coverage requires resident household registration.',
        ),
      ],
    ),
    'scheme-health-maternal': EligibilityDetails(
      ageRequirement: 'All ages welcome (preventive checks focus on adults & seniors).',
      incomeCriteria: 'No strict income limit for basic public clinic screenings.',
      occupation: 'Open to everyone.',
      location: 'Available at participating local public wellness clinics.',
      otherConditions: 'Bring valid photo ID and prior prescription for repeat medicines.',
      examples: [
        EligibilityExample(
          scenario: 'Lakshmi (63) visits her nearby public wellness clinic for a blood pressure check.',
          likelyQualifies: true,
          reason: 'Basic preventive screenings are open to local residents of all ages.',
        ),
        EligibilityExample(
          scenario: 'A patient requesting restricted prescription medicines without a doctor note.',
          likelyQualifies: false,
          reason: 'Repeat or specialized medicines require a valid prescription.',
        ),
      ],
    ),
    'scheme-emp-skill': EligibilityDetails(
      ageRequirement: 'Typically 18–35 years (varies slightly by trade).',
      incomeCriteria: 'Open to all; stipends prioritize low-income learners.',
      occupation: 'Unemployed youth, students, or workers seeking new skills.',
      location: 'Resident near an accredited training center.',
      otherConditions: 'Meets minimum schooling level for the chosen practical trade.',
      examples: [
        EligibilityExample(
          scenario: 'Aarav (22) finished high school and wants free computer or electrical training.',
          likelyQualifies: true,
          reason: 'He meets age, schooling, and job-seeker criteria for accredited courses.',
        ),
        EligibilityExample(
          scenario: 'Someone applying for a trade that requires a completed certificate they do not yet have.',
          likelyQualifies: false,
          reason: 'Each course specifies a basic starting education requirement.',
        ),
      ],
    ),
    'scheme-emp-apprentice': EligibilityDetails(
      ageRequirement: 'Usually 18–28 years.',
      incomeCriteria: 'No family income cap required.',
      occupation: 'Recent trade, diploma, or college graduate.',
      location: 'Eligible employers located across participating states.',
      otherConditions: 'Must not have completed a prior apprenticeship under the same scheme.',
      examples: [
        EligibilityExample(
          scenario: 'Priya (23) just completed her diploma and creates her job-seeker profile.',
          likelyQualifies: true,
          reason: 'Recent graduation and first-time apprenticeship status qualify.',
        ),
        EligibilityExample(
          scenario: 'Rohan (27) already completed this same apprenticeship two years ago.',
          likelyQualifies: false,
          reason: 'The program is designed as a one-time first-job pathway.',
        ),
      ],
    ),
    'scheme-women-enterprise': EligibilityDetails(
      ageRequirement: 'Adult women aged 18–60 years.',
      incomeCriteria: 'Priority for low- and moderate-income households.',
      occupation: 'Self-employed women, artisans, or self-help group members.',
      location: 'Urban or rural resident in the implementing district.',
      otherConditions: 'Active bank account and a simple plan for the home or local business.',
      examples: [
        EligibilityExample(
          scenario: 'Kavita (32) runs a small tailoring business and wants modest equipment funds.',
          likelyQualifies: true,
          reason: 'She fits the age, occupation, and small-enterprise support goals.',
        ),
        EligibilityExample(
          scenario: 'An applicant without a business plan or group membership outline.',
          likelyQualifies: false,
          reason: 'A simple plan of what the funds will be used for is required.',
        ),
      ],
    ),
    'scheme-women-maternal': EligibilityDetails(
      ageRequirement: '19 years or older (per standard sample guidance).',
      incomeCriteria: 'Focused on eligible households without paid maternity leave.',
      occupation: 'Expecting or new mothers in informal or home-based work.',
      location: 'Registered at a local public primary health clinic.',
      otherConditions: 'Complete scheduled prenatal visits and hold an active bank account.',
      examples: [
        EligibilityExample(
          scenario: 'Ananya (26) registers early at her local clinic and attends her checkups.',
          likelyQualifies: true,
          reason: 'Early registration and clinic milestones fulfill the criteria.',
        ),
        EligibilityExample(
          scenario: 'An applicant who already receives full paid maternity benefit from another public scheme.',
          likelyQualifies: false,
          reason: 'Double benefits for the same purpose are generally not allowed.',
        ),
      ],
    ),
    'scheme-housing-assist': EligibilityDetails(
      ageRequirement: 'Adult applicant, 18 years or older.',
      incomeCriteria: 'Annual household income within the published affordable-housing band.',
      occupation: 'Open to salaried, self-employed, and rural households.',
      location: 'Urban or rural area covered by the housing mission.',
      otherConditions: 'Household must not already own a permanent registered dwelling.',
      examples: [
        EligibilityExample(
          scenario: 'A young couple living in a rented room who have never owned a home.',
          likelyQualifies: true,
          reason: 'First-time buyer status and eligible household income qualify.',
        ),
        EligibilityExample(
          scenario: 'A family that already owns a permanent concrete house in the applicant name.',
          likelyQualifies: false,
          reason: 'Assistance targets families without an existing permanent home.',
        ),
      ],
    ),
    'scheme-housing-utility': EligibilityDetails(
      ageRequirement: 'Adult homeowner, 18 years or older.',
      incomeCriteria: 'Open to residential homeowners (higher subsidies for smaller systems).',
      occupation: 'Open to all occupations.',
      location: 'Residential property with an active legal electricity connection.',
      otherConditions: 'Roof installation must be completed by an approved vendor.',
      examples: [
        EligibilityExample(
          scenario: 'Farid (49) owns a house with an active power bill and hires an approved installer.',
          likelyQualifies: true,
          reason: 'Ownership, active connection, and approved vendor meet all rules.',
        ),
        EligibilityExample(
          scenario: 'Installing panels through an unlisted seller before applying.',
          likelyQualifies: false,
          reason: 'Subsidy requires prior registration and an approved vendor.',
        ),
      ],
    ),
    'scheme-fin-pension': EligibilityDetails(
      ageRequirement: '60 years or older (exact age varies by welfare category).',
      incomeCriteria: 'Annual income within the published welfare limit.',
      occupation: 'Retired or senior residents without another regular government pension.',
      location: 'Permanent resident of the participating state or municipality.',
      otherConditions: 'Valid age proof and annual life/identity verification.',
      examples: [
        EligibilityExample(
          scenario: 'Gopal (67) is a permanent resident with no government pension and modest savings.',
          likelyQualifies: true,
          reason: 'Age, residence, and income conditions all match the pension rules.',
        ),
        EligibilityExample(
          scenario: 'Mohan (54) applies before reaching the minimum senior age limit.',
          likelyQualifies: false,
          reason: 'Applicants must meet the age criterion before enrolling.',
        ),
      ],
    ),
    'scheme-fin-microloan': EligibilityDetails(
      ageRequirement: '18 years or older.',
      incomeCriteria: 'Small-scale earners seeking modest working capital.',
      occupation: 'Street vendors, artisans, shopkeepers, and self-employed workers.',
      location: 'Operating locally with a verified trade or vendor ID.',
      otherConditions: 'Active bank account and linked mobile number for repayment alerts.',
      examples: [
        EligibilityExample(
          scenario: 'Salim (35) runs a neighborhood vegetable stall with a local vendor card.',
          likelyQualifies: true,
          reason: 'His active small trade and verified ID align with micro-credit rules.',
        ),
        EligibilityExample(
          scenario: 'A large registered corporation asking for a commercial expansion loan.',
          likelyQualifies: false,
          reason: 'Micro-credit supports small individual and family businesses.',
        ),
      ],
    ),
  };

  static EligibilityDetails forSchemeId(String schemeId) {
    return _profiles[schemeId] ??
        const EligibilityDetails(
          ageRequirement: 'Varies by scheme (typically 18+ for adult applicants).',
          incomeCriteria: 'Check the published household income threshold.',
          occupation: 'Open to qualifying groups listed in the scheme notice.',
          location: 'Must reside in the participating state or district.',
          otherConditions: 'Valid identity proof and matching bank account details.',
          examples: [
            EligibilityExample(
              scenario: 'A resident who satisfies all listed rules with matching documents.',
              likelyQualifies: true,
              reason: 'Meeting core criteria and preparing valid proof speeds up approval.',
            ),
          ],
        );
  }
}
