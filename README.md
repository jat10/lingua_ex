# Lingua

[![Hex pm](http://img.shields.io/hexpm/v/lingua.svg?style=flat)](https://hex.pm/packages/lingua)
![Elixir CI](https://github.com/www-zaq-ai/lingua_ex/workflows/Elixir%20CI/badge.svg)
![License](https://img.shields.io/hexpm/l/lingua)
![Hex.pm](https://img.shields.io/hexpm/dw/lingua)
[![Coverage Status](https://coveralls.io/repos/github/www-zaq-ai/lingua_ex/badge.svg?branch=main)](https://coveralls.io/github/www-zaq-ai/lingua_ex?branch=main)

Lingua is an [Elixir][0] wrapper for the [Rust][1] [lingua][2] crate with [Rustler][3].

## Summary

Lingua is a NIF-based bridge for the [lingua][2] [Rust][1] language detection library.

## Usage

```
iex> Lingua.detect("this is definitely English")
{:ok, :english}

iex> Lingua.detect("וזה בעברית")
{:ok, :hebrew}

iex> Lingua.detect("państwowych", builder_option: :with_languages, languages: [:english, :russian, :polish])
{:ok, :polish}

iex> Lingua.detect("ѕидови", builder_option: :all_languages_with_cyrillic_script)
{:ok, :macedonian}

iex> Lingua.detect("כלב", builder_option: :with_languages, languages: [:english, :russian, :polish])
{:ok, :no_match}

iex> Lingua.detect("what in the world is this", builder_option: :with_languages, languages: [:english, :russian, :hebrew], compute_language_confidence_values: true)
{:ok, [english: 1.0]}
```

## Installation

This ZAQ fork of [Josh Rotenberg’s lingua_ex](https://github.com/joshrotenberg/lingua_ex)
pins Rust Lingua to 1.8.0 with all 75 languages enabled.
Supported platforms download a precompiled native library and verify its SHA-256 checksum
against the committed checksums. Rust is not required to install these binaries.
The installer downloads precompiled libraries from the matching `www-zaq-ai/lingua_ex` release.
The release also builds NIF 2.16 and 2.17 for manual consumers. The default
installer selects NIF 2.15. The matching versioned release must contain the archives listed in the committed
checksum file before that version can be installed without Rust.

To build this repository from source, install Rust/Cargo 1.91 or newer and a C linker, then run
`LINGUA_BUILD=1 mix compile`. Rust 1.91.1 is the tested build toolchain.
Applications forcing a source build must also add Rustler as a direct dependency.

Add a reviewed commit from the maintained fork to `mix.exs`, replacing
`COMMIT_SHA` with its full Git revision:

```elixir
def deps do
  [
    {:lingua, github: "www-zaq-ai/lingua_ex", ref: "COMMIT_SHA"}
  ]
end
```

Documentation can be generated with [ExDoc](https://github.com/elixir-lang/ex_doc)
and published on [HexDocs](https://hexdocs.pm). Once published, the docs can
be found at [https://hexdocs.pm/lingua](https://hexdocs.pm/lingua).


[0]: https://elixir-lang.org
[1]: https://www.rust-lang.org 
[2]: https://crates.io/crates/lingua
[3]: https://hex.pm/packages/rustler
