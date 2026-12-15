# Supported platforms: darwin/arm64, linux/arm64, linux/amd64
class Keyvoke < Formula
  desc "Command-line client of Keyvoke, for a person or a CI job"
  homepage "https://github.com/unikeel/homebrew-tap"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.9.0/keyvoke-0.9.0-darwin-arm64.tar.gz"
      sha256 "bea093a48c87ce0a9a7be2dda97371bcece8d9a7e368df0b11e3104434941ca8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.9.0/keyvoke-0.9.0-linux-arm64.tar.gz"
      sha256 "fad01ee6a8aa32619aa7bd103544d1321a265193fc254774e3a164e12bb85337"
    end
    on_intel do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.9.0/keyvoke-0.9.0-linux-amd64.tar.gz"
      sha256 "88e5fda69261c11b1a81b6b919671fea11625d7a045b59eae9391737e34dc169"
    end
  end

  def install
    bin.install "keyvoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyvoke --version")
  end
end
