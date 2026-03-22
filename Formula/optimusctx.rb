# typed: false
# frozen_string_literal: true

# Published via niccrow/homebrew-tap
# Branch: main
# Formula path: Formula/optimusctx.rb
# Channel scope: Homebrew is the v1.1 package-manager path for macOS and Linux only
# Install: brew install niccrow/tap/optimusctx
class Optimusctx < Formula
  desc "Local-first runtime that builds and maintains persistent repository context for coding agents."
  homepage "https://github.com/NicoMoralesDev/optimusctx"
  version "1.3.9"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.9/optimusctx_1.3.9_darwin_amd64.tar.gz"
      sha256 "5e436fce128cd067d8e2a3a4eb3bd2f190a1cc075a3fef551dac98765b9c28f2"
    end

    on_arm do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.9/optimusctx_1.3.9_darwin_arm64.tar.gz"
      sha256 "848c7ff0f12a230aca8f3bffdb3cefc0781dbd14e7b007e80117fb9d6efb5d04"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.9/optimusctx_1.3.9_linux_amd64.tar.gz"
      sha256 "296c98c407c0d40d34222e9966242c70c3c99ad2694229175962303467c019ef"
    end

    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.9/optimusctx_1.3.9_linux_arm64.tar.gz"
        sha256 "6728af42118ca73ece5bf21fc974d2378665b1cbbc761019e77e3608a0b1bb73"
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
