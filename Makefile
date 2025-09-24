kong-postgres:
	COMPOSE_PROFILES=database KONG_DATABASE=postgres docker compose up -d
	@echo "Imagen docker Kong iniciada"

kong-dbless:
	docker compose up -d
	@echo "Imagen Kong sin base de datos"

kong-down:
	docker compose down
	@echo "Imagenes terminadas"

clean:
	docker compose kill
	docker compose rm -f
