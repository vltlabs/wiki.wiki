
## Setup Steps

* List Heroku services that need replacement (like sendgrid and new relic etc.)
* Create accounts for all services requiring replacement
* Setup requirements on Primary server
    * App server
    * Database server
    * Proxy server
* Automated db backup
* Setup slave database for DB backup
* Setup offsite database backup if required

## Migration Steps

* Configure application to use new 3rd party API keys
* Export an instance of current production data
* Run integration and unit tests on new server
* All tests need to pass
* Put Heroku on maintenance mode
* Extract latest database dump
* Import database into new server
* Point domain name to new IP address
* Use Passenger for app server
* Use Nginx as proxy server

