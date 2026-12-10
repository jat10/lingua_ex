defmodule Lingua.MixProject do
  use Mix.Project

  @version "0.3.7"

  def project do
    [
      app: :lingua,
      version: @version,
      # The wrapper declares Elixir 1.13+. Source builds with Rustler 0.37 require 1.15+.
      # CI tests Elixir/OTP pairs 1.15/25, 1.16/26, 1.17/27, and 1.20/28.
      elixir: "~> 1.13",
      start_permanent: Mix.env() == :prod,
      description: description(),
      test_coverage: [tool: ExCoveralls],
      package: package(),
      deps: deps()
    ]
  end

  defp description do
    "An Elixir wrapper around the Rust Lingua language detection library."
  end

  defp package do
    [
      maintainers: ["Josh Rotenberg"],
      licenses: ["Apache-2.0"],
      links: %{
        "GitHub" => "https://github.com/www-zaq-ai/lingua_ex",
        "Upstream" => "https://github.com/joshrotenberg/lingua_ex"
      },
      name: :lingua,
      files: [
        "lib",
        "mix.exs",
        "README.md",
        "LICENSE",
        "native/lingua_nif/Cargo.*",
        "native/lingua_nif/.cargo",
        "native/lingua_nif/src",
        "checksum-*.exs"
      ]
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp deps do
    [
      {:rustler_precompiled, "~> 0.8.4"},
      {:rustler, "~> 0.37.1", optional: true},
      {:credo, "~> 1.7.19", only: [:dev, :test], runtime: false},
      {:excoveralls, "~> 0.16", only: :test},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.34", only: :dev, runtime: false}
    ]
  end
end
