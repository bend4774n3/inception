# Makefile for Inception project

# Colors
GREEN = \033[0;32m
YELLOW = \033[0;33m
RESET = \033[0m

# Variables
DOCKER_COMPOSE_FILE = srcs/docker-compose.yml
DATA_DIR = /home/$(USER)/data
VOLUMES_DIR = $(DATA_DIR)/volumes
WORDPRESS_VOLUME = $(VOLUMES_DIR)/wordpress
MARIADB_VOLUME = $(VOLUMES_DIR)/mariadb

all: setup build

setup:
	@echo "$(YELLOW)Setting up data directories...$(RESET)"
	@mkdir -p $(WORDPRESS_VOLUME)
	@mkdir -p $(MARIADB_VOLUME)
	@echo "$(GREEN)Data directories created!$(RESET)"

build:
	@echo "$(YELLOW)Building and starting containers...$(RESET)"
	@docker-compose -f $(DOCKER_COMPOSE_FILE) up --build
	@echo "$(GREEN)Containers are up and running!$(RESET)"

down:
	@echo "$(YELLOW)Stopping containers...$(RESET)"
	@docker-compose -f $(DOCKER_COMPOSE_FILE) down
	@echo "$(GREEN)Containers stopped!$(RESET)"

clean: down
	@echo "$(YELLOW)Cleaning up containers, networks, and volumes...$(RESET)"
	@docker-compose -f $(DOCKER_COMPOSE_FILE) down -v
	@echo "$(GREEN)Cleanup complete!$(RESET)"

fclean: clean
	@echo "$(YELLOW)Removing data directories...$(RESET)"
	@sudo rm -rf $(DATA_DIR)
	@echo "$(GREEN)Data directories removed!$(RESET)"
	@echo "$(YELLOW)Pruning Docker system...$(RESET)"
	@docker system prune -af
	@echo "$(GREEN)Docker system pruned!$(RESET)"

re: fclean all

.PHONY: all setup build down clean fclean re
