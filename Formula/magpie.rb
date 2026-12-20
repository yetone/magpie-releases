class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6944/magpie-cli-darwin-arm64"
      sha256 "314b993c4f4c3a6547fd9376d5ee596285a518ef81f8a88aa25a4483640b8cb2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6944/magpie-cli-darwin-amd64"
      sha256 "3114a62369f04598720953f8654c994c0a80d887d5d26e558c13a1934f5daf90"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6944/magpie-cli-linux-arm64"
      sha256 "64d57c40070a2111fd5f57d2b5c78d44140e8687cda4a98fbc9a0714851f8c65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6944/magpie-cli-linux-amd64"
      sha256 "ee75694d36e7e155ce21a64698d22239795caba4dc7ffad80a57b87f04604347"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
