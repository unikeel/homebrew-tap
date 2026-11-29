# Supported platforms: darwin/arm64, linux/arm64, linux/amd64
class Keyvoke < Formula
  desc "Command-line client of Keyvoke, for a person or a CI job"
  homepage "https://github.com/unikeel/homebrew-tap"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.1.0/keyvoke-0.1.0-darwin-arm64.tar.gz"
      sha256 "2bf432eaf0bbe3e1e593a46908b5f656b0f6f49ea00291e21eaf2de28861c246"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.1.0/keyvoke-0.1.0-linux-arm64.tar.gz"
      sha256 "bab8d651f6d939d59cba0a1896b3d816dacef1ee291692daf11d46077c987bea"
    end
    on_intel do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.1.0/keyvoke-0.1.0-linux-amd64.tar.gz"
      sha256 "9f48e404f242fd893b1ece4610ddd1e35bfa9c622e042bd1cc884ec525547ab4"
    end
  end

  def install
    bin.install "keyvoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyvoke --version")
  end
end
