# typed: false
# frozen_string_literal: true

# Published via niccrow/homebrew-tap
# Branch: main
# Formula path: Formula/optimusctx.rb
# Project status: deprecated upstream; this formula preserves archived release access
# Channel scope: Homebrew is the v1.1 package-manager path for macOS and Linux only
# Install: brew install niccrow/tap/optimusctx
class Optimusctx < Formula
  desc "Deprecated local-first runtime for persistent repository context for coding agents."
  homepage "https://github.com/NicoMoralesDev/optimusctx"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.4.0/optimusctx_1.4.0_darwin_amd64.tar.gz"
      sha256 "ed3fba362ac939d07fe91b0194adae07d9b080e14b345da2ace546227dde7e96"
    end

    on_arm do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.4.0/optimusctx_1.4.0_darwin_arm64.tar.gz"
      sha256 "3a26b1169d53adc22776a17fd6886d1107ce1b66f490f0a0f667a582b2eb2340"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.4.0/optimusctx_1.4.0_linux_amd64.tar.gz"
      sha256 "e3232c2cb5aa24d55bbd6e5d4f714b8b18a6db5bd3024645c49d1d3fa5acdbdc"
    end

    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.4.0/optimusctx_1.4.0_linux_arm64.tar.gz"
        sha256 "d1184dec32ee6af8f90646e6e6b37e9e32581d418edbf18a1b5bbc3cc2f1dbe0"
      end
    end
  end

  def install
    bin.install "optimusctx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/optimusctx version")
  end
end
