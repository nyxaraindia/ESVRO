**# ESVRO — Day 2 Development Log**



**## Learning Objective**



**Finalise ESVRO Snap's complete initial UI design, including its dark theme, navigation, onboarding, responsive layouts and animated page transitions.**



**\*\*Date:\*\* 4 December 2026**  

**\*\*Day:\*\* 02 / UI Design**  

**\*\*Status:\*\* COMPLETED**



**---**



**# 1. UI Design Direction**



**ESVRO Snap will use a premium dark interface.**



**The design must communicate:**



**- Professionalism**

**- Simplicity**

**- Reliability**

**- Modern technology**

**- Business productivity**



**The application must be easy to operate for shopkeepers without requiring accounting knowledge.**



**## Confirmed Design Decisions**



**| Design Element | Decision |**

**|---|---|**

**| Theme | Dark premium |**

**| Navigation | Bottom navigation |**

**| Interface density | Balanced |**

**| First launch | Onboarding |**

**| Branding | ESVRO identity |**

**| Primary experience | Mobile-first |**

**| Desktop experience | Responsive Windows interface |**

**| Page transitions | Animated horizontal sliding |**

**| Navigation gestures | Tap and swipe |**



**---**



**# 2. Colour System**



**The following colours establish the initial ESVRO Snap design system.**



**| Colour | Hex Code | Purpose |**

**|---|---|---|**

**| Primary background | #080E1B | Main application background |**

**| Card background | #111D30 | Cards and panels |**

**| Elevated surface | #192840 | Buttons and elevated sections |**

**| Primary blue | #078BFA | Primary actions |**

**| Cyan accent | #00D7C9 | Brand highlights |**

**| Success green | #43E66C | Success indicators |**

**| Primary text | #F5F7FC | Main text |**

**| Secondary text | #A6B4C8 | Supporting text |**



**The ESVRO blue-cyan-green gradient should be used selectively.**



**Avoid excessive gradients.**



**---**



**# 3. Typography and Components**



**## Typography**



**- Clear and readable typography.**

**- Strong headings.**

**- Comfortable body text.**

**- Visible labels and instructions.**

**- Consistent text hierarchy.**



**## UI Components**



**- Rounded cards.**

**- Consistent icon styles.**

**- Clear action buttons.**

**- Subtle borders.**

**- Restrained shadows and animations.**

**- Large touch-friendly controls.**

**- Consistent spacing.**



**---**



**# 4. Main Navigation**



**ESVRO Snap will have five primary navigation sections.**



**## 1. Home**



**Purpose:**

**- Business overview.**

**- Quick actions.**

**- Recent activity.**

**- Record summary.**

**- Offline status.**



**## 2. Capture**



**Purpose:**

**- Camera document scanning.**

**- Gallery document import.**

**- Voice entry.**

**- Manual entry.**

**- Document review.**



**## 3. Records**



**Purpose:**

**- View saved records.**

**- Search records.**

**- Filter records.**

**- Open document previews.**

**- View record details.**

**- Access audit history.**



**## 4. Reports**



**Purpose:**

**- Business summaries.**

**- Sales summaries.**

**- Purchase summaries.**

**- Expense summaries.**

**- Exportable reports.**



**## 5. Settings**



**Purpose:**

**- Business profile.**

**- Application preferences.**

**- Language.**

**- Security.**

**- Backup.**

**- Synchronisation.**

**- Data management.**



**---**



**# 5. Animated Navigation and Page Transitions**



**## Selected approach**



**ESVRO Snap will use animated horizontal page transitions when navigating between its five main sections.**



**The application must not switch screens abruptly.**



**## Tab Navigation Animation**



**When a user selects a different bottom navigation tab:**



**- The current page slides out horizontally.**

**- The newly selected page slides into view.**

**- The selected navigation icon and label update.**

**- The active indicator animates smoothly.**



**## Directional Animation**



**| Navigation Action | Expected Animation |**

**|---|---|**

**| Home → Capture | Current page slides left; Capture enters from right |**

**| Capture → Records | Current page slides left; Records enters from right |**

**| Records → Capture | Current page slides right; Capture enters from left |**

**| Reports → Home | Current page slides right; Home enters from left |**



**The animation direction must follow the position of the selected tab.**



**## Animation Timing**



**- Target duration: 250–350 milliseconds.**

**- Use smooth easing.**

**- Avoid sudden movement.**

**- Avoid unnecessary flashing.**

**- Maintain a consistent animation experience.**



**## Swipe Navigation**



**Users must also be able to change sections by swiping horizontally.**



**- Swipe left: move to the next navigation section.**

**- Swipe right: move to the previous navigation section.**

**- Do not navigate beyond the first or last section.**

**- Update the bottom navigation selection after a successful swipe.**



**## Gesture Conflict Prevention**



**Horizontal swipes inside forms, document previews, image galleries and other interactive controls must not accidentally change the main application tab.**



**## State Preservation**



**Changing tabs must not unnecessarily reset:**



**- Scroll positions.**

**- Search queries.**

**- Selected filters.**

**- Unsaved form information.**

**- Temporary document capture progress.**



**The navigation system must preserve the state of each section wherever appropriate.**



**---**



**# 6. First-Launch Experience**



**## Selected approach: Onboarding**



**A new shopkeeper must complete an initial setup before entering the main dashboard.**



**### Onboarding sequence**



**1. ESVRO Snap welcome screen.**

**2. Introduction to the application.**

**3. Shop or business name.**

**4. Business type.**

**5. Owner or contact details.**

**6. Preferred language.**

**7. Initial application preferences.**

**8. Confirm business information.**

**9. Enter the dashboard.**



**### Important requirements**



**- Keep onboarding simple.**

**- Avoid unnecessary questions.**

**- Allow optional information to be skipped.**

**- Validate required information.**

**- Save onboarding progress locally.**

**- Do not require an internet connection for basic setup.**

**- Allow business details to be edited later.**



**---**



**# 7. Home Dashboard**



**The home dashboard will contain:**



**## Header**



**- ESVRO Snap branding.**

**- Notification access.**

**- Business workspace identification.**



**## Welcome Section**



**- Personalised greeting.**

**- Short business status message.**



**## Quick Capture**



**- Scan document.**

**- Voice entry.**

**- Manual entry.**



**## Business Overview**



**- Total records.**

**- Recent activity.**

**- Offline storage status.**



**## Recent Activity**



**- Recently captured documents.**

**- Recently created records.**

**- Record status.**



**The dashboard must prioritise frequently used actions.**



**---**



**# 8. Capture Interface**



**Capture is one of the most important sections of ESVRO Snap.**



**It must eventually support the following workflow:**



**1. Open capture.**

**2. Select camera, gallery, voice or manual entry.**

**3. Capture or import documents.**

**4. Detect document boundaries.**

**5. Crop and rotate.**

**6. Improve document readability.**

**7. Capture multiple pages.**

**8. Extract document information.**

**9. Display extracted information for verification.**

**10. Save the original document.**

**11. Save the verified business record.**

**12. Display the record in Records.**



**## Document Preservation**



**The original document must be preserved.**



**Corrections to extracted information must not silently replace the original captured document.**



**---**



**# 9. Manual and Voice Entry**



**## Manual Entry**



**Provide simple forms for:**



**- Sales.**

**- Purchases.**

**- Expenses.**

**- Payments.**

**- Other business records.**



**Forms must use understandable business language.**



**## Voice Entry**



**Provide:**



**- Voice recording controls.**

**- Recording status.**

**- Transcription.**

**- Editable extracted information.**

**- User confirmation before saving.**



**Voice recognition must not automatically create an unverified financial record.**



**---**



**# 10. Records Interface**



**The Records section will provide:**



**- Search.**

**- Filters.**

**- Record categories.**

**- Date information.**

**- Document previews.**

**- Record details.**

**- Edit history.**

**- Export options.**



**Records must preserve their original information and relevant revision history.**



**---**



**# 11. Reports Interface**



**Reports will provide understandable business summaries.**



**Initial report categories:**



**- Sales.**

**- Purchases.**

**- Expenses.**

**- Payments.**

**- General business activity.**



**Reports must support appropriate export formats.**



**---**



**# 12. Settings Interface**



**Initial settings categories:**



**- Business profile.**

**- User preferences.**

**- Language.**

**- Security.**

**- Local storage.**

**- Backup.**

**- Synchronisation.**

**- Data export.**



**---**



**# 13. Responsive Design**



**ESVRO Snap targets:**



**- Android.**

**- iOS.**

**- Windows.**



**## Mobile**



**- Bottom navigation.**

**- Touch-friendly controls.**

**- Compact cards.**

**- Single-column layouts where appropriate.**

**- Horizontal animated page transitions.**

**- Swipe navigation.**



**## Windows**



**- Responsive wider layouts.**

**- Larger content areas.**

**- Adaptable navigation.**

**- Keyboard and mouse support.**

**- Animated navigation transitions appropriate to the available screen space.**



**The interface must adapt to screen dimensions rather than simply stretching the mobile layout.**



**---**



**# 14. Usability and Accessibility**



**The following requirements apply throughout development:**



**1. Avoid overcrowded screens.**

**2. Avoid unnecessarily small text.**

**3. Use readable colour contrast.**

**4. Provide clear error messages.**

**5. Provide clear success indicators.**

**6. Make important actions easy to reach.**

**7. Use consistent navigation.**

**8. Provide loading and offline indicators.**

**9. Avoid unnecessary animations.**

**10. Keep important workflows simple.**

**11. Respect operating-system accessibility settings.**

**12. Avoid gestures that interfere with important controls.**



**---**



**# 15. Design Principles**



**ESVRO Snap must follow these principles:**



**- Simplicity over complexity.**

**- Functionality over decoration.**

**- Speed over unnecessary steps.**

**- Data reliability over convenience shortcuts.**

**- Clear language over accounting terminology.**

**- Consistency across platforms.**

**- Offline usability as a core requirement.**

**- Smooth navigation without sacrificing usability.**



**---**



**# 16. Day 2 Completion Checklist**



**- \[x] Selected dark premium theme.**

**- \[x] Selected bottom navigation.**

**- \[x] Selected balanced interface density.**

**- \[x] Established the colour system.**

**- \[x] Defined typography and component direction.**

**- \[x] Defined five navigation sections.**

**- \[x] Selected onboarding first-launch experience.**

**- \[x] Defined dashboard structure.**

**- \[x] Defined document capture workflow.**

**- \[x] Defined manual entry requirements.**

**- \[x] Defined voice entry requirements.**

**- \[x] Defined Records interface.**

**- \[x] Defined Reports interface.**

**- \[x] Defined Settings interface.**

**- \[x] Defined responsive design requirements.**

**- \[x] Established usability principles.**

**- \[x] Added animated horizontal page transitions.**

**- \[x] Added directional tab animations.**

**- \[x] Added swipe-based navigation.**

**- \[x] Defined gesture conflict prevention.**

**- \[x] Defined navigation state preservation.**



**---**



**# 17. Next Development Day**



**## Day 3 — ESVRO Snap Architecture and Design System**



**Planned implementation:**



**1. Establish the final Flutter application architecture.**

**2. Implement the dark theme centrally.**

**3. Create reusable colour and typography constants.**

**4. Create reusable buttons and cards.**

**5. Implement animated bottom navigation.**

**6. Implement horizontal swipe navigation.**

**7. Preserve individual page state.**

**8. Build the onboarding interface.**

**9. Establish reusable layouts for mobile and Windows.**



**The implementation must use reusable components rather than duplicating interface code across screens.**



**---**



**# DAY 2 RESULT**



**ESVRO Snap's initial UI design specification has been finalised.**



**\*\*Theme:\*\* Dark premium.**



**\*\*Navigation:\*\* Bottom navigation.**



**\*\*Density:\*\* Balanced.**



**\*\*First launch:\*\* Onboarding.**



**\*\*Page transitions:\*\* Animated horizontal sliding.**



**\*\*Gestures:\*\* Tap and swipe.**



**\*\*Next priority:\*\* Implement the actual Flutter design system, animated navigation and onboarding experience.**



**ESVRO Ledger development remains postponed until ESVRO Snap is complete and tested.**



