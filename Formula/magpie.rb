class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5139/magpie-cli-darwin-arm64"
      sha256 "08bef2f89fab8c0bb5847450e5e325b7d9ce16148b6fb331c57de6b688d658f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5139/magpie-cli-darwin-amd64"
      sha256 "0d6b6e11c9cba9bb575db21d57780a20f44961bc0cc62876811a4b613cb020a3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5139/magpie-cli-linux-arm64"
      sha256 "e2a6220df84be2542e89b1db9b6457423138b5affd5e1b966e2be248eaa45c6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5139/magpie-cli-linux-amd64"
      sha256 "fc91abe6d4d75da01dfa5f2b9e7546fd8f301e5e3a802407a60225078b56e04e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
