package config

import (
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

func LoadConfig() *Config {
	k := koanf.New(".")
	err := k.Load(file.Provider("config.yml"), yaml.Parser())
	if err != nil {
		panic("couldn't unmarshal config")
	}

	cfg := &Config{}
	err = k.Unmarshal("", cfg)
	if err != nil {
		panic("couldn't unmarshal config")
	}
	return cfg
}
