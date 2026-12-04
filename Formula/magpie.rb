class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5600/magpie-cli-darwin-arm64"
      sha256 "4af7a93f9451bb324c63e0487f6e85e3c83d89c80f65363c529fc6d9cfd0b427"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5600/magpie-cli-darwin-amd64"
      sha256 "6b3e32ec2e2c8ca5724538c03c90ea85682558bc1e14369b00cd57924a2fa75e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5600/magpie-cli-linux-arm64"
      sha256 "08f24657d129fe58cba9dac9c3edd0acc5e4fcbdf1372d96bf0dd1bbb6eb3bc6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5600/magpie-cli-linux-amd64"
      sha256 "3fb879c2961d6a73178ad279456aec46ec645af1f6146b4081d9856189d024bc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
