class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7764/magpie-cli-darwin-arm64"
      sha256 "0c90d1a5fd71182d9bbb701dec24476409b841ee684b087f8c74008b8a50cc86"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7764/magpie-cli-darwin-amd64"
      sha256 "81229a4b4e84176815acb127f0e3778e52b2424347ffcafbbbf63069be5a0e05"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7764/magpie-cli-linux-arm64"
      sha256 "ce10283017b44d3adea047eb95f3688c7479c5950d364bf0ad6c87e6a9c1bbf2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7764/magpie-cli-linux-amd64"
      sha256 "e34c77923088f47568c349d3f15a96b021d02a9e62aa75d9bb7ee0a2a2a76c81"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
