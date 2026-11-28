# QUOTED

A quotation management platform for freelancers, independent professionals and small businesses.

## Overview

QUOTED simplifies the process of creating, managing and sharing business quotations. The application replaces manual calculations, spreadsheets and scattered customer records with a centralized digital workspace.

The project was developed with an emphasis on simplicity, usability, data security and low infrastructure costs.

## Live Demo

https://quoted.abnd.workers.dev

## Features

- User registration and authentication
- Individual business workspaces
- Business and customer information
- Dynamic quotation creation
- Automatic pricing calculations
- Tax and discount management
- Quotation status tracking
- PDF export and printing
- WhatsApp sharing
- Cloud-based data storage
- Responsive desktop and mobile interface

## Technology Stack

- HTML5
- CSS3
- JavaScript
- Supabase
- PostgreSQL
- Cloudflare Workers
- GitHub

## Architecture

QUOTED uses a serverless architecture where the frontend is hosted on Cloudflare Workers and communicates directly with Supabase for authentication and database operations.

This eliminates the need for a dedicated backend server while reducing infrastructure costs and maintenance requirements.

## Database Design

The PostgreSQL database consists of four application-specific tables.

- quoted_profiles: Stores business profile information.
- quoted_customers: Stores customer information.
- quoted_quotations: Stores quotation records.
- quoted_items: Stores individual products and services associated with quotations.

Relational constraints maintain data integrity across these tables.

## Security

- Supabase authentication
- PostgreSQL Row Level Security
- User-specific data ownership
- Cross-user foreign-key constraints
- Database-level input validation
- Transactional quotation saving
- HTTPS communication

## Engineering Decisions

The application was designed around minimal infrastructure requirements, separation of user data and reliable database operations.

Transactional database operations are used to prevent incomplete quotation records. Application-specific tables allow the project to operate within shared database infrastructure without interfering with unrelated applications.

## Running Locally

Clone the repository.

    git clone https://github.com/ABHINAND-KAVUNGAL/QUOTED.git
    cd QUOTED

Start a local development server.

    python3 -m http.server 8000 --directory public

Open http://localhost:8000 in your browser.

A configured Supabase backend is required for authentication and database operations.

## Deployment

The application is hosted on Cloudflare Workers using static asset hosting.

The GitHub repository is connected to Cloudflare, allowing updates to be deployed automatically when changes are pushed to the main branch.

## Future Improvements

- Quotation-to-invoice conversion
- Dedicated customer management dashboard
- Custom quotation templates
- Business branding
- Digital quotation acceptance
- Automated follow-up reminders
- Email delivery
- Business analytics

## Project Status

The initial MVP is publicly deployed. Further functionality, usability and multi-user security testing are ongoing.

## Author

Abhinand Kavungal

Developed as part of an independent initiative to build 100 practical software projects.
