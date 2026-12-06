# Supported platforms: darwin/arm64, linux/arm64, linux/amd64
class Keyvoke < Formula
  desc "Command-line client of Keyvoke, for a person or a CI job"
  homepage "https://github.com/unikeel/homebrew-tap"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.6.0/keyvoke-0.6.0-darwin-arm64.tar.gz"
      sha256 "12ab47b3bb7a4fffb1a7f46aded23016cfca7abbea7bd2774848bb4c85c265ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.6.0/keyvoke-0.6.0-linux-arm64.tar.gz"
      sha256 "2dfabbd8d6d8d8a967c730624d4aac2db0a6d26df787f83f79a7f449d69ad6cb"
    end
    on_intel do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.6.0/keyvoke-0.6.0-linux-amd64.tar.gz"
      sha256 "856b5e12376e649e66a561a1fe598092c7262bb742164242b694a9f2f1abbf3d"
    end
  end

  def install
    bin.install "keyvoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyvoke --version")
  end
end
