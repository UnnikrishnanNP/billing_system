# Billing System

A Ruby on Rails application for managing product billing, inventory, and customer receipts with denomination handling and email invoicing.

## Features
- Product management (CRUD)
- Bill creation with multiple products and quantity
- Inventory management (stock updates on billing)
- Denomination management and change calculation
- Customer email invoicing (with mailer previews)
- Test coverage for models, controllers, and mailers

## Requirements
- Ruby 3.4.4
- Rails 8.0.2
- PostgreSQL

## Setup
1. **Clone the repository:**
   ```sh
   git clone <repo-url>
   cd billing_system
   ```
## Dockerized Development & Deployment

This app is fully dockerized for both development and production.

### Quick Start (Development)

1. **Build and start all services:**
   ```sh
   docker-compose up --build
   ```
   This will start the Rails app, PostgreSQL, Redis, and Sidekiq in development mode.

2. **Access the app:**
   - Web: [http://localhost:3000](http://localhost:3000)
   - Sidekiq dashboard: [http://localhost:3000/sidekiq](http://localhost:3000/sidekiq)

3. **Run database setup/migrations:**
   In a separate terminal:
   ```sh
   docker-compose exec web bin/rails db:setup
   # or, if already set up:
   docker-compose exec web bin/rails db:migrate
   ```

### Production Build (example)

1. **Build the production image:**
   ```sh
   docker build -t billing_system .
   ```
2. **Run the container:**
   ```sh
   docker run -d -p 80:80 -e RAILS_MASTER_KEY=<your-master-key> --name billing_system billing_system
   ```

- See `Dockerfile` and `Dockerfile.dev` for details.
- See `docker-compose.yml` for service configuration.

## Mailer Previews
- Visit [http://localhost:3000/rails/mailers/bill_mailer/invoice_email](http://localhost:3000/rails/mailers/bill_mailer/invoice_email) to preview invoice emails.

## API Endpoints
- `/products` - Product management
- `/bills` - Bill creation and listing

## Configuration
- Database: see `config/database.yml`
- Email: see `app/mailers/bill_mailer.rb` and configure SMTP as needed

## Business Logic
- Bills cannot be created with insufficient stock or payment
- Denominations for change are calculated and returned
- All business logic is covered by tests in `test/`

## Contributing
Pull requests are welcome. For major changes, please open an issue first.

## License
[MIT](LICENSE)
