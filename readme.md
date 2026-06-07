# Project title - ThemesLab Manager

ThemesLab Manager is a robust, ColdBox-powered web application designed to allow clients and administrators to manage, upload, and preview HTML/CSS/JS themes and templates. Users can securely log in, upload theme `.zip` files (which are automatically extracted), manage theme metadata, and view live previews directly in the browser.

---

## 🚀 Getting Started

### Minimum Requirements
- **CommandBox**: CLI and package manager for CFML (ColdFusion/Lucee). Download here.
- **CFML Engine**: Lucee 5+ (or Adobe ColdFusion 2018+).
- **Database**: MySQL 8 or MariaDB.
- **Docker & Docker Compose** (Optional, but included for a quick containerized setup).

### Installation (CommandBox)
1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd ThemesLabManager
   ```
2. **Install Dependencies:**
   Run the following CommandBox command to install required modules (like `cbValidation`, `cbMessageBox`, etc.):
   ```bash
   box install
   ```
3. **Environment Setup:**
   Create a `.env` file in the root directory (you can copy from an `.env.example` if available) and configure your database credentials:
   ```env
   DB_DRIVER=MySQL
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=coldbox
   DB_USER=root
   DB_PASSWORD=your_password
   ```
4. **Start the Server:**
   ```bash
   box start
   ```
   The application will be accessible at `http://127.0.0.1:[port]`.

### Installation (Docker Compose)
A `docker-compose.yml` file is included to quickly spin up a Lucee 5 container and a MySQL 8 database.
1. Run `docker-compose up -d`.
2. Access the application at http://localhost:8080 (or `https://localhost:8443`).

---

## List of modules/sections completed -(CRUD completed)
  -> User registeration
  -> User login (authentication)
  -> Session creation
  -> Create or upload theme
  -> View list of themes 
  -> Delete themes
  -> Update themes/edit metadata of template
  -> Theme Live preview
  -> Versioning of themes
  -> Theme cloning
  -> Super Admin dashboard (Theme approvals & UI display)

## List of modules/section in progress-
  ->  Modifying the theme list table to show data 

## List of modules/section not started yet- 
  -> Assign to lab

---------------------------------------------------------------------------------
## Features

### Authentication & Session Management :-
- Client registration and login with **server-side validation**.
- Validations powered by **cbValidation**.
- Secure email existence checks and password confirmation.
- Sessions created on successful login and displayed on the profile card in the dashboard.
- **Interceptors** -  restrict unauthorized users from accessing admin modules.
                   -  restrict multiple dashboard login access - only one user at a time.

### Client Dashboard :-
- Centralized dashboard to manage templates and navigate through options.
- Profile card displays logged-in client details.
- Quick access to create, view, delete, and update templates.

### Template Management
- Upload `.zip` files containing templates.
- Add template details like:
  - Theme Name
  - Description
  - Slug
  - Tags
  - Status (**Active / Inactive**)
  - Thumbnail
  - Template Category
  - Version (**default: 1.1**)
  - Lab Status (**default: Unassigned**)
- Automatic extraction of `.zip` files and storage of thumbnails.
- Template listing powered by **jQuery DataTables** for searching, sorting, and pagination.
- Delete templates and edit metadata
- Live preview of themes
- Versioning of themes to manage multiple iterations
- Theme cloning for quick duplication

### Error & Notification Handling
- Uses **cbMessageBox** module for success, error, and informational popups.

---------------------------------------------------------------------------------
## Project Workflow:- 

1. **Client Registration**  
   - Register using **name, email, and password** with cbValidation.
   - Server-side validation ensures **email uniqueness**.
2. **Client Login**  
   - Validates credentials; on success, redirects to the dashboard.
   - Failed logins display informative error messages.
3. **Session Handling**  
   - Successful logins create a **session** stored in the dashboard.
   - Unauthenticated users are **blocked** using interceptors.
4. **Dashboard Navigation**  
   - Access various template-related functionalities.
   - Logout option clears the session and returns the client to the home page.
5. **Template Management**  
   - Upload `.zip` files, enter template details, and manage uploaded templates.
6. **Error Handling**  
   - Informational success/failure popups handled by **cbMessageBox**.

Note : Here the category table will be handled by super-admin, to show only those category list that are active and the User will only be able to select from the active category options . Hence currently this table is not editable. 

---------------------------------------------------------------------------------

## Modules & Status:-
-----------------------------------------------------------------------------------------------------------
| Module               | Status           | Description 
|----------------------|---------------   |-------------
| User Registration    | ✅ Completed    | Clients can create accounts using email and password validations. 
| User Login           | ✅ Completed    | Authentication handled using cbValidation & secure session storage. 
| Session Management   | ✅ Completed    | Sessions created on login; displayed in the dashboard. 
| Create/Upload Themes | ✅ Completed    | Upload `.zip` files with associated template metadata. 
| View Themes List     | ✅ Completed    | See uploaded templates in a paginated, searchable list. 
| Delete Themes        | ✅ Completed    | Remove templates from the system. 
| Edit Themes          | ✅ Completed     | Allow clients to edit template details. 
| Live Preview         | ✅ Completed    | Preview uploaded themes directly within the dashboard. 
| Versioning           | ✅ Completed    | Enable multiple versions for the same theme. 
| Theme Cloning        | ✅ Completed    | Duplicate an existing theme for faster template creation.
| Super Admin          | ✅ Completed    | Super Admins can view all templates, approve themes, and display them on the UI.

---------------------------------------------------------------------------------
## Client Dashboard Features
- **Back to Home** → Navigate to the landing page.
- **Create Theme** → Upload `.zip` templates with metadata.
- **Delete Templates** → Delete a template metadata from database.
- **Edit Template**  → Modify existing theme details.
- **Live Preview** → Preview the uploaded template.
- **Theme Cloning** → Duplicate an existing template quickly.
- **Versions** → Manage and track multiple versions of a theme.
- **Logout** → End session and redirect to the home page.

---------------------------------------------------------------------------------
## Super Admin Features
- **Global Template View** → View and manage all templates uploaded by all clients across the system.
- **Theme Approval** → Review and approve uploaded themes before they go live.
- **UI Display Management** → Select and feature templates from different users on the website's landing page.
- **Category Management** → Manage active/inactive categories that clients can choose from.

---------------------------------------------------------------------------------

## Create Theme Module
- Upload `.zip` files into the system.
- Automatically extracts the contents into:  
  `modules_app/admin/includes/uploads/extracted`
- Thumbnails uploaded into:  
  `modules_app/admin/includes/uploads/extracted/{theme_name}/thumbnail.png`
- Default values applied:
  - **Version:** `1.1`
  - **Lab Status:** `Unassigned`
- Stores metadata in the database, including:
  - Theme name, slug, description, tags, category, status, and timestamps.

## Edit theme module 
- Edit the metadata of template 
- **cbValidation** used to validate update form
- Thumbnail can also be edited :-
    - If a new thumbnail is selected then it gets assigned into the extracted folder that was created dyanamically.
    - If no new file chosen for thumbnail then the older one persists.  

---------------------------------------------------------------------------------

## Upcoming Enhancements :-
- **Dashboard Statistics** → Display real-time data insights and template usage metrics.
- **User-Specific Template Management** → In future updates, a `userId` column will be added in the templates table.  
  This will ensure that a logged-in client can only view and manage **their own templates**.
    - On the **frontend**, a dedicated **User Dashboard Page** will be created:
        - Displays the user's templates in attractive **cards**.
        - Each card will allow live preview of templates.
        - Includes an interactive **thumbnail gallery** and **slider** for a better experience.
        - Fully personalized, making it unique for each client.

---------------------------------------------------------------------------------

## Technology Stack
- **Framework:** ColdBox MVC  
- **Language:** CFML (ColdFusion Markup Language)
- **Database:** MySQL / MariaDB
- **Frontend:** HTML, CSS, JavaScript, jQuery, Bootstrap
- **Modules Used:**
  - **cbValidation** → Form validations.
  - **cbMessageBox** → Success/error popup messages.
  - **Interceptor** → Secure route protection.
  - **jQuery DataTables** → Searchable & paginated template lists.

---------------------------------------------------------------------------------

## Folder Structure

ThemesLabManager/
├── modules_app/
│   └── admin/                # Admin dashboard module
│       ├── handlers/         # Controllers for dashboard actions
│       ├── views/            # Admin panel UI views
│       ├── layouts/          # Template layouts for admin module
│       ├── services/         # Business logic services
│       └── includes/
│           └── uploads/
│               ├── zips/     # Raw uploaded template .zip files
│               └── extracted # Extracted template folders + thumbnails
└── ...
