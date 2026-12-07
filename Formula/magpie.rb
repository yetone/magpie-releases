class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5890/magpie-cli-darwin-arm64"
      sha256 "36696ba94daa958eecbc53dd43a45a75a2aec7257aecf3a7c6955a21eddb44c0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5890/magpie-cli-darwin-amd64"
      sha256 "46b703af28e18549ef32cc3b8869ff64997ff9b53b479816dd57929cc1829228"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5890/magpie-cli-linux-arm64"
      sha256 "c02a75bcd2f3835e187d8916645168ab8c259ad7a029dbe530d9634ec86244ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5890/magpie-cli-linux-amd64"
      sha256 "439549aaf380aee2779d78108f66c07a128eb69879dda79822926764837f091d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
