class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6513/magpie-cli-darwin-arm64"
      sha256 "ffb977568692af609122ce1eb18d79de56b083edc0e095c925eb5e4c764020e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6513/magpie-cli-darwin-amd64"
      sha256 "60587a832de5f18be8776505c76fd0fd7c56cf7b1a23663235f0d84faf14433d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6513/magpie-cli-linux-arm64"
      sha256 "c4e778436d2ba732aaeef73e59c67d2c196e98c379ce3c7ce5932ffcf99799a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6513/magpie-cli-linux-amd64"
      sha256 "820a219be88a649963871668ed80df29b7ae89d3e56652be531fd51813a04daf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
