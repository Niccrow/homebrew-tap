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
  version "1.3.8"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.8/optimusctx_1.3.8_darwin_amd64.tar.gz"
      sha256 "607930f92bf03d7fa4f318ba39e29cfd6dd83775fc4f7a21e81fbefa210dc03c"
    end

    on_arm do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.8/optimusctx_1.3.8_darwin_arm64.tar.gz"
      sha256 "67fb927d0e45dcc286b5f85acf4e2b6a3dba6e23f4178ebe2355fd987861269f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.8/optimusctx_1.3.8_linux_amd64.tar.gz"
      sha256 "f59d472eb14720f3379fcce01ab2f8e9b81f788341cd2cfc6c213b3de1f6eb19"
    end

    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.8/optimusctx_1.3.8_linux_arm64.tar.gz"
        sha256 "2852ccf81407b350565270a12af663e4f9d28b760396b8c1a27f3322b6239358"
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
