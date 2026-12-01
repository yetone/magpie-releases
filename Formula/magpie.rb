class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5302/magpie-cli-darwin-arm64"
      sha256 "6f45a41cc77e0f7c78ba94fc696de705a091d35b6d62914ba004113dad449db7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5302/magpie-cli-darwin-amd64"
      sha256 "7400c74d33cf26de7f4d844f4fbfa87b7f8fceb3be71a16e244f4702d31daf7d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5302/magpie-cli-linux-arm64"
      sha256 "957db0e6a0bd9883602215ed87e79bcc7537122004601e1dab7b8da1f49c861f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5302/magpie-cli-linux-amd64"
      sha256 "2c52e130fa896592cf7ed127b8147adffc7ac91e0333095cc5cca85eca43a681"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
