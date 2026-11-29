class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5132/magpie-cli-darwin-arm64"
      sha256 "630f2e3b3e5030139c5c9f0083b2cda2dc38782c262346b9fe3b944f18ec6cbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5132/magpie-cli-darwin-amd64"
      sha256 "dcb25833730162447ee8c9e7120369ea419ee41928b523381275cd47a75a15d9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5132/magpie-cli-linux-arm64"
      sha256 "d5aa0fd12323c50fb8f28860c73100b01753f13e06ca358341c5a35b126946d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5132/magpie-cli-linux-amd64"
      sha256 "c8db8823f12e5867daff3db5f95e3aff7e141f4412d5ff0a972af52978e1d24e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
