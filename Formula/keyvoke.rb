# Supported platforms: darwin/arm64, linux/arm64, linux/amd64
class Keyvoke < Formula
  desc "Command-line client of Keyvoke, for a person or a CI job"
  homepage "https://github.com/unikeel/homebrew-tap"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.3.2/keyvoke-0.3.2-darwin-arm64.tar.gz"
      sha256 "592c3b7e60235d9d7836353483279c4c445815f4e31ecf0f4abb34f80ad61426"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.3.2/keyvoke-0.3.2-linux-arm64.tar.gz"
      sha256 "1ea373bb228cdb0c20f6a8b5bb4264b310b786d93a05ffb3be06c9b1544f5996"
    end
    on_intel do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.3.2/keyvoke-0.3.2-linux-amd64.tar.gz"
      sha256 "66a97faf040ed25d4f10dd6db1da7eccf9a1b04e4c45c8e4f8ff1599bad6a8aa"
    end
  end

  def install
    bin.install "keyvoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyvoke --version")
  end
end
