package main

import (
	"github.com/Tadabbr/tadabbr/internal/config"
	"github.com/Tadabbr/tadabbr/internal/logging"
	"github.com/Tadabbr/tadabbr/internal/validation"
)

func main() {
	validate := validation.DefaultValidator()
	cfg := config.LoadConfig(validate)
	logging.InitLogger(cfg)
}
