# Miles Policy Documentation - Power Apps Canvas App

A desktop-optimized canvas app for viewing Miles company policies with scroll-to-section navigation.

---

## App Overview

**Type:** Canvas App (Desktop form factor)
**Purpose:** Display Miles company policy documentation
**Key Features:**
- Long scrolling page with all policies
- Click-to-navigate (scroll to section on click)
- Desktop-only (not optimized for mobile)
- Professional, clean design

---

## Repository Structure

```
powerapps/
├── README.md                          ← this file
├── appsettings.json                   ← app configuration
│
├── screens/                           ← Screen definitions
│   └── HomeScreen/
│       ├── HomeScreen.yaml            ← Screen definition (YAML)
│       ├── Header.xml                 ← Header UI components
│       ├── Navigation.xml             ← Navigation panel
│       └── PolicyContent.xml          ← Main policy content
│
├── components/                        ← Reusable components
│   ├── HeaderComponent/
│   │   ├── HeaderComponent.yaml
│   │   └── HeaderComponent.xml
│   │
│   ├── SectionButton/
│   │   ├── SectionButton.yaml
│   │   └── SectionButton.xml
│   │
│   └── PolicyText/
│       ├── PolicyText.yaml
│       └── PolicyText.xml
│
├── data/                              ← Data sources
│   └── policies.json                  ← Policy content data
│
├── scripts/                           ← PowerShell scripts
│   ├── create-app.ps1                 ← Create canvas app
│   ├── add-screens.ps1                ← Add screens to app
│   ├── add-data.ps1                   ← Add data connections
│   └── export-app.ps1                 ← Export as .msapp
│
├── docs/                              ← Documentation
│   ├── installation.md                ← How to import
│   ├── user-guide.md                  ← End-user documentation
│   └── screenshots/                   ← Screenshots folder
│
└── powerplatform/                     ← Power Platform assets
    ├── solution.yaml                  ← Solution definition
    └── canvasapps/                    ← Canvas app files
        └── MilePolicyDocs.yaml
```

---

## Getting Started

### Option 1: Import to make.powerapps.com

1. **Clone this repository:**
   ```bash
   git clone https://github.com/minalsontakke/powerapps.git
   cd powerapps
   ```

2. **Install Power Apps CLI:**
   ```bash
   npm install -g @microsoft/powerapps-cli
   ```

3. **Authenticate:**
   ```bash
   pac auth create --environment (your-environment-name)
   ```

4. **Create the app:**
   ```bash
   cd powerapps
   pac canvas create --displayName "Miles Policy Docs" --template "Blank"
   ```

5. **Import screens manually:**
   - Go to make.powerapps.com
   - Find your app → Edit in advanced mode
   - Create screens matching the structure in `/screens/`
   - Copy controls from documentation below

---

### Option 2: Use PowerShell Scripts

```powershell
# Run as Administrator
cd C:\path\to\powerapps\scripts

# 1. Create the app
.\create-app.ps1

# 2. Add screens
.\add-screens.ps1

# 3. Add data connections
.\add-data.ps1

# 4. Export for distribution
.\export-app.ps1
```

---

## Screen Structure

### HomeScreen (Main Policy Page)

```
┌──────────────────────────────────────────────────────────┐
│ [HEADER: Miles Policy Documentation       Search...]     │
├──────────────────────────────────────────────────────────┤
│                                                          │
│  ┌─────────────┐  ┌──────────────────────────────────┐  │
│  │ NAVIGATION  │  │     POLICY CONTENT               │  │
│  │             │  │                                  │  │
│  │ • Section 1 │  │  1. INTRODUCTION                 │  │
│  │ • Section 2 │  │  ...content...                   │  │
│  │ • Section 3 │  │                                  │  │
│  │ • Section 4 │  │  2. POLICY OVERVIEW              │  │
│  │ • Section 5 │  │  ...content...                   │  │
│  │ ...         │  │                                  │  │
│  │ • Section N │  │  3. ELIGIBILITY                  │  │
│  │             │  │  ...content...                   │  │
│  └─────────────┘  │                                  │  │
│                   │  ... (long scrolling content)     │  │
│                   │                                  │  │
│                   │  8. CONCLUSION                   │  │
│                   │  ...final notes...                │  │
│                   └──────────────────────────────────┘  │
│                                                          │
└──────────────────────────────────────────────────────────┘
```

### Properties

| Property | Value |
|---|---|
| Form factor | Desktop (10.6" HD (1280 x 720)) |
| Orientation | Landscape |
| Size | Large (Responsive) |
| Theme | Modern (custom) |

---

## Navigation

### How It Works

1. Left panel shows all policy sections as clickable buttons
2. Click any button → app scrolls to that section
3. Sections are anchored with IDs for direct linking

### Navigation Controls

```
SectionButton (Reusable Component)
├── Text: "[Section Name]"
├── OnSelect: ScrollTo(Variable, TargetSection)
└── Fill: White (hover: Light Gray)

Variable: Set(scrollToTarget, "section_ID")
```

### Scroll Function

```powerapps
// OnSelect of navigation button
Set(scrollToTarget, "section_3");  // Set target section
Set(scrollToTarget, "");           // Reset (optional)
```

---

## Policy Content Structure

### JSON Data File (`data/policies.json`)

```json
{
  "policies": [
    {
      "id": "section_1",
      "title": "1. Introduction",
      "content": "Full policy text here...",
      "subsections": [
        {
          "id": "section_1_1",
          "title": "1.1 Purpose",
          "content": "..."
        }
      ]
    },
    {
      "id": "section_2",
      "title": "2. Policy Overview",
      "content": "...",
      "subsections": [...]
    }
  ]
}
```

---

## Components

### 1. HeaderComponent

**Purpose:** App header with title and optional search

**Controls:**
- Rectangle (header background)
- Label (app title)
- Text input (search box - optional)
- Icon (settings - optional)

**Properties:**
- Height: 80
- Fill: #2D3E50 (Dark Blue)
- Title Color: White

### 2. SectionButton

**Purpose:** Navigation button in left panel

**Controls:**
- Button control
- Text label

**Properties:**
- Height: 48
- Width: 200
- Fill: White
- HoverFill: #E8E8E8
- OnSelect: Set scroll target variable

### 3. PolicyText

**Purpose:** Display policy content with proper formatting

**Controls:**
- HTML text control OR
- Label controls (for plain text)

**Properties:**
- Text: From data source
- TextSize: 14
- LineHeight: 1.5

---

## Customization

### Colors

Edit in components or global theme:

```json
{
  "colors": {
    "primary": "#2D3E50",
    "secondary": "#3498DB",
    "accent": "#27AE60",
    "background": "#F5F6FA",
    "text": "#2C3E50",
    "textLight": "#7F8C8D",
    "border": "#ECF0F1"
  }
}
```

### Fonts

- Header: Segoe UI Bold, 24pt
- Section Title: Segoe UI SemiBold, 18pt
- Body Text: Segoe UI, 14pt
- Caption: Segoe UI, 12pt

---

## Import Instructions

### Step 1: Prepare Environment

1. Go to [make.powerapps.com](https://make.powerapps.com)
2. Select your environment
3. Click "Solutions" → "New solution" (optional)

### Step 2: Create Canvas App

1. Click "Apps" → "New app" → "Canvas app"
2. Choose "Blank app" → "Create"
3. Name: "Miles Policy Docs"
4. Format: "Tablet" or "Desktop"

### Step 3: Build Screens

Follow the structure in `/docs/building-instructions.md`:
- Create HomeScreen
- Add HeaderComponent
- Add Navigation Panel
- Add Policy Content area
- Set up data connection to policies.json

### Step 4: Test & Publish

1. Preview app (F5)
2. Test navigation (click each section)
3. Check responsive behavior
4. Publish → Share with users

---

## User Guide

### For End Users

1. **Open the app** from make.powerapps.com or shared link
2. **Navigate:** Click sections on the left to jump to that policy
3. **Scroll:** Use mouse wheel or scroll bar to read content
4. **Search:** Use search box (if enabled) to find keywords

### Tips
- App is optimized for desktop use
- Use Ctrl+F to find text on page
- Section buttons stay visible while scrolling

---

## Troubleshooting

### Common Issues

| Issue | Solution |
|---|---|
| Navigation not scrolling | Check scroll target variable is set |
| Text cutoff on small screens | Use responsive containers |
| Slow performance | Reduce data size, optimize images |
| Import errors | Ensure all components exist before screens |

### Debug Mode

```powerapps
// Add to App.OnStart
Set(debugMode, true);  // Shows debug info
```

---

## Maintenance

### Updating Policy Content

1. Edit `data/policies.json`
2. Re-publish the app
3. Users see updated content automatically

### Adding New Sections

1. Add entry to `data/policies.json`
2. Navigation buttons update automatically (if using Gallery)
3. Test navigation after changes

---

## Version History

| Version | Date | Changes |
|---|---|---|
| 1.0.0 | 2024-12-07 | Initial release |

---

## Contributors

Created by: [Your Name/Team]

---

## License

MIT License - See LICENSE file for details.