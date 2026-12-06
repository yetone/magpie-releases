class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5795/magpie-cli-darwin-arm64"
      sha256 "e95908d0a52e36a5b197c9ea56ebcf36aa369887860a380858e449aae4c19bb2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5795/magpie-cli-darwin-amd64"
      sha256 "aafa0e5d4df44b379776c6727fbb888b584655ba8f93efd8adc96ec0ede44997"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5795/magpie-cli-linux-arm64"
      sha256 "c5e1321e36845d729fd53e06639e9ca44c8436e4005b7a04a61234344a3ee9d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5795/magpie-cli-linux-amd64"
      sha256 "4e86994c9771851daa2dbaa5eb30f4b056214c6a5f206a34a217e6ad340ae65d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
