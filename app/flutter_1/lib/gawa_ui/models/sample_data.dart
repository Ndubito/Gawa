import 'bill.dart';
import 'group_member.dart';

/// All static content, lifted verbatim from `src/App.tsx`. The app has no
/// backend; these are the fixed demo values the prototype displays.

/// The `bills` array from App.tsx.
const List<Bill> kBills = [
  Bill(
    name: 'Wanjiku',
    item: 'Kilimani flat rent',
    amount: 'KES 28,000',
    date: '2 days overdue',
    kind: 'overdue',
    avatar: 0,
  ),
  Bill(
    name: 'Amina',
    item: 'Dinner at Cultiva',
    amount: 'KES 1,850',
    date: 'Due today',
    kind: 'today',
    avatar: 1,
  ),
  Bill(
    name: 'Otieno',
    item: 'Family Netflix',
    amount: 'KES 550',
    date: 'Due 14 Jun',
    kind: 'soon',
    avatar: 2,
  ),
  Bill(
    name: 'Kiprop',
    item: 'Diani trip',
    amount: 'KES 4,200',
    date: 'Due 19 Jun',
    kind: 'upcoming',
    avatar: 3,
  ),
];

/// Group names shown in the Home group switcher (first is the default).
const List<String> kGroupNames = [
  'All groups',
  'Family Netflix',
  'Kilimani flat',
  'Diani trip',
];

/// Home balance figures per group: [net, owe, owed] — the `balances` map.
const Map<String, List<String>> kBalances = {
  'All groups': ['+ KES 7,350', 'KES 2,400', 'KES 9,750'],
  'Family Netflix': ['KES 550', 'KES 550', 'KES 0'],
  'Kilimani flat': ['KES 2,000', 'KES 2,000', 'KES 0'],
  'Diani trip': ['+ KES 4,200', 'KES 0', 'KES 4,200'],
};

/// Members on the Group screen.
const List<GroupMember> kGroupMembers = [
  GroupMember(name: 'Malaika', status: 'You', tone: 2, share: 'KES 550'),
  GroupMember(name: 'Wanjiku', status: 'Owner', tone: 0, share: 'KES 550'),
  GroupMember(name: 'Otieno', status: 'Paid', tone: 1, share: 'KES 550'),
  GroupMember(name: 'Amina', status: 'Pending invite', tone: 3, share: '—'),
];

/// Product-coverage rows shown in the design-system panel (`specs`).
const List<List<String>> kSystemSpecs = [
  ['Onboarding', 'Pay → share → get paid back, with segmented-circle storytelling.'],
  ['Sign in', 'Kenyan +254 phone entry and six auto-advancing code cells.'],
  ['Invitations', 'Warm invite card from Mary with clear accept and decline actions.'],
  ['Add expense', 'Spring sheet with amount, 1/3/7/14-day chips and participant picker.'],
  ['New subscription', 'Monthly date selection and live per-person share preview.'],
  ['Pay with M-Pesa', 'Direct payment handoff, confirmation code and whole-circle celebration.'],
  ['Reminders', 'Inbox and gentle push states: upcoming, due today and overdue.'],
  ['Profile', 'Identity, phone, appearance and notification preferences.'],
];
