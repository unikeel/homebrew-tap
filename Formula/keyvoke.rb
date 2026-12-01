# Supported platforms: darwin/arm64, linux/arm64, linux/amd64
class Keyvoke < Formula
  desc "Command-line client of Keyvoke, for a person or a CI job"
  homepage "https://github.com/unikeel/homebrew-tap"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.3.1/keyvoke-0.3.1-darwin-arm64.tar.gz"
      sha256 "a13f4b22057f0f54a4c6b2454d0ec51f596c2ccfb4abb59645c55106ef509591"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.3.1/keyvoke-0.3.1-linux-arm64.tar.gz"
      sha256 "bb26a23c424ad5c43f9b24e7760e66ef8cbe538a2632cbe2d1318aed3cc3eb8e"
    end
    on_intel do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.3.1/keyvoke-0.3.1-linux-amd64.tar.gz"
      sha256 "8a77b461eea4537781d16bd54f4260e80d72ea429694593c228b4d35612c520d"
    end
  end

  def install
    bin.install "keyvoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyvoke --version")
  end
end
