class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6072/magpie-cli-darwin-arm64"
      sha256 "24968d80a43010430029cfe8460854d6d1f5198326e3c0e54df03ce206c19764"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6072/magpie-cli-darwin-amd64"
      sha256 "48572860b1b84d847dcf09f23e6b34fb6a80199579ab64c16346e6238b0be57b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6072/magpie-cli-linux-arm64"
      sha256 "105a8bd985d5278f6287aa39031357e397d55ac25820276ad7786e5feb94084d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6072/magpie-cli-linux-amd64"
      sha256 "2de49085f5df8cca2bb85e5637f05c8171634891c27d35f211c5cf5b85fbe4cf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
