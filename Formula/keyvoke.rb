# Supported platforms: darwin/arm64, linux/arm64, linux/amd64
class Keyvoke < Formula
  desc "Command-line client of Keyvoke, for a person or a CI job"
  homepage "https://github.com/unikeel/homebrew-tap"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.3.0/keyvoke-0.3.0-darwin-arm64.tar.gz"
      sha256 "a05844b2404511a7c9dbac76358ac9162a812d2847eee766b957fe6e33c6527f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.3.0/keyvoke-0.3.0-linux-arm64.tar.gz"
      sha256 "020ab1f657401fdedc90d98e7254f9f527804db70d5da842b5718de2787f80bc"
    end
    on_intel do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.3.0/keyvoke-0.3.0-linux-amd64.tar.gz"
      sha256 "413940ea841ff8e952611f4295b0bd5eaf60cab1cd758d7af6b6ec4de84b32db"
    end
  end

  def install
    bin.install "keyvoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyvoke --version")
  end
end
