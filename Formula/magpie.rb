class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7791/magpie-cli-darwin-arm64"
      sha256 "20d754a9cfe023830c2ca64e32d6a782a6c3579ced60cf7bc04b1ab7f4bd7093"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7791/magpie-cli-darwin-amd64"
      sha256 "08fcb84b39f3b2f3b719836782f6483bc8fe64800210041cebba0e132ae94f45"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7791/magpie-cli-linux-arm64"
      sha256 "b4ad0a8da2e70f73155f6906f6526077e118344ccd4b114a6a181ada3e16fdaf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7791/magpie-cli-linux-amd64"
      sha256 "a9d720510bebb9dcfc18bcf25fa6caf08539fdb97ef34377c050f022721ee78e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
