package main

import (
	"github.com/Tadabbr/tadabbr/internal/config"
	"github.com/Tadabbr/tadabbr/internal/logging"
)

func main() {
	cfg := config.LoadConfig()
	logging.InitLogger(cfg)
}
