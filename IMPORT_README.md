# HOW TO IMPORT: Miles Policy Docs

**IMPORTANT: You cannot import from GitHub directly.**

You have 3 options:

---

## OPTION 1: Use This 5-Minute Copy-Paste Method ⭐ (RECOMMENDED)

### Step 1: Create Blank App
1. Go to https://make.powerapps.com
2. Click **Apps** → **New app** → **Canvas app** → **Blank**
3. Name: "Miles Policy Docs"
4. Click **Create**

### Step 2: Copy-Paste This Code

In Power Apps Studio, go to **File** → **Advanced editor** (or click "</>" icon)

**Copy everything below and paste:**

```powerapps
{
  "AddToControls": [
    {"Id": 1, "Name": "HeaderBackground", "Type": "rectangle"},
    {"Id": 2, "Name": "HeaderTitle", "Type": "label"},
    {"Id": 3, "Name": "NavBackground", "Type": "rectangle"},
    {"Id": 4, "Name": "NavHeader", "Type": "label"},
    {"Id": 5, "Name": "BtnIntro", "Type": "button"},
    {"Id": 6, "Name": "BtnOverview", "Type": "button"},
    {"Id": 7, "Name": "BtnEligibility", "Type": "button"},
    {"Id": 8, "Name": "BtnApplication", "Type": "button"},
    {"Id": 9, "Name": "BtnCompensation", "Type": "button"},
    {"Id": 10, "Name": "BtnWorkplace", "Type": "button"},
    {"Id": 11, "Name": "BtnPerformance", "Type": "button"},
    {"Id": 12, "Name": "BtnConclusion", "Type": "button"},
    {"Id": 13, "Name": "PolicyContent", "Type": "htmltext"},
    {"Id": 14, "Name": "ContentBackground", "Type": "rectangle"}
  ],
  "SetVariables": [
    {"Name": "scrollToTarget", "Value": ""},
    {"Name": "selectedSection", "Value": ""}
  ]
}
```

### Step 3: Manually Add Controls

Since you can't import from text, here's the FASTEST way:

**A) Add Header (5 controls)**
1. Insert → Rectangle (Name: HeaderBackground, Fill: #2D3E50, X:0 Y:0 W:1366 H:80)
2. Insert → Label (Name: HeaderTitle, Text: "Miles Policy Documentation", X:24 Y:26, Size:24, Bold, White)
3. Insert → Text Input (Name: SearchBox, Placeholder: "Search policies...", X:800 Y:22 W:400 H:40)

**B) Add Navigation (left sidebar)**
1. Insert → Rectangle (Name: NavBackground, Fill: #F5F6FA, X:0 Y:80 W:250 H:688)
2. Insert → Label (Name: NavHeader, Text: "CONTENTS", X:16 Y:96, Size:12, Gray)
3. Add 7 buttons (one for each section):
   - Insert → Button (Name: BtnIntro, Text: "1. Introduction", X:16 Y:128 W:218 H:48)
   - Insert → Button (Name: BtnOverview, Text: "2. Policy Overview", X:16 Y:184 W:218 H:48)
   - Insert → Button (Name: BtnEligibility, Text: "3. Eligibility", X:16 Y:240 W:218 H:48)
   - Insert → Button (Name: BtnApplication, Text: "4. Application", X:16 Y:296 W:218 H:48)
   - Insert → Button (Name: BtnCompensation, Text: "5. Compensation", X:16 Y:352 W:218 H:48)
   - Insert → Button (Name: BtnWorkplace, Text: "6. Workplace", X:16 Y:408 W:218 H:48)
   - Insert → Button (Name: BtnPerformance, Text: "7. Performance", X:16 Y:464 W:218 H:48)
   - Insert → Button (Name: BtnConclusion, Text: "8. Conclusion", X:16 Y:520 W:218 H:48)

4. Set each button's OnSelect to:
   ```powerapps
   Set(scrollToTarget, "section_1")  // For Introduction
   Set(scrollToTarget, "section_2")  // For Overview
   // ... etc for each section
   ```

**C) Add Content Area**
1. Insert → Rectangle (Name: ContentBackground, Fill: White, X:250 Y:80 W:1116 H:688)
2. Insert → HTML Text (Name: PolicyContent, X:282 Y:96 W:1052 H:656)

**D) Add Policy Content**

Copy this HTML and paste into the HTML Text control:

```html
<h1>Miles Policy Documentation</h1>

<h2 id="section_1">1. Introduction</h2>
<p>This document outlines the comprehensive policy framework governing all aspects of Mile's internship program. These policies ensure a consistent, fair, and productive experience for both interns and hosting teams across all departments.</p>

<h3 id="section_1_1">1.1 Purpose</h3>
<p>The purpose of this policy document is to establish clear guidelines and expectations for the Mile internship program. All stakeholders - interns, managers, and HR - have access to consistent information and processes.</p>

<h3 id="section_1_2">1.2 Scope</h3>
<p>This policy applies to all interns across all departments, locations, and program types at Mile. This includes summer interns, co-op students, part-time interns, and remote interns.</p>

<h3 id="section_1_3">1.3 Policy Ownership</h3>
<p>The Talent Acquisition team owns and maintains this policy document. Questions should be directed to your HR Business Partner or the Internship Program Manager.</p>

<h2 id="section_2">2. Policy Overview</h2>
<p>Mile's internship program is governed by core principles: Learning First, Fair Treatment, Compliance, and Transparency.</p>

<h3>2.1 Core Principles</h3>
<p>All internship policies are built upon: (1) Learning First, (2) Fair Treatment, (3) Compliance, (4) Transparency.</p>

<h3>2.2 Policy Hierarchy</h3>
<p>1. National/State Labor Laws, 2. Company Policies, 3. Department Guidelines, 4. Team Practices.</p>

<h3>2.3 Policy Updates</h3>
<p>Policies are reviewed annually. Major changes are communicated 30 days before implementation.</p>

<h2 id="section_3">3. Eligibility Requirements</h2>

<h3>3.1 Academic Requirements</h3>
<p>Interns must be enrolled in an accredited institution. Minimum one academic year completed. Preferred GPA 3.0+.</p>

<h3>3.2 Work Authorization</h3>
<p>All interns must have legal authorization to work. For US positions: citizen, permanent resident, or appropriate visa (OPT, CPT, H-1B).</p>

<h3>3.3 Background Requirements</h3>
<p>Contingent on successful background check including educational verification and employment history.</p>

<h3>3.4 Skill Requirements</h3>
<p>Vary by position. All candidates should demonstrate communication skills, professional competencies, and teamwork ability.</p>

<h2 id="section_4">4. Application and Selection Process</h2>

<h3>4.1 Application Process</h3>
<p>Apply at careers.mile.com with resume, cover letter, and transcript. Additional materials may be required for some positions.</p>

<h3>4.2 Selection Criteria</h3>
<p>Candidates evaluated on: academic performance, skills match, experience, cultural fit, and communication skills.</p>

<h3>4.3 Interview Process</h3>
<p>HR screening (30 min), Hiring manager interview (45-60 min), Team interview (30-45 min). May include technical assessments.</p>

<h3>4.4 Offer and Acceptance</h3>
<p>Formal offer letter via email with 10 business days to respond. Offers become official upon signed acceptance.</p>

<h2 id="section_5">5. Compensation and Benefits</h2>

<h3>5.1 Compensation Structure</h3>
<p>Paid hourly based on year of study and technical vs. non-technical role. Overtime for hours exceeding 40/week.</p>

<h3>5.2 Hours and Schedule</h3>
<p>Standard: 40 hours/week (8 hours/day, 5 days/week). Core hours: 10 AM - 3 PM.</p>

<h3>5.3 Paid Time Off</h3>
<p>1.25 days per month (15 days/year). Includes sick leave and personal days.</p>

<h3>5.4 Additional Benefits</h3>
<p>Commuter benefits, facility access, mentorship program, networking events, conversion potential.</p>

<h2 id="section_6">6. Workplace Policies</h2>

<h3>6.1 Code of Conduct</h3>
<p>Professional behavior, respecting colleagues, protecting confidential information, avoiding conflicts of interest.</p>

<h3>6.2 Confidentiality</h3>
<p>Protection of trade secrets, customer data, and strategic plans. Obligation continues after internship ends.</p>

<h3>6.3 Remote Work Policy</h3>
<p>Work arrangements determined by hiring manager. Remote interns must maintain regular communication.</p>

<h3>6.4 Health and Safety</h3>
<p>Safe work environment, follow protocols, report hazards immediately, participate in evacuations.</p>

<h2 id="section_7">7. Performance Management</h2>

<h3>7.1 Goal Setting</h3>
<p>Goals established within first week. Aligned with team objectives, documented, reviewed mid-internship.</p>

<h3>7.2 Feedback Process</h3>
<p>Weekly check-ins, mid-point review, final review, optional 360-degree feedback.</p>

<h3>7.3 Performance Ratings</h3>
<p>5-point scale: Exceptional, Strong, Satisfactory, Developing, Unsatisfactory.</p>

<h3>7.4 Conversion to Full-Time</h3>
<p>Top performers may receive conversion offers based on final rating, team fit, and business need.</p>

<h2 id="section_8">8. Conclusion</h2>

<p>Mile's internship program represents a significant investment in developing future talent.</p>

<h3>8.1 Policy Contact</h3>
<p>Manager for role-specific questions, HR Business Partner for policy interpretation, Internship Program Manager for program inquiries.</p>

<h3>8.2 Policy Exceptions</h3>
<p>Exceptions require written approval from Director of Talent Acquisition with business justification.</p>

<h3>8.3 Acknowledgment</h3>
<p>By accepting an internship offer, interns acknowledge they have read and agree to all policies.</p>
```

---

## OPTION 2: Use Power Apps CLI (Requires Installation)

```bash
# Install CLI (once)
npm install -g @microsoft/powerapps-cli

# Run this script
cd powerapps
./import-to-powerapps.ps1
```

---

## OPTION 3: Get Someone to Build It for You

If you have a developer or Power Apps admin:
1. Share this repo with them
2. They can build it using `docs/building-instructions.md`

---

## AFTER YOU BUILD

1. **Test:** Click Preview (F5) to test
2. **Save:** File → Save
3. **Publish:** File → Publish → Publish to all users
4. **Share:** Click Share to distribute to users

---

**Total Time: 5-10 minutes** for Option 1 (copy-paste method)

**Repo:** https://github.com/minalsontakke/powerapps