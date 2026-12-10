# Supported platforms: darwin/arm64, linux/arm64, linux/amd64
class Keyvoke < Formula
  desc "Command-line client of Keyvoke, for a person or a CI job"
  homepage "https://github.com/unikeel/homebrew-tap"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.8.0/keyvoke-0.8.0-darwin-arm64.tar.gz"
      sha256 "c6ef138efd4026e7134e55cf7ef1d7992f2947715b37ad9a93bad280c44fae9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.8.0/keyvoke-0.8.0-linux-arm64.tar.gz"
      sha256 "44417109aa6bcaa302d53574f073b4fcad6f7e32d3cf7a6528594ab29701f2df"
    end
    on_intel do
      url "https://github.com/unikeel/homebrew-tap/releases/download/keyvoke-cli/v0.8.0/keyvoke-0.8.0-linux-amd64.tar.gz"
      sha256 "77c87f90292381c158942350026c4a5da461692e4846a874b6c49c66e28e6cc2"
    end
  end

  def install
    bin.install "keyvoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyvoke --version")
  end
end
