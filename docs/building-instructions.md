# Building Instructions - Miles Policy Docs App

This document provides step-by-step instructions for building the Miles Policy Documentation app in Power Apps Studio.

---

## Prerequisites

1. **Access to make.powerapps.com**
2. **Appropriate licensing** (Power Apps per user or per app)
3. **Power Apps Studio** (browser-based or desktop)

---

## Step 1: Create the Canvas App

1. Go to [make.powerapps.com](https://make.powerapps.com)
2. Select your environment from the dropdown
3. Click **Apps** → **New app** → **Canvas app**
4. Choose:
   - **Format:** Tablet (or Desktop)
   - **Name:** Miles Policy Docs
   - **Description:** Long scrolling policy page with navigation
5. Click **Create**

---

## Step 2: Set Up App Properties

In Power Apps Studio:

1. **File** → **App settings** → **Advanced settings**
2. Set:
   - **Screen size:** 1366 x 768 (Desktop)
   - **Orientation:** Landscape
   - **Scale to fit:** On
   - **Lock aspect ratio:** Off
3. **Save** the app

---

## Step 3: Create the Main Screen (HomeScreen)

### 3.1 Add Screen

1. Click **+ New screen** → **Blank**
2. Rename to: `HomeScreen`
3. Set **Width:** 1366, **Height:** 768

### 3.2 Add Header

1. Insert → **Rectangle**
   - Name: `HeaderBackground`
   - X: 0, Y: 0, Width: 1366, Height: 80
   - Fill: `#2D3E50`

2. Insert → **Label**
   - Name: `HeaderTitle`
   - Text: `"Miles Policy Documentation"`
   - X: 24, Y: 26
   - Font size: 24, Font weight: Bold, Color: White

3. Insert → **Text input** (optional search)
   - Name: `SearchBox`
   - Placeholder: `"Search policies..."`
   - X: 800, Y: 22, Width: 400, Height: 40

### 3.3 Add Navigation Panel (Left Sidebar)

1. Insert → **Rectangle**
   - Name: `NavBackground`
   - X: 0, Y: 80, Width: 250, Height: 688
   - Fill: `#F5F6FA`

2. Insert → **Label**
   - Name: `NavHeader`
   - Text: `"CONTENTS"`
   - X: 16, Y: 96, Font size: 12, Color: `#7F8C8D`

3. **Add Navigation Buttons** (for each policy section)

   For each section (1-8), add a button:
   ```
   Insert → Button
   - Name: `BtnSection1`, `BtnSection2`, etc.
   - Text: "1. Introduction", "2. Policy Overview", etc.
   - X: 16, Y: 128 + (index * 56)
   - Width: 218, Height: 48
   - Fill: White, BorderRadius: 4
   ```

   **OnSelect formula for each button:**
   ```powerapps
   Set(scrollToTarget, "section_1");  // For Section 1
   Set(scrollToTarget, "section_2");  // For Section 2
   // ... etc
   ```

### 3.4 Add Policy Content Area

1. Insert → **Rectangle**
   - Name: `ContentBackground`
   - X: 250, Y: 80, Width: 1116, Height: 688
   - Fill: White

2. Add **HTML Text** control for rich content display:
   ```
   Insert → HTML text
   - Name: `PolicyContent`
   - X: 282, Y: 96, Width: 1052, Height: 656
   - Padding: 24
   ```

3. **Populate with policy content** (from `data/policies.json`)

---

## Step 4: Create Reusable Components

### 4.1 SectionButton Component

Create a custom component for navigation buttons:

1. Insert → **Custom component** → **New**
2. Name: `SectionButton`
3. In the component:
   - Add a **Button** control
   - Set OnSelect: `Set(scrollToTarget, ThisItem.ID)`
4. Save the component

### 4.2 HeaderComponent

Create a reusable header:

1. Insert → **Custom component** → **New**
2. Name: `HeaderComponent`
3. Include:
   - Background rectangle
   - Title label
   - (Optional) Search text input
4. Save the component

---

## Step 5: Set Up Global Variables

Go to **File** → **Variables** → **Configure variables**

Add these app-level variables:

| Name | Type | Value |
|------|------|-------|
| `scrollToTarget` | String | `""` |
| `selectedSection` | String | `""` |

---

## Step 6: Add Data Connection

1. Click **Data** → **Add data**
2. Upload `data/policies.json` or connect to SharePoint/Dataverse
3. For simplicity, you can paste the JSON content directly into the app

---

## Step 7: Implement Navigation Behavior

### 7.1 Using Scroll Control

If you have the Scroll control (Power Apps 3.24084+):

1. Insert → **Scroll** control
2. Set properties:
   ```
   - X: 250, Y: 80, Width: 1116, Height: 688
   - ScrollTargetX: 250
   - ScrollTargetY: 0
   ```

### 7.2 Alternative: Navigate to Screens

If Scroll control not available, create separate screens:

1. Create 8 additional screens (Screen2, Screen3, etc.)
2. Each screen shows one policy section
3. Navigation buttons use:
   ```powerapps
   Navigate(Screen2, ScreenTransition.Fade)
   ```

---

## Step 8: Add Polish

### 8.1 Formatting

- Apply consistent colors from brand palette
- Use Segoe UI font family
- Set text sizes: Header (24pt), Section (18pt), Body (14pt)
- Add padding and margins for readability

### 8.2 Accessibility

- Add Alt text to images
- Ensure color contrast meets WCAG 2.1 AA
- Add keyboard navigation support

### 8.3 Responsive Behavior

- Set `X` and `Y` positions using formulas for responsiveness
- Example: `X: Parent.Width - 400` instead of hardcoded value

---

## Step 9: Test the App

1. Click **Preview** (F5) or **Play** button
2. Test:
   - [ ] Header displays correctly
   - [ ] Navigation panel shows all sections
   - [ ] Clicking navigation scrolls to correct section
   - [ ] Content displays properly
   - [ ] Search works (if implemented)
3. Fix any issues found

---

## Step 10: Save and Publish

1. **Save** the app (Ctrl+S)
2. Click **Publish**
3. Select version: **Publish to all users**
4. Click **Publish this version**

---

## Troubleshooting

### Navigation Not Working

```powerapps
// Ensure variable is being set
Set(scrollToTarget, "section_1")

// Check on button OnSelect property
```

### Content Not Displaying

- Verify HTML Text control is set up
- Check if data source is connected
- Ensure content is not empty

### Performance Issues

- Reduce number of controls
- Use Gallery instead of individual buttons for navigation
- Lazy load content if possible

---

## Next Steps

After building the app:

1. **Test thoroughly** with sample users
2. **Gather feedback** and iterate
3. **Document changes** in this repository
4. **Export** as .msapp for backup

---

## Importing to Another Environment

To import this app to a different environment:

1. Export from source: **File** → **Export** → **Export as package**
2. Go to target environment: **make.powerapps.com**
3. **Solutions** → **Import**
4. Upload the .zip file

Or use PowerShell:
```powershell
pac solution import --path ".\MilePolicyDocs.zip" --environment "target-environment"
```

---

**Last Updated:** 2024-12-07  
**Version:** 1.0