# Rails general guide
* Use RVM as your package manager
* Don't commit gemset to git
* Don't commit ruby to git
* Don't commit .ruby-version file
* Don't commit .ruby-gemset file
* Explicit lock down gem version for a project
* Prepare and update seed files
* Always create admin accounts using the following conventions, where XXX is the name of the app
    * login : admin@xxx.com
    * password : xxx123!

## Project setup guide
* Use Heroku for staging server, configure the app to run on free dynos.
* Setup a trello board using the VLT Labs project template, invite stakeholders to trello board
* Setup Slack channels, invite stakeholders to trello board

## The case for Heroku
* We work with startups that regularly do not have devops capabilities
* We work with startups that might have devops capabilities but might not want to dedicate the resources to devops, because devops in this case is also their Lead Developer + CTO 

## The case for moving off Heroku
* It's cheaper for them in the long run

## Starting projects
* Always use latest stable ruby and rails
* Always use ~> for the rails version, e.g. gem 'rails' '~> 4.1.3'
* Choose a database (postgres, mongodb)
* Create new app without minitest (We use rspec) and with PostgreSQL
* rails new -T app_name --database=postgresql
* Set up config/database.yml => config/database.yml.sample
* Set up .ruby-version and .ruby-gemset
* Set up git

## Set up test
* Set up [`rspec`](https://github.com/rspec/rspec-rails)
* `rails generate rspec:install`
* Set up [`database-cleaner`](https://github.com/DatabaseCleaner/database_cleaner)

## Style guide
* Ruby Style Guide https://github.com/bbatsov/ruby-style-guide
* Rails Style Guide https://github.com/bbatsov/rails-style-guide

## Testing
* Minimum to test controllers and models for core workflow of the app

## Front end JS framework
* Angular

## Delivery
* Check with PM to make sure pertinent paperwork has already been processed prior to handover
* Promote current staging to production
* Create new staging if development is to continue
* Hand over production heroku dyno
* Hand over keys for 3rd party providers that are not apps provided by Heroku like Braintree
* Copy Trello board to client
* Clone repo of code to client