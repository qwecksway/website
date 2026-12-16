# AFASTECH Website Comprehensive Redesign Brief

**Client:** Afadjato Senior High Technical School (AFASTECH)  
**Reference Design:** University of Cape Coast (UCC) institutional website approach  
**Current Status:** Basic institutional website with simple navigation  
**Target:** Sophisticated, professionally-organized institutional website  

---

## PHASE 1: NAVIGATION SYSTEM REDESIGN

### Primary Navigation Structure

```
HOME
├── Link to institutional homepage

ABOUT AFASTECH
├── History of the School
├── Vision and Mission
├── Core Values
├── School Crest and Motto
├── Headmistress's Message
├── School Leadership
├── Board of Governors
├── School Administration
├── Staff Directory
└── School Profile

ACADEMICS
├── Academic Overview
├── Programmes
├── Departments
├── Teaching and Learning
├── Academic Calendar
├── Academic Regulations
├── Examination and Assessment
├── Student Academic Support
├── Learning Resources
└── Digital Learning

ADMISSIONS
├── Admission Overview
├── Admission Requirements
├── Application Process
├── Online Application
├── CSSPS Placement
├── Prospectus
├── School Fees and Approved Charges
├── Frequently Asked Questions
└── Admission Announcements

CAMPUS LIFE
├── Campus Overview
├── Boarding Facilities
├── Classrooms
├── ICT Laboratory
├── Technical Workshops
├── Library
├── Sports and Recreation
├── Clubs and Societies
├── Student Welfare
└── Campus Gallery

GOVERNANCE & ADMINISTRATION
├── School Board
├── Management
├── Headmistress
├── Assistant Headmaster
├── Heads of Department
├── Administrative Offices
├── Staff Directory
├── School Policies
└── Official Documents

NEWS & MEDIA
├── Latest News
├── School Announcements
├── Events Calendar
├── Press Releases
├── Photo Gallery
├── Video Gallery
├── Achievements
└── School Publications

DIGITAL SERVICES
├── Service Directory (searchable)
├── Student Portal
├── Staff Portal
├── Online Admissions
├── Academic Results
├── Student Registration
├── Staff Services
├── E-Learning
├── School Announcements
├── Academic Calendar
└── Digital Resources
```

### Implementation Requirements
- Responsive mega menus or well-designed dropdown menus
- Support desktop, tablet, and mobile devices
- Prominent header shortcuts: Student Portal, Staff Portal, Apply Now
- Clear visual hierarchy
- Keyboard-accessible navigation

---

## PHASE 2: HOMEPAGE REDESIGN

### Homepage Components (In Order)
1. **Slim institutional information bar** - Quick facts (location, phone, etc.)
2. **Professional school identity header** - Crest + school name
3. **Sophisticated primary navigation** - Mega menus as designed above
4. **Prominent hero banner** - High-quality school photography + clear CTAs
5. **Quick-access digital service shortcuts** - 4-6 key services
6. **Headmistress welcome message** - Institutional leadership message
7. **School profile and overview** - Institutional mission and identity
8. **Institutional statistics** - Founded 1987, students, programmes, staff
9. **Featured academic programmes** - Highlight 3-5 key programmes
10. **Academic departments** - Overview of departments
11. **Campus and facilities presentation** - Visual overview of campus
12. **Latest school news** - Featured news articles
13. **Upcoming events** - Calendar and event highlights
14. **Announcements** - Important institutional announcements
15. **Student achievements** - Showcase student successes
16. **School gallery** - Photo and video gallery
17. **Comprehensive institutional footer** - As designed in footer specifications

### Design Approach
- Refined editorial layout
- Generous whitespace
- Sophisticated typography (IBM Plex family)
- Professional photography (authentic school images only)
- Balanced content sections
- Avoid excessive animations
- Avoid oversized text
- Avoid unnecessary gradients
- Avoid clutter

---

## PHASE 3: ACADEMIC PORTAL

### Five Existing Programmes
1. **Agricultural Science**
2. **Business**
3. **General Arts**
4. **Home Economics**
5. **Technical Skills / Applied Technology**

### Per-Programme Page Content
- Programme description
- Subjects and subject combinations (do not invent)
- Learning outcomes
- Career pathways
- Relevant departments
- Related learning resources

### Academic Directory
- Browse programmes and departments
- Searchable interface
- Clear organization and navigation

**Critical Requirement:** Do not invent additional programmes or change approved subject combinations.

---

## PHASE 4: ADMISSIONS CENTRE

### Existing Six-Stage Workflow (Preserve)
1. Confirm CSSPS placement
2. Redeem admission voucher
3. Complete student and guardian information
4. Select programme and residency
5. Review and download prospectus
6. Review application and generate admission letter

### Improvements to Implement
- Professional step indicator
- Progress tracking
- Validation messages
- Clear instructions
- Improved visual presentation

### Admissions Portal Components
- Admission Overview
- Admission Requirements
- Application Process documentation
- Online Application link
- CSSPS Placement information
- Prospectus download
- School Fees and Approved Charges
- Frequently Asked Questions
- Admission Announcements (current, not outdated)

### Technical Requirement
Where frontend is only demonstration, do not present as fully operational. Document required backend integration.

---

## PHASE 5: GOVERNANCE & INSTITUTIONAL INFORMATION

### Content to Present
- School Board information
- Management structure
- Headmistress profile and message
- Assistant Headmaster profile
- Heads of Department
- Administrative structure
- Staff profiles (verified information and photographs only)
- Staff and departmental directories (searchable)
- School Policies
- Official Documents

---

## PHASE 6: CAMPUS & FACILITIES

### Content with Authentic Photography
Avoid inventing photographs or facilities. Use available images.

- School compound overview
- Classrooms
- ICT laboratory
- Technical workshops
- Boarding facilities
- Library
- Sports facilities
- Student activities
- Mount Afadja setting (school's distinctive geographical feature)

### Design
- Professional image gallery
- Attractive layout
- Descriptive captions
- Responsive on all devices

---

## PHASE 7: NEWS, MEDIA & EVENTS

### News Centre Components
- Featured news articles
- Latest announcements
- News categories and tags
- Search and filtering
- Individual news article pages with publication dates
- Distinguish upcoming events from past events
- Photo galleries
- Video galleries

### Event Calendar
- Upcoming events
- Past events (archived)
- Event details pages
- Calendar view

### Administrative Content Management
Create mechanism for authorized staff to update news, announcements, and events without modifying source code. (Identify if backend integration needed)

**Critical Requirement:** Do not retain outdated announcements as current information.

---

## PHASE 8: DIGITAL SERVICES DIRECTORY

Inspired by UCC Web Services Directory.

### Directory Features
- Searchable services
- Category filters
- Service descriptions
- Appropriate icons
- Direct access links
- Clear service categorisation

### Services to Include (Only those that exist or can be properly implemented)
- Student Portal
- Staff Portal
- Online Admissions
- Academic Results
- Student Registration
- Staff Services
- E-Learning
- School Announcements
- Academic Calendar
- Digital Resources
- Contact and Support

---

## PHASE 9: STUDENT & STAFF PORTALS

### Preservation Requirements
- Existing authentication systems intact
- Database and permissions unchanged
- Existing routes preserved
- Secure role-based access maintained

### Improvements to Implement
- Improved visual presentation
- Integrated appearance with main website
- Professional styling
- Do not replace working authentication with decorative forms
- Do not expose confidential student/staff information

---

## PHASE 10: FOOTER

### Multi-Column Footer Structure
- School crest and institutional description
- Quick navigation links
- Academic programmes
- Admissions information
- Governance information
- Campus information
- Student and staff portals
- Digital services
- Contact information
- Social media links
- Privacy policy
- Accessibility statement
- Copyright information

---

## PHASE 11: DESIGN SYSTEM

### Existing Colour Palette (Preserve)
- Forest Green primary: #12281c, #1f4d36, #275e42, #3c7350, #e4ede6
- Gold accents: #b3841f, #d6a431, #ecc978, #faf1dc
- Supporting colors: #f6f3ea (paper), #5f6b60 (stone), #d8d2be (line)

### Typography (Preserve)
- Display: IBM Plex Serif
- Body: IBM Plex Sans
- Labels: IBM Plex Sans Condensed
- Maintain fluid responsive scaling via CSS clamp()

### Design Elements
- Consistent heading hierarchy
- Refined cards and content grids
- High-quality photography (authentic only)
- Subtle shadows and borders
- Consistent button styles
- Appropriate icons
- Accessible contrast ratios
- Clear breadcrumbs
- Consistent page layouts

### Responsiveness
- Full responsive design
- Desktop (1180px+)
- Laptop (1024px)
- Tablet (768px)
- Mobile (320px-480px)

---

## PHASE 12: TECHNICAL REQUIREMENTS

### Code Audit Required
1. Examine existing technology stack
2. Review database schema
3. Identify API integrations
4. Document deployment configuration

### Preservation Strategy
- Preserve existing framework
- Preserve database structure
- Preserve API integrations
- Preserve deployment configuration
- Maintain all existing working routes
- Maintain all existing functionality

### Improvements to Implement
- SEO optimization
- Page loading performance
- Accessibility (WCAG 2.1 AA)
- Image optimization
- Security enhancements
- Error handling
- Responsive behaviour
- Code maintainability

### Critical Requirement
Do not create:
- Non-functional buttons
- Fake services
- Broken links
- Placeholder content

---

## DELIVERABLES CHECKLIST

- [ ] Sophisticated navigation system with dropdowns (desktop/tablet/mobile)
- [ ] Redesigned homepage with 17 components
- [ ] Academic portal with 5 programme pages
- [ ] Admissions centre with 6-step workflow (improved)
- [ ] Governance and institutional information section
- [ ] Campus and facilities section with galleries
- [ ] News, media, and events centre with CMS mechanism
- [ ] Digital services directory (searchable)
- [ ] Student and staff portals (visually integrated)
- [ ] Comprehensive institutional footer
- [ ] Responsive design system (all devices)
- [ ] Technical improvements (SEO, performance, accessibility)
- [ ] Documentation and handover guide

---

## Success Criteria

✅ Navigation system: Professional, organized, fully responsive  
✅ Homepage: Institutional presentation, all 17 components present  
✅ Academic section: All 5 programmes with dedicated pages  
✅ Admissions: 6-step workflow improved and professional  
✅ Governance: Leadership, structure, staff directories  
✅ Campus: Authentic photography, professional galleries  
✅ News/Media: CMS capability, organized by date and category  
✅ Digital Services: Searchable, organized, accurate  
✅ Portals: Preserved functionality, improved appearance  
✅ Design: Consistent, responsive, accessible  
✅ Performance: SEO optimized, fast loading, accessible  
✅ Code: Clean, maintainable, documented

---

**Status:** Ready for implementation  
**Priority:** Complete, systematic build following phase order  
**Code Quality:** Production-ready, fully functional, no placeholders
