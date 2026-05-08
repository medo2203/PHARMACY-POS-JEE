TOMCAT_HOME    := $(HOME)/tomcat10
APP_DIR        := $(shell pwd)
WAR_NAME       := pharmacy-stock-1.0.war
CATALINA_OPTS  := -Dapp.env.dir=$(APP_DIR)

.PHONY: build deploy start stop restart clean logs db-status help

## build: compile and package the WAR
build:
	@echo "→ Building $(WAR_NAME)..."
	@mvn clean package -q
	@echo "✓ Build complete: target/$(WAR_NAME)"

## deploy: build + copy WAR to Tomcat webapps
deploy: build
	@echo "→ Deploying to Tomcat..."
	@cp target/$(WAR_NAME) $(TOMCAT_HOME)/webapps/
	@echo "✓ Deployed — http://localhost:8080/pharmacy-stock-1.0/"

## start: start Tomcat with correct env
start:
	@echo "→ Starting Tomcat..."
	@CATALINA_OPTS="$(CATALINA_OPTS)" $(TOMCAT_HOME)/bin/startup.sh
	@echo "✓ Tomcat started — http://localhost:8080"

## stop: stop Tomcat
stop:
	@echo "→ Stopping Tomcat..."
	@$(TOMCAT_HOME)/bin/shutdown.sh || true
	@echo "✓ Tomcat stopped"

## restart: stop, clean work dir, redeploy and start
restart: stop
	@sleep 2
	@rm -rf $(TOMCAT_HOME)/webapps/pharmacy-stock-1.0 \
	         $(TOMCAT_HOME)/work/Catalina/localhost/pharmacy-stock-1.0
	@$(MAKE) deploy
	@$(MAKE) start

## logs: tail the app log file
logs:
	@tail -f $(APP_DIR)/logs/pharmacy_app.log

## tomcat-logs: tail Tomcat's catalina.out
tomcat-logs:
	@tail -f $(TOMCAT_HOME)/logs/catalina.out

## clean: remove Maven build artifacts
clean:
	@mvn clean -q
	@echo "✓ Cleaned"

## db-status: check PostgreSQL and pharmacy_db connectivity
db-status:
	@echo "→ PostgreSQL status:"
	@pg_isready -h localhost -p 5432 && psql -U pharmacy_user -d pharmacy_db -c "\dt" || true

## help: list available commands
help:
	@echo ""
	@echo "Usage: make <command>"
	@echo ""
	@grep -E '^## ' Makefile | sed 's/## /  /'
	@echo ""
