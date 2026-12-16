# PHASE 11: METADATA UPDATE CONFIGURATION
# Maps each HTML page to its metadata configuration
# Used by the batch update script

$pageMetadata = @{
    "about.html" = @{
        keywords = "AFASTECH, about AFASTECH, school history, vision, mission, core values, leadership, Ghana"
        description = "Learn about Afadjato Senior High Technical School's history, vision, mission, core values, and leadership. Founded 1987 at the foot of Mount Afadja in Hohoe, Ghana."
        ogTitle = "About Afadjato Senior High Technical School"
        ogDescription = "History, vision, mission, and leadership of AFASTECH. World-class secondary education since 1987."
        twitterTitle = "About AFASTECH"
        twitterDescription = "Discover the history, vision, and mission of Afadjato Senior High Technical School."
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "About AFASTECH"; url = "https://afastech.edu.gh/about.html" }
        )
    }
    
    "academics-overview.html" = @{
        keywords = "AFASTECH academics, academic overview, school programmes, education, Ghana secondary school"
        description = "AFASTECH's academic programmes: Agricultural Science, Business, General Arts, Home Economics, and Technical Skills/Applied Technology."
        ogTitle = "Academic Overview — AFASTECH"
        ogDescription = "Explore AFASTECH's five accredited academic programmes and comprehensive learning environment."
        twitterTitle = "Academic Overview"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Academics"; url = "https://afastech.edu.gh/academics-overview.html" }
        )
    }
    
    "programmes.html" = @{
        keywords = "AFASTECH programmes, academic programmes, Agricultural Science, Business, General Arts, Home Economics, Technical Skills"
        description = "AFASTECH's five accredited academic programmes: Agricultural Science, Business, General Arts, Home Economics, and Technical Skills/Applied Technology."
        ogTitle = "Academic Programmes — AFASTECH"
        ogDescription = "Explore our five comprehensive academic programmes designed for excellence."
        twitterTitle = "AFASTECH Academic Programmes"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Academics"; url = "https://afastech.edu.gh/programmes.html" }
        )
    }
    
    "departments.html" = @{
        keywords = "AFASTECH departments, school departments, academic departments, Ghana"
        description = "AFASTECH's academic departments providing specialized instruction across five programmes."
        ogTitle = "Academic Departments — AFASTECH"
        ogDescription = "Learn about our specialized academic departments."
        twitterTitle = "School Departments"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Academics"; url = "https://afastech.edu.gh/departments.html" }
        )
    }
    
    "programme-agricultural-science.html" = @{
        keywords = "Agricultural Science, AFASTECH Agriculture, agricultural education, subjects, careers"
        description = "AFASTECH's Agricultural Science programme offers comprehensive training in modern agriculture, sustainable farming, and agricultural technology."
        ogTitle = "Agricultural Science Programme — AFASTECH"
        ogDescription = "Master agricultural science with AFASTECH's comprehensive programme."
        twitterTitle = "Agricultural Science Programme"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Academics"; url = "https://afastech.edu.gh/programmes.html" },
            @{ position = 3; name = "Agricultural Science"; url = "https://afastech.edu.gh/programme-agricultural-science.html" }
        )
    }
    
    "programme-business.html" = @{
        keywords = "Business programme, AFASTECH business, entrepreneurship, commerce, business education"
        description = "AFASTECH's Business programme prepares students for success in commerce, entrepreneurship, and business management."
        ogTitle = "Business Programme — AFASTECH"
        ogDescription = "Develop business skills with AFASTECH's comprehensive business programme."
        twitterTitle = "Business Programme"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Academics"; url = "https://afastech.edu.gh/programmes.html" },
            @{ position = 3; name = "Business"; url = "https://afastech.edu.gh/programme-business.html" }
        )
    }
    
    "programme-general-arts.html" = @{
        keywords = "General Arts, AFASTECH General Arts, humanities, social sciences, liberal arts"
        description = "AFASTECH's General Arts programme emphasizes critical thinking, communication, and understanding of society."
        ogTitle = "General Arts Programme — AFASTECH"
        ogDescription = "Explore humanities and social sciences with AFASTECH's General Arts programme."
        twitterTitle = "General Arts Programme"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Academics"; url = "https://afastech.edu.gh/programmes.html" },
            @{ position = 3; name = "General Arts"; url = "https://afastech.edu.gh/programme-general-arts.html" }
        )
    }
    
    "programme-home-economics.html" = @{
        keywords = "Home Economics, AFASTECH Home Economics, nutrition, hospitality, family studies"
        description = "AFASTECH's Home Economics programme combines practical skills in nutrition, hospitality, and family studies."
        ogTitle = "Home Economics Programme — AFASTECH"
        ogDescription = "Master practical home economics skills with AFASTECH."
        twitterTitle = "Home Economics Programme"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Academics"; url = "https://afastech.edu.gh/programmes.html" },
            @{ position = 3; name = "Home Economics"; url = "https://afastech.edu.gh/programme-home-economics.html" }
        )
    }
    
    "programme-technical-skills.html" = @{
        keywords = "Technical Skills, applied technology, AFASTECH technical education, vocational training"
        description = "AFASTECH's Technical Skills/Applied Technology programme prepares students for careers in engineering, technology, and skilled trades."
        ogTitle = "Technical Skills Programme — AFASTECH"
        ogDescription = "Build technical expertise with AFASTECH's Technical Skills and Applied Technology programme."
        twitterTitle = "Technical Skills Programme"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Academics"; url = "https://afastech.edu.gh/programmes.html" },
            @{ position = 3; name = "Technical Skills"; url = "https://afastech.edu.gh/programme-technical-skills.html" }
        )
    }
    
    "admissions.html" = @{
        keywords = "AFASTECH admissions, apply to AFASTECH, admission process, Ghana secondary school admissions"
        description = "Apply to Afadjato Senior High Technical School. Learn about admission requirements, the application process, and how to join our school community."
        ogTitle = "Admissions — AFASTECH | Apply Now"
        ogDescription = "Start your AFASTECH journey. Complete admission process with our 6-step workflow."
        twitterTitle = "AFASTECH Admissions"
        twitterDescription = "Apply to Afadjato Senior High Technical School today."
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Admissions"; url = "https://afastech.edu.gh/admissions.html" }
        )
    }
    
    "admission-requirements.html" = @{
        keywords = "AFASTECH admission requirements, entry requirements, qualifications, Ghana"
        description = "AFASTECH admission requirements: CSSPS placement, qualifications, and eligibility criteria."
        ogTitle = "Admission Requirements — AFASTECH"
        ogDescription = "Check AFASTECH's admission requirements and eligibility criteria."
        twitterTitle = "Admission Requirements"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Admissions"; url = "https://afastech.edu.gh/admission-requirements.html" }
        )
    }
    
    "admission-process.html" = @{
        keywords = "admission process, AFASTECH application, 6-step workflow, online application"
        description = "AFASTECH's 6-step admission process: confirm placement, redeem voucher, submit information, select programme, review prospectus, generate admission letter."
        ogTitle = "Admission Process — AFASTECH"
        ogDescription = "Follow our streamlined 6-step admission process to join AFASTECH."
        twitterTitle = "Admission Process"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Admissions"; url = "https://afastech.edu.gh/admission-process.html" }
        )
    }
    
    "admission-fees.html" = @{
        keywords = "AFASTECH school fees, tuition fees, approved charges, boarding fees"
        description = "AFASTECH school fees and approved charges including tuition, boarding, and other student expenses."
        ogTitle = "School Fees — AFASTECH"
        ogDescription = "View AFASTECH's transparent fee structure and approved charges."
        twitterTitle = "School Fees and Charges"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Admissions"; url = "https://afastech.edu.gh/admission-fees.html" }
        )
    }
    
    "campus.html" = @{
        keywords = "AFASTECH campus, school facilities, boarding, classrooms, Mount Afadja, Ghana"
        description = "Explore AFASTECH's modern campus and facilities near Mount Afadja in Hohoe, including classrooms, boarding, library, and laboratories."
        ogTitle = "Campus &amp; Facilities — AFASTECH"
        ogDescription = "Tour AFASTECH's beautiful campus with world-class facilities."
        twitterTitle = "AFASTECH Campus"
        twitterDescription = "Explore our modern campus near Mount Afadja."
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Campus"; url = "https://afastech.edu.gh/campus.html" }
        )
    }
    
    "gallery.html" = @{
        keywords = "AFASTECH gallery, school photos, campus photos, facilities photos, student activities"
        description = "Explore AFASTECH through our photo gallery featuring campus, facilities, classrooms, boarding, library, sports, and student activities."
        ogTitle = "Gallery — AFASTECH"
        ogDescription = "Browse AFASTECH's campus gallery and photo collection."
        twitterTitle = "AFASTECH Photo Gallery"
        twitterCard = "summary_large_image"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Gallery"; url = "https://afastech.edu.gh/gallery.html" }
        )
    }
    
    "news.html" = @{
        keywords = "AFASTECH news, school news, announcements, latest news, school updates"
        description = "Latest news, announcements, and updates from Afadjato Senior High Technical School."
        ogTitle = "News &amp; Updates — AFASTECH"
        ogDescription = "Stay updated with the latest news and announcements from AFASTECH."
        twitterTitle = "AFASTECH News"
        twitterCard = "summary"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "News"; url = "https://afastech.edu.gh/news.html" }
        )
    }
    
    "events.html" = @{
        keywords = "AFASTECH events, school events, event calendar, upcoming events, Ghana"
        description = "AFASTECH event calendar featuring school events, sports, academic activities, and upcoming gatherings."
        ogTitle = "Events — AFASTECH"
        ogDescription = "View AFASTECH's event calendar and upcoming school activities."
        twitterTitle = "AFASTECH Events"
        twitterCard = "summary"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Events"; url = "https://afastech.edu.gh/events.html" }
        )
    }
    
    "achievements.html" = @{
        keywords = "AFASTECH achievements, student achievements, school awards, recognition, excellence"
        description = "Celebrate AFASTECH student achievements, awards, and recognition in academics, sports, and extracurricular activities."
        ogTitle = "Student Achievements — AFASTECH"
        ogDescription = "Explore AFASTECH's outstanding student achievements and awards."
        twitterTitle = "Student Achievements"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Achievements"; url = "https://afastech.edu.gh/achievements.html" }
        )
    }
    
    "publications.html" = @{
        keywords = "AFASTECH publications, school yearbook, school documents, prospectus"
        description = "AFASTECH school publications including yearbooks, prospectus, and official documents."
        ogTitle = "Publications — AFASTECH"
        ogDescription = "Browse AFASTECH's publications and official documents."
        twitterTitle = "School Publications"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Publications"; url = "https://afastech.edu.gh/publications.html" }
        )
    }
    
    "governance.html" = @{
        keywords = "AFASTECH governance, school board, school management, leadership, Ghana"
        description = "AFASTECH's governance structure including school board, management, and institutional leadership."
        ogTitle = "Governance &amp; Administration — AFASTECH"
        ogDescription = "Learn about AFASTECH's governance and institutional leadership."
        twitterTitle = "School Governance"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Governance"; url = "https://afastech.edu.gh/governance.html" }
        )
    }
    
    "staff-directory.html" = @{
        keywords = "AFASTECH staff directory, school staff, teachers, administration, Ghana"
        description = "AFASTECH staff directory featuring school staff, teachers, and administrative personnel."
        ogTitle = "Staff Directory — AFASTECH"
        ogDescription = "Explore AFASTECH's professional staff and leadership team."
        twitterTitle = "Staff Directory"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Staff Directory"; url = "https://afastech.edu.gh/staff-directory.html" }
        )
    }
    
    "services-directory.html" = @{
        keywords = "AFASTECH services, digital services, student portal, staff portal, services directory"
        description = "AFASTECH Web Services Directory - searchable access to student portals, admissions, academic resources, and institutional services."
        ogTitle = "Digital Services — AFASTECH"
        ogDescription = "Access AFASTECH's comprehensive digital services directory."
        twitterTitle = "Digital Services Directory"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Services"; url = "https://afastech.edu.gh/services-directory.html" }
        )
    }
    
    "contact.html" = @{
        keywords = "AFASTECH contact, contact AFASTECH, school phone, school email, contact information"
        description = "Contact Afadjato Senior High Technical School. Get in touch with our administration for inquiries and support."
        ogTitle = "Contact — AFASTECH"
        ogDescription = "Get in touch with AFASTECH through our contact form or direct contact details."
        twitterTitle = "Contact AFASTECH"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Contact"; url = "https://afastech.edu.gh/contact.html" }
        )
    }
    
    "first-year-registration.html" = @{
        keywords = "first-year registration, subject registration, AFASTECH registration, programme selection"
        description = "AFASTECH first-year subject registration and programme selection for newly admitted students."
        ogTitle = "First-Year Registration — AFASTECH"
        ogDescription = "Register your subjects and select your programme at AFASTECH."
        twitterTitle = "First-Year Registration"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Registration"; url = "https://afastech.edu.gh/first-year-registration.html" }
        )
    }
    
    "portal-student.html" = @{
        keywords = "AFASTECH student portal, student login, portal login, student services"
        description = "AFASTECH Student Portal - Secure access to academic records, results, and student services."
        ogTitle = "Student Portal — AFASTECH"
        ogDescription = "Sign in to your AFASTECH student portal."
        twitterTitle = "Student Portal Login"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Student Portal"; url = "https://afastech.edu.gh/portal-student.html" }
        )
    }
    
    "portal-staff.html" = @{
        keywords = "AFASTECH staff portal, staff login, portal login, staff services"
        description = "AFASTECH Staff Portal - Secure access to staff services, records, and institutional resources."
        ogTitle = "Staff Portal — AFASTECH"
        ogDescription = "Sign in to your AFASTECH staff portal."
        twitterTitle = "Staff Portal Login"
        breadcrumb = @(
            @{ position = 1; name = "Home"; url = "https://afastech.edu.gh/" },
            @{ position = 2; name = "Staff Portal"; url = "https://afastech.edu.gh/portal-staff.html" }
        )
    }
}

# Portal admin pages (excluded from search indexing)
$adminPages = @("portal-admin.html", "portal-admin-dashboard.html", "portal-staff-dashboard.html", "portal-student-dashboard.html")

$pageMetadata
