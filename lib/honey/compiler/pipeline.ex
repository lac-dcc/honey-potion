defmodule Honey.Compiler.Pipeline do
  @moduledoc """
  Contains functions used to compile the generated code.
  
  Supports both Makefile-based and pure Elixir compilation via EbpfCompiler.
  Use HONEY_USE_MAKEFILE=true to fall back to Make-based compilation.
  """
  require Logger
  alias Honey.Utils.Directories
  alias Honey.Utils.Core
  alias Honey.Compiler.EbpfCompiler

  @doc """
  Compiles the files located in userdir/src.
  
  By default, uses pure Elixir compilation (EbpfCompiler).
  Set HONEY_USE_MAKEFILE=true environment variable to use the Makefile-based approach.
  """
  def compile_bpf(env) do
    if System.get_env("HONEY_USE_MAKEFILE") == "true" do
      compile_with_makefile(env)
    else
      compile_with_elixir(env)
    end
  end

  @doc """
  Compiles using pure Elixir (EbpfCompiler).
  """
  def compile_with_elixir(env) do
    EbpfCompiler.compile(env)
  end

  @doc """
  Compiles using the traditional Makefile approach (fallback).
  """
  def compile_with_makefile(env) do
    mod_name = Core.module_name(env)
    userdir = Directories.userdir(env)
    libsdir = Directories.libsdir()
    privdir = :code.priv_dir(:honey)

    Logger.info("Compiling with Makefile: #{mod_name}")

    System.cmd(
      "make",
      ["TARGET := #{mod_name}", "LIBBPF_DIR := #{libsdir}", "PRIV_DIR := #{privdir}"],
      cd: userdir
    )
  end
end
