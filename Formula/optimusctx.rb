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
  version "1.3.7"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.7/optimusctx_1.3.7_darwin_amd64.tar.gz"
      sha256 "69e0e7454f2092fbed5d915cf97e0b63fe19f610d8e2e058ec2a9f94881c7f2b"
    end

    on_arm do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.7/optimusctx_1.3.7_darwin_arm64.tar.gz"
      sha256 "836e952d3fadba5829021078a29fc75601e8e47a26329217eda421c2d03b10f2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.7/optimusctx_1.3.7_linux_amd64.tar.gz"
      sha256 "6d573948afc30bf76dec05d5757802f3e05981d76ce00f6412397736b4f817c3"
    end

    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.7/optimusctx_1.3.7_linux_arm64.tar.gz"
        sha256 "fc6b5f6924bf43342e0409f1383a2c921aa1173535c9b077e9978aa66b8a594d"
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
