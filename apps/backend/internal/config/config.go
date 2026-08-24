package config

import (
	"fmt"
	"log/slog"
	"os"

	"github.com/go-playground/validator/v10"
	"github.com/knadh/koanf/parsers/yaml"
	"github.com/knadh/koanf/providers/file"
	"github.com/knadh/koanf/v2"
)

type Config struct {
	Primary  Primary        `koanf:"primary" validate:"required"`
	Database DatabaseConfig `koanf:"database" validate:"required"`
	Redis    RedisConfig    `koanf:"redis" validate:"required"`
}

type Primary struct {
	Env                string   `koanf:"env" validate:"required"`
	Port               string   `koanf:"port" validate:"required"`
	RequestTimeout     int      `koanf:"read_timeout" validate:"required"`
	CORSAllowedOrigins []string `koanf:"cors_allowed_origins" validate:"required"`
}

type DatabaseConfig struct {
	Host         string `koanf:"host" validate:"required"`
	Port         int    `koanf:"port" validate:"required"`
	User         string `koanf:"user" validate:"required"`
	Password     string `koanf:"password"`
	Name         string `koanf:"name" validate:"required"`
	SSLMode      string `koanf:"ssl_mode" validate:"required"`
	MaxOpenConns int    `koanf:"max_open_conns" validate:"required"`
}

type RedisConfig struct {
	Addr     string `koanf:"address" validate:"required"`
	Password string `koanf:"password"`
	Database int    `koanf:"database"`
}

func LoadConfig(validate *validator.Validate) *Config {
	// errors here will terminate the program
	// because returning an incorrect configuration
	// might very likely crash the backend.

	k := koanf.New(".")
	err := k.Load(file.Provider("config.yml"), yaml.Parser())
	if err != nil {
		slog.Error("couldn't unmarshal config")
		os.Exit(1)
	}

	cfg := &Config{}
	err = k.Unmarshal("", cfg)
	if err != nil {
		slog.Error("couldn't unmarshal config")
		os.Exit(1)
	}

	err = validate.Struct(cfg)
	if err != nil {
		validateErrs, ok := err.(validator.ValidationErrors)
		if ok {
			for _, err := range validateErrs {
				slog.Error(fmt.Sprintf("failed to verify struct: %v %v", err.StructField(), err.ActualTag()))
				os.Exit(1)
			}
		} else {
			os.Exit(1)
		}
	}
	return cfg
}
