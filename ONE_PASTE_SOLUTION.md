# COMPLETE COPY-PASTE SOLUTION - Power Apps Flexible Gallery

**Follow these 7 steps. Copy each formula exactly as shown.**

---

## STEP 1: Create App

1. Go to https://make.powerapps.com
2. Apps → New app → Canvas app → Blank
3. Name: "FlexibleGallery"
4. Create

---

## STEP 2: Add This to App.OnStart

**Click** File → Advanced → Paste this:

```
Set(selectedSection, "sec_personal");
ClearCollect(
    MenuItems,
    {
        id: 1,
        title: "1. Personal Information",
        icon: "User",
        sectionName: "sec_personal"
    },
    {
        id: 2,
        title: "2. Contact Details",
        icon: "Mail",
        sectionName: "sec_contact"
    },
    {
        id: 3,
        title: "3. Employment History",
        icon: "Briefcase",
        sectionName: "sec_employment"
    },
    {
        id: 4,
        title: "4. Education",
        icon: "Education",
        sectionName: "sec_education"
    },
    {
        id: 5,
        title: "5. Preferences",
        icon: "Settings",
        sectionName: "sec_preferences"
    }
)
```

Click **Save** (Ctrl+S)

---

## STEP 3: Delete Default Screen Content

Delete everything on Screen1 (Rectangle1, Label1, etc.)

---

## STEP 4: Add This Rectangle (Header Background)

**Insert** → Rectangle
**Copy-Paste All Properties**:
```
X: 0
Y: 0
Width: 1366
Height: 80
Fill: #2D3E50
BorderStyle: None
BorderThickness: 0
Name: HeaderBackground
```

---

## STEP 5: Add Header Label

**Insert** → Label
**Copy-Paste All**:
```
Text: "MULTI-SECTION FORM DEMO"
X: 24
Y: 26
Width: 600
Height: 40
Size: 24
FontWeight: Bold
Color: White
Name: HeaderTitle
```

---

## STEP 6: Add Menu Gallery

**Insert** → Gallery → Blank flexible height
**Copy-Paste All Properties**:
```
Name: MenuGallery
X: 1050
Y: 80
Width: 300
Height: 600
TemplatePadding: 8
TemplateSize: 80
ShowScrollbar: true
Items: MenuItems
```

**Inside the gallery (click Edit), add:**
- **Button** (Copy-Paste):
  ```
  Text: ThisItem.title
  X: 16
  Y: 8
  Width: 252
  Height: 56
  BorderRadius: 8
  Fill: White
  OnSelect: Set(selectedSection, ThisItem.sectionName); Scroll(Screen1, ThisItem.sectionName)
  Name: MenuButton
  ```

---

## STEP 7: Add Form Background Rectangle

**Insert** → Rectangle
**Copy-Paste All**:
```
X: 24
Y: 80
Width: 1000
Height: 600
Fill: White
BorderRadius: 12
BorderStyle: Solid
BorderThickness: 1
BorderColor: #ECF0F1
Name: FormBackground
```

---

## STEP 8: Add All Form Sections

For each section below, **copy-paste exactly** into the form area:

### 8.1 SECTION 1: Personal Information

**Label** (Copy-Paste):
```
Text: "PERSONAL INFORMATION"
X: 48
Y: 150
Size: 18
FontWeight: Bold
Name: LblPersonal
Visible: selectedSection = "sec_personal"
```

**Text Input 1** (Copy-Paste):
```
Placeholder: "First Name"
X: 48
Y: 190
Width: 400
Height: 48
Name: txtFirstName
Visible: selectedSection = "sec_personal"
```

**Text Input 2** (Copy-Paste):
```
Placeholder: "Last Name"
X: 472
Y: 190
Width: 400
Height: 48
Name: txtLastName
Visible: selectedSection = "sec_personal"
```

**Date Picker** (Copy-Paste):
```
Placeholder: "Date of Birth"
X: 48
Y: 254
Width: 400
Height: 48
Name: dtpDOB
Visible: selectedSection = "sec_personal"
```

**Dropdown** (Copy-Paste):
```
Items: ["Male", "Female", "Non-binary", "Prefer not to say"]
X: 472
Y: 254
Width: 400
Height: 48
Name: ddlGender
Visible: selectedSection = "sec_personal"
```

---

### 8.2 SECTION 2: Contact Details

**Label** (Copy-Paste):
```
Text: "CONTACT DETAILS"
X: 48
Y: 150
Size: 18
FontWeight: Bold
Name: LblContact
Visible: selectedSection = "sec_contact"
```

**Text Input** (Copy-Paste):
```
Placeholder: "Email Address"
X: 48
Y: 190
Width: 824
Height: 48
Name: txtEmail
Visible: selectedSection = "sec_contact"
```

**Text Input** (Copy-Paste):
```
Placeholder: "Phone Number"
X: 48
Y: 254
Width: 400
Height: 48
Name: txtPhone
Visible: selectedSection = "sec_contact"
```

**Text Input** (Copy-Paste):
```
Placeholder: "Street Address"
X: 48
Y: 318
Width: 824
Height: 48
Name: txtAddress
Visible: selectedSection = "sec_contact"
```

**Text Input** (Copy-Paste):
```
Placeholder: "City"
X: 48
Y: 382
Width: 400
Height: 48
Name: txtCity
Visible: selectedSection = "sec_contact"
```

---

### 8.3 SECTION 3: Employment History

**Label** (Copy-Paste):
```
Text: "EMPLOYMENT HISTORY"
X: 48
Y: 150
Size: 18
FontWeight: Bold
Name: LblEmployment
Visible: selectedSection = "sec_employment"
```

**Text Input** (Copy-Paste):
```
Placeholder: "Current/Past Employer"
X: 48
Y: 190
Width: 824
Height: 48
Name: txtEmployer
Visible: selectedSection = "sec_employment"
```

**Text Input** (Copy-Paste):
```
Placeholder: "Job Title"
X: 48
Y: 254
Width: 824
Height: 48
Name: txtJobTitle
Visible: selectedSection = "sec_employment"
```

**Date Picker 1** (Copy-Paste):
```
Placeholder: "Start Date"
X: 48
Y: 318
Width: 400
Height: 48
Name: dtpStartDate
Visible: selectedSection = "sec_employment"
```

**Date Picker 2** (Copy-Paste):
```
Placeholder: "End Date (or expected)"
X: 472
Y: 318
Width: 400
Height: 48
Name: dtpEndDate
Visible: selectedSection = "sec_employment"
```

**Text Input** (MultiLine) (Copy-Paste):
```
Placeholder: "Brief description of duties"
X: 48
Y: 382
Width: 824
Height: 96
Mode: Text
Name: txtJobDescription
Visible: selectedSection = "sec_employment"
```

---

### 8.4 SECTION 4: Education

**Label** (Copy-Paste):
```
Text: "EDUCATION"
X: 48
Y: 150
Size: 18
FontWeight: Bold
Name: LblEducation
Visible: selectedSection = "sec_education"
```

**Text Input** (Copy-Paste):
```
Placeholder: "School/University Name"
X: 48
Y: 190
Width: 824
Height: 48
Name: txtSchool
Visible: selectedSection = "sec_education"
```

**Dropdown** (Copy-Paste):
```
Items: ["High School", "Associate", "Bachelor", "Master", "Doctorate", "Other"]
X: 48
Y: 254
Width: 400
Height: 48
Name: ddlDegree
Visible: selectedSection = "sec_education"
```

**Text Input** (Copy-Paste):
```
Placeholder: "Major/Degree Field"
X: 472
Y: 254
Width: 400
Height: 48
Name: txtMajor
Visible: selectedSection = "sec_education"
```

**Date Picker** (Copy-Paste):
```
Placeholder: "Graduation Date"
X: 48
Y: 318
Width: 400
Height: 48
Name: dtpGraduation
Visible: selectedSection = "sec_education"
```

**Text Input** (Copy-Paste):
```
Placeholder: "GPA (optional)"
X: 472
Y: 318
Width: 400
Height: 48
Name: txtGPA
Visible: selectedSection = "sec_education"
```

---

### 8.5 SECTION 5: Preferences

**Label** (Copy-Paste):
```
Text: "PREFERENCES"
X: 48
Y: 150
Size: 18
FontWeight: Bold
Name: LblPreferences
Visible: selectedSection = "sec_preferences"
```

**Check Box 1** (Copy-Paste):
```
Text: "Open to remote work"
X: 48
Y: 190
Name: chkRemote
Visible: selectedSection = "sec_preferences"
```

**Check Box 2** (Copy-Paste):
```
Text: "Willing to travel"
X: 48
Y: 230
Name: chkTravel
Visible: selectedSection = "sec_preferences"
```

**Dropdown** (Copy-Paste):
```
Items: ["Entry Level", "1-2 Years", "3-5 Years", "5-10 Years", "10+ Years"]
X: 48
Y: 280
Width: 400
Height: 48
Name: ddlExperience
Visible: selectedSection = "sec_preferences"
```

**Combo Box** (Copy-Paste):
```
Placeholder: "Select your skills"
Items: ["Python", "JavaScript", "SQL", "Excel", "Communication", "Project Management", "Leadership"]
X: 48
Y: 344
Width: 824
Height: 100
Name: cmbSkills
Visible: selectedSection = "sec_preferences"
```

---

## STEP 9: Save and Preview

1. **File → Save** (Ctrl+S)
2. Click **Play** (F5)
3. Click each menu button
4. See form sections appear/disappear

---

## ALL FORMULAS IN ONE PLACE (Copy-Paste)

**App.OnStart:**
```
Set(selectedSection, "sec_personal");
ClearCollect(
    MenuItems,
    {id: 1, title: "1. Personal Information", icon: "User", sectionName: "sec_personal"},
    {id: 2, title: "2. Contact Details", icon: "Mail", sectionName: "sec_contact"},
    {id: 3, title: "3. Employment History", icon: "Briefcase", sectionName: "sec_employment"},
    {id: 4, title: "4. Education", icon: "Education", sectionName: "sec_education"},
    {id: 5, title: "5. Preferences", icon: "Settings", sectionName: "sec_preferences"}
)
```

**MenuButton.OnSelect:**
```
Set(selectedSection, ThisItem.sectionName); Scroll(Screen1, ThisItem.sectionName)
```

---

## WHAT YOU GET

✅ 5 menu buttons on the right side
✅ Click any button to navigate
✅ Form fields in each section:
  - Personal: First Name, Last Name, DOB, Gender
  - Contact: Email, Phone, Address, City
  - Employment: Employer, Title, Start/End Date, Description
  - Education: School, Degree, Major, Graduation Date, GPA
  - Preferences: Remote/Travel checkboxes, Experience dropdown, Skills combo box

---

## TIME TO BUILD: 5-7 MINUTES

1. Create blank app: 1 minute
2. App.OnStart formula: 30 seconds
3. Add controls with properties: 4-5 minutes
4. Test: 1 minute

---

**GitHub:** https://github.com/minalsontakke/powerapps
**File:** FLEXIBLE_GALLERY_APP.md (detailed guide) or ONE_PASTE_SOLUTION.md (this file)

---

**Questions?** Just ask! 😊