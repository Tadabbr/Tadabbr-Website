package logging

import (
	"log/slog"
	"os"

	"github.com/Tadabbr/tadabbr/internal/config"
)

func InitLogger(cfg *config.Config) {
	var logger *slog.Logger
	opts := &slog.HandlerOptions{
		Level:     slog.LevelInfo,
		AddSource: false,
	}

	if cfg.Primary.Env == "production" {
		logger = slog.New(slog.NewJSONHandler(os.Stdout, opts))
	} else {
		opts.Level = slog.LevelDebug
		opts.AddSource = true
		logger = slog.New(slog.NewTextHandler(os.Stdout, opts))
	}
	slog.SetDefault(logger)
}
