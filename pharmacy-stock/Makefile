TOMCAT_HOME    := $(HOME)/tomcat10
APP_DIR        := $(shell pwd)
WAR_NAME       := pharmacy-stock-1.0.war
CATALINA_OPTS  := -Dapp.env.dir=$(APP_DIR)

# Load .env for DB credentials (if present)
-include $(APP_DIR)/.env
export DB_HOST DB_PORT DB_NAME DB_USER DB_PASSWORD
DB_HOST    ?= localhost
DB_PORT    ?= 5432
DB_NAME    ?= pharmacy_db
PSQL       = PGPASSWORD=$(DB_PASSWORD) psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME)
MIGR_DIR   := $(APP_DIR)/src/main/resources/db/migrations

.PHONY: build deploy start stop restart clean logs db-status \
        migrate migrate-status migrate-reset migrate-new help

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

## db-status: check PostgreSQL and list tables
db-status:
	@echo "→ PostgreSQL status:"
	@pg_isready -h $(DB_HOST) -p $(DB_PORT)
	@$(PSQL) -c "\dt" 2>/dev/null || true

## migrate: run all pending SQL migrations manually (bypasses MigrationRunner)
migrate:
	@echo "→ Running pending migrations..."
	@for f in $(shell ls $(MIGR_DIR)/V*.sql | sort); do \
		VER=$$(basename $$f | sed 's/__.*//'); \
		EXISTS=$$($(PSQL) -tAc "SELECT COUNT(*) FROM schema_migrations WHERE version='$$VER'" 2>/dev/null || echo 0); \
		if [ "$$EXISTS" = "0" ]; then \
			echo "  Applying: $$(basename $$f)"; \
			$(PSQL) -f $$f && \
			$(PSQL) -c "INSERT INTO schema_migrations (version, filename) VALUES ('$$VER', '$$(basename $$f)')"; \
		else \
			echo "  Skipping: $$(basename $$f) (already applied)"; \
		fi; \
	done
	@echo "✓ Migrations done"

## migrate-status: show applied vs pending migrations
migrate-status:
	@echo ""
	@echo "Migration status:"
	@echo "─────────────────────────────────────────"
	@for f in $(shell ls $(MIGR_DIR)/V*.sql | sort); do \
		VER=$$(basename $$f | sed 's/__.*//'); \
		EXISTS=$$($(PSQL) -tAc "SELECT COUNT(*) FROM schema_migrations WHERE version='$$VER'" 2>/dev/null || echo 0); \
		if [ "$$EXISTS" = "1" ]; then \
			echo "  ✓ applied   $$(basename $$f)"; \
		else \
			echo "  ✗ pending   $$(basename $$f)"; \
		fi; \
	done
	@echo ""

## migrate-reset: DROP all tables and re-run all migrations (DESTRUCTIVE)
migrate-reset:
	@echo "⚠ This will DROP all tables in $(DB_NAME) and re-apply all migrations."
	@read -p "Type YES to confirm: " c && [ "$$c" = "YES" ] || (echo "Aborted."; exit 1)
	@echo "→ Dropping all tables..."
	@$(PSQL) -c "DROP TABLE IF EXISTS sale_items, sales, stock_movements, medicines, users, suppliers, categories, schema_migrations CASCADE;"
	@$(MAKE) migrate
	@echo "✓ Database reset complete"

## migrate-new: create a new blank migration file (usage: make migrate-new NAME=add_something)
migrate-new:
	@[ -n "$(NAME)" ] || (echo "Usage: make migrate-new NAME=describe_change"; exit 1)
	@NEXT=$$(ls $(MIGR_DIR)/V*.sql 2>/dev/null | wc -l | tr -d ' '); \
	 NEXT=$$((NEXT + 1)); \
	 FILE=$(MIGR_DIR)/V$${NEXT}__$(NAME).sql; \
	 echo "-- Migration V$${NEXT}: $(NAME)" > $$FILE; \
	 echo "" >> $$FILE; \
	 echo "✓ Created: $$FILE"

## help: list available commands
help:
	@echo ""
	@echo "Usage: make <command>"
	@echo ""
	@grep -E '^## ' Makefile | sed 's/## /  /'
	@echo ""
