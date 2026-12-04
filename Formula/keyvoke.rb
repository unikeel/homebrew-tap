# Supported platforms: darwin/arm64, linux/arm64, linux/amd64
class Keyvoke < Formula
  desc "Command-line client of Keyvoke, for a person or a CI job"
  homepage "https://github.com/unikeel/homebrew-tap"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.4.0/keyvoke-0.4.0-darwin-arm64.tar.gz"
      sha256 "279f6a1af97ec82ac06eec2403c2477c7cbd5fc00489ffac12e53a0b282cad86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.4.0/keyvoke-0.4.0-linux-arm64.tar.gz"
      sha256 "a93cc7aed81dace9b279eed60d868cff8efca114fd80ddfb1a04db4f011a0f3c"
    end
    on_intel do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.4.0/keyvoke-0.4.0-linux-amd64.tar.gz"
      sha256 "789673293fa90b39ac9257240bd63cf28d10a4e2965d62f645a09299718407fe"
    end
  end

  def install
    bin.install "keyvoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyvoke --version")
  end
end
