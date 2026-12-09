# Supported platforms: darwin/arm64, linux/arm64, linux/amd64
class Keyvoke < Formula
  desc "Command-line client of Keyvoke, for a person or a CI job"
  homepage "https://github.com/unikeel/homebrew-tap"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.7.0/keyvoke-0.7.0-darwin-arm64.tar.gz"
      sha256 "101681974ceedfa465bf74a376838ff41688b58c01a0dd9cd65c0610b1419f4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.7.0/keyvoke-0.7.0-linux-arm64.tar.gz"
      sha256 "8a72a1db0116a0a7eed4af5561ca8194e1fcf11acb43d1d18983e3e369dfe76e"
    end
    on_intel do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.7.0/keyvoke-0.7.0-linux-amd64.tar.gz"
      sha256 "2c836686fba34c06813094b762eb119f9e980a0e9b6d34544ebc250446c65a38"
    end
  end

  def install
    bin.install "keyvoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyvoke --version")
  end
end
