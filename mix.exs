defmodule Honey.MixProject do
  use Mix.Project

  @source_url "https://github.com/lac-dcc/honey-potion"
  @version "0.2.0"

  def project do
    [
      app: :honey,
      name: "Honey Potion",
      version: @version,
      elixir: "~> 1.12",
      start_permanent: Mix.env() == :prod,
      package: package(),
      description: description(),
      deps: deps(),
      docs: docs(),
      aliases: aliases()
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp deps do
    [
      {:ex_doc, ">= 0.0.0", only: :dev, runtime: false}
    ]
  end

  defp description do
    "Honey Potion is a compiler that translates a subset of Elixir into eBPF programs."
  end

  def package do
    [
      files: ~w(lib guides .formatter.exs mix.exs README.md LICENSE),
      maintainers: [
        "Compilers Laboratory - Federal University of Minas Gerais (UFMG), Brazil",
        "Adriano Santos - <solid.sistemas@gmail.com>"
      ],
      licenses: ["GPL-3.0-only"],
      links: %{
        "GitHub" => @source_url,
        "Changelog" => "https://hexdocs.pm/honey/changelog.html"
      }
    ]
  end

  defp docs do
    [
      main: "Honey",
      homepage_url: @source_url,
      source_url: @source_url,
      source_ref: @version,
      logo: "resources/assets/honey.png",
      assets: "resources/assets",
      formatters: ["html"],
      extras: [
        "guides/getting_started/quickstart.md",
        "guides/getting_started/language.md",
        "guides/advanced/mix_tasks.md",
        "guides/advanced/Logger.md",
        "guides/advanced/concepts/honey.md",
        "guides/advanced/concepts/makefile.md",
        "guides/cheatsheets/syntax_cheatsheet.md",
        "guides/cheatsheets/commands_cheatsheet.md",
        "guides/cheatsheets/helpers_cheatsheet.md"
      ],
      skip_undefined_reference_warnings_on: ["README.md"],
      groups_for_modules: [
        API: [
          Honey
        ],
        AST: [
          Honey.AST.RecursionExpansion
        ],
        Analysis: [
          Honey.Analysis.AstSize,
          Honey.Analysis.ElixirTypes,
          Honey.Analysis.StaticAnalysis
        ],
        Codegen: [
          Honey.Codegen.Boilerplates,
          Honey.BpfHelpers
        ],
        Compiler: [
          Honey.Compiler.CodeGenerator,
          Honey.Compiler.Translator,
          Honey.Compiler.Pipeline,
          Honey.Compiler.EbpfCompiler
        ],
        "Mix Tasks": [
          Mix.Tasks.Honey.Install,
          Mix.Tasks.Honey.Uninstall,
          Mix.Tasks.Honey.Run,
          Mix.Tasks.Honey.List
        ],
        Optimizations: [
          Honey.Optimization.Optimizer,
          Honey.Optimization.ConstantPropagation,
          Honey.Optimization.DeadCodeElimination,
          Honey.Optimization.TypePropagation
        ],
        Runtime: [
          Honey.Runtime.Info,
          Honey.Runtime.TranslatedCode
        ],
        Types: [
          Honey.TypeSet
        ],
        Utils: [
          Honey.Utils.Core,
          Honey.Utils.Directories,
          Honey.Utils.Guard,
          Honey.Utils.Write
        ]
      ],
      groups_for_extras: [
        "Getting Started": ~r"^guides/getting_started/",
        Advanced: ~r"^guides/advanced/",
        Cheatsheets: ~r"^guides/cheatsheets/"
      ]
    ]
  end

  defp aliases do
    [
      # The Honey.Mix.Tasks.CompileBPF.run function currently has no use. It has been left as a reference of
      # where code can be added for it to be executed before the compilation step of Elixir.
      # compile: ["compile", &Honey.Mix.Tasks.CompileBPF.run/1]
    ]
  end
end
