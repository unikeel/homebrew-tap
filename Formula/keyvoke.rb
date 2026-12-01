# Supported platforms: darwin/arm64, linux/arm64, linux/amd64
class Keyvoke < Formula
  desc "Command-line client of Keyvoke, for a person or a CI job"
  homepage "https://github.com/unikeel/homebrew-tap"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.2.0/keyvoke-0.2.0-darwin-arm64.tar.gz"
      sha256 "50e1e26a310ff3ab2c075cef926195cdaae351ba140dfeffb6f2bc59a1426227"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.2.0/keyvoke-0.2.0-linux-arm64.tar.gz"
      sha256 "fde1c8fb8e1d65849cedfd5a2f59b1482e13947ef872cba7496105e09280fbe2"
    end
    on_intel do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.2.0/keyvoke-0.2.0-linux-amd64.tar.gz"
      sha256 "4339094daec54bab3a1408d104b82019c1576ef0ead312cf02953113184397dc"
    end
  end

  def install
    bin.install "keyvoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyvoke --version")
  end
end
