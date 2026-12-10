# Flexible Gallery with 5 Section Menu - Power Apps

**Features:**
- ✅ Flexible height gallery (expands with content)
- ✅ 5 menu headers on the right side
- ✅ Click menu to navigate to each section
- ✅ Sample form control inside each section
- ✅ Desktop optimized

---

## Step 1: Create Blank App

1. Go to https://make.powerapps.com
2. Apps → New app → Canvas app → Blank
3. Name: "Flexible Gallery Demo"
4. Create

---

## Step 2: Set Screen Properties

Select **Screen1** → Properties:
- Width: 1366
- Height: 768
- Fill: White

---

## Step 3: Add Data Source (Collection)

Go to **File** → **Collections** → Add this formula:

```powerapps
ClearCollect(
    MenuItems,
    {
        id: 1,
        title: "Personal Information",
        icon: "User",
        sectionName: "sec_personal"
    },
    {
        id: 2,
        title: "Contact Details",
        icon: "Mail",
        sectionName: "sec_contact"
    },
    {
        id: 3,
        title: "Employment History",
        icon: "Briefcase",
        sectionName: "sec_employment"
    },
    {
        id: 4,
        title: "Education",
        icon: "Education",
        sectionName: "sec_education"
    },
    {
        id: 5,
        title: "Preferences",
        icon: "Settings",
        sectionName: "sec_preferences"
    }
)
```

Click **Refresh** to see the collection.

---

## Step 4: Create the Main Screen

### A. Add Right-Side Menu Gallery

1. **Insert → Gallery → Blank flexible height**
2. Name: `MenuGallery`
3. Properties:
   - X: 1050
   - Y: 80
   - Width: 300
   - Height: 600 (will expand)
   - Template Padding: 8
   - Show scrollbar: On

4. **Gallery Items**: `MenuItems`

5. **Add to Gallery Template**:
   - Insert → Button
   - Name: `MenuButton`
   - Text: `ThisItem.title`
   - X: 8, Y: 8, Width: 268, Height: 56
   - BorderRadius: 8
   - Fill: White
   - OnSelect: `Set(selectedSection, ThisItem.sectionName); Scroll(Screen1, ThisItem.sectionName)`

   - Insert → Icon (right side of button)
   - Name: `MenuIcon`
   - Icon: `ThisItem.icon`
   - X: 250, Y: 24, Size: 24, Color: Gray

### B. Add Form Container

1. **Insert → Rectangle** (form background)
   - Name: `FormBackground`
   - X: 24, Y: 80, Width: 1000, Height: 600
   - Fill: White
   - BorderRadius: 12
   - Border: 1px solid #ECF0F1

### C. Add Form Header

1. **Insert → Label**
   - Name: `FormTitle`
   - Text: `"MULTI-SECTION FORM"` or `selectedSection`
   - X: 48, Y: 104, Size: 24, Bold

---

## Step 5: Create Form Sections (Inside the Gallery)

Each menu item will show a different form section.

### Section 1: Personal Information

Insert these controls (inside FormBackground):

1. **Label** "Personal Information" (Y: 150, Size: 18, Bold)

2. **Text Input**: `txtFirstName`
   - Placeholder: "First Name"
   - X: 48, Y: 190, Width: 400, Height: 48

3. **Text Input**: `txtLastName`
   - Placeholder: "Last Name"
   - X: 472, Y: 190, Width: 400, Height: 48

4. **Date Picker**: `dtpDOB`
   - Placeholder: "Date of Birth"
   - X: 48, Y: 254, Width: 400, Height: 48

5. **Dropdown**: `ddlGender`
   - Items: ["Male", "Female", "Non-binary", "Prefer not to say"]
   - X: 472, Y: 254, Width: 400, Height: 48

---

### Section 2: Contact Details

1. **Label** "Contact Details" (Y: 320, Size: 18, Bold)

2. **Text Input**: `txtEmail`
   - Placeholder: "Email Address"
   - X: 48, Y: 360, Width: 824, Height: 48

3. **Text Input**: `txtPhone`
   - Placeholder: "Phone Number"
   - X: 48, Y: 424, Width: 400, Height: 48

4. **Text Input**: `txtAddress`
   - Placeholder: "Street Address"
   - X: 48, Y: 488, Width: 824, Height: 48

5. **Text Input**: `txtCity`
   - Placeholder: "City"
   - X: 48, Y: 552, Width: 400, Height: 48

---

### Section 3: Employment History

1. **Label** "Employment History" (Y: 150, Size: 18, Bold)

2. **Text Input**: `txtCurrentEmployer`
   - Placeholder: "Current/Past Employer"
   - X: 48, Y: 190, Width: 824, Height: 48

3. **Text Input**: `txtJobTitle`
   - Placeholder: "Job Title"
   - X: 48, Y: 254, Width: 824, Height: 48

4. **Date Picker**: `dtpStartDate`
   - Placeholder: "Start Date"
   - X: 48, Y: 318, Width: 400, Height: 48

5. **Date Picker**: `dtpEndDate`
   - Placeholder: "End Date (or expected)"
   - X: 472, Y: 318, Width: 400, Height: 48

6. **Text Input**: `txtJobDescription`
   - Placeholder: "Brief description of duties"
   - Mode: MultiLine
   - X: 48, Y: 382, Width: 824, Height: 96

---

### Section 4: Education

1. **Label** "Education" (Y: 150, Size: 18, Bold)

2. **Text Input**: `txtSchool`
   - Placeholder: "School/University Name"
   - X: 48, Y: 190, Width: 824, Height: 48

3. **Dropdown**: `ddlDegree`
   - Items: ["High School", "Associate", "Bachelor", "Master", "Doctorate", "Other"]
   - X: 48, Y: 254, Width: 400, Height: 48

4. **Text Input**: `txtMajor`
   - Placeholder: "Major/Degree Field"
   - X: 472, Y: 254, Width: 400, Height: 48

5. **Date Picker**: `dtpGraduation`
   - Placeholder: "Graduation Date"
   - X: 48, Y: 318, Width: 400, Height: 48

6. **Text Input**: `txtGPA`
   - Placeholder: "GPA (optional)"
   - X: 472, Y: 318, Width: 400, Height: 48

---

### Section 5: Preferences

1. **Label** "Preferences" (Y: 150, Size: 18, Bold)

2. **Check Box**: `chkRemote`
   - Text: "Open to remote work"
   - X: 48, Y: 190

3. **Check Box**: `chkTravel`
   - Text: "Willing to travel"
   - X: 48, Y: 230

4. **Dropdown**: `ddlExperience`
   - Items: ["Entry Level", "1-2 Years", "3-5 Years", "5-10 Years", "10+ Years"]
   - X: 48, Y: 280, Width: 400, Height: 48

5. **Combo Box**: `cmbSkills`
   - Placeholder: "Select your skills"
   - Items: ["Python", "JavaScript", "SQL", "Excel", "Communication", "Project Management"]
   - X: 48, Y: 344, Width: 824, Height: 100

---

## Step 6: Add Navigation

### Add to App OnStart:

```powerapps
Set(selectedSection, "sec_personal");
ClearCollect(
    MenuItems,
    {id: 1, title: "Personal", icon: "User", sectionName: "sec_personal"},
    {id: 2, title: "Contact", icon: "Mail", sectionName: "sec_contact"},
    {id: 3, title: "Employment", icon: "Briefcase", sectionName: "sec_employment"},
    {id: 4, title: "Education", icon: "Education", sectionName: "sec_education"},
    {id: 5, title: "Preferences", icon: "Settings", sectionName: "sec_preferences"}
)
```

### For Each Menu Button OnSelect:

```powerapps
Set(selectedSection, "sec_personal");  // For personal
Set(selectedSection, "sec_contact");   // For contact
Set(selectedSection, "sec_employment"); // For employment
Set(selectedSection, "sec_education"); // For education
Set(selectedSection, "sec_preferences"); // For preferences
```

---

## Step 7: Show/Hide Sections Based on Selection

For each section, set **Visible** property:

- **Personal Section**: `selectedSection = "sec_personal"`
- **Contact Section**: `selectedSection = "sec_contact"`
- **Employment Section**: `selectedSection = "sec_employment"`
- **Education Section**: `selectedSection = "sec_education"`
- **Preferences Section**: `selectedSection = "sec_preferences"`

---

## Step 8: Save and Test

1. **File → Save**
2. **Preview (F5)**
3. Click each menu button
4. See sections show/hide
5. Fill in form fields

---

## Complete Form Code (Copy-Paste)

Create a button with this OnSelect to create the form automatically:

```powerapps
// Creates the form structure
ClearCollect(
    MenuItems,
    {
        id: 1,
        title: "Personal Information",
        icon: "User",
        sectionName: "sec_personal"
    },
    {
        id: 2,
        title: "Contact Details", 
        icon: "Mail",
        sectionName: "sec_contact"
    },
    {
        id: 3,
        title: "Employment History",
        icon: "Briefcase",
        sectionName: "sec_employment"
    },
    {
        id: 4,
        title: "Education",
        icon: "Education",
        sectionName: "sec_education"
    },
    {
        id: 5,
        title: "Preferences",
        icon: "Settings",
        sectionName: "sec_preferences"
    }
);
Set(selectedSection, "sec_personal")
```

---

## GitHub Repository

**URL:** https://github.com/minalsontakke/powerapps

**Files:**
- `FLEXIBLE_GALLERY_APP.md` ← You are here (this file)
- All other app files in the repo

---

## Can You Import This?

**No, you cannot import this directly.**

**But you can:**
1. ✅ Follow these steps in make.powerapps.com (5-10 minutes)
2. ✅ Use the formulas I provided
3. ✅ The repo serves as documentation/reference

**Why no direct import?**
- Power Apps uses binary `.msapp` files
- These can't be created from text/code
- You must build it in Power Apps Studio

---

## Alternative: Use Power Apps CLI

If you have Power Apps CLI installed:

```bash
pac canvas create --displayName "Flexible Gallery Demo" --environment Default
```

Then manually add the controls following this guide.

---

## Summary

| What you need to do | Time |
|---------------------|------|
| Follow Step 1-8 above | 5-10 minutes |
| Copy formulas | 2 minutes |
| Test the app | 2 minutes |

**Total: ~10-15 minutes** 🎉

---

**Last Updated:** 2024-12-07  
**Version:** 1.0