class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7112/magpie-cli-darwin-arm64"
      sha256 "6aa3eff4d54a461eaa16352b07f5fda805a436b6db43a5d5b7c47220f1f96b03"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7112/magpie-cli-darwin-amd64"
      sha256 "6330dd6ea5e69efb8e28ca48225a071dd6bb62a8f5394b7bec45e7a5dbae938d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7112/magpie-cli-linux-arm64"
      sha256 "f61e9defef7d87999b718d0aa5edab0acf38250f1b1e8afa62d3f06a5976b7f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7112/magpie-cli-linux-amd64"
      sha256 "6b71723fa684a5e480d2ac192288131ed77a43d90e1d07a9d4d9d2d490e87706"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
