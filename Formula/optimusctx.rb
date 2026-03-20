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
  version "1.3.6"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.6/optimusctx_1.3.6_darwin_amd64.tar.gz"
      sha256 "79d6e9de8ca2751ac4ea50dbdb29f80b8dd478a8b58c1a9e221b88903eac81d5"
    end

    on_arm do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.6/optimusctx_1.3.6_darwin_arm64.tar.gz"
      sha256 "a9a08d45a64e658cc4f6924a5409d97a6dae1a019f37c2003803a84cde3bf51c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.6/optimusctx_1.3.6_linux_amd64.tar.gz"
      sha256 "ac3fe700a60d6cb9196e75ce753e5920b31c56eb722c24590aba61cf42e8cede"
    end

    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/NicoMoralesDev/optimusctx/releases/download/v1.3.6/optimusctx_1.3.6_linux_arm64.tar.gz"
        sha256 "dc691341fa32ad98f965294955206e7aa8a88b4f85c599f4c06ae4f9e802f500"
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
