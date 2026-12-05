# Supported platforms: darwin/arm64, linux/arm64, linux/amd64
class Keyvoke < Formula
  desc "Command-line client of Keyvoke, for a person or a CI job"
  homepage "https://github.com/unikeel/homebrew-tap"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.5.0/keyvoke-0.5.0-darwin-arm64.tar.gz"
      sha256 "49cd2ff7e7df2393ebd57d3c049d6ff24a22df2749e4f6ab49485e09a489d055"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.5.0/keyvoke-0.5.0-linux-arm64.tar.gz"
      sha256 "4fc36bcb807072fc733c8f7644ec5805e6ecc9f4ac59aae4fd27b48427c62e3f"
    end
    on_intel do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.5.0/keyvoke-0.5.0-linux-amd64.tar.gz"
      sha256 "16e349ca5808f506d126f09a827dde39f663973af7e4061f4aaa67b8869ec393"
    end
  end

  def install
    bin.install "keyvoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyvoke --version")
  end
end
