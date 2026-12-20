class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6938/magpie-cli-darwin-arm64"
      sha256 "b8690a3afdb1b6c7af6a171b87639029daceb78e511263fafc403c796cada381"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6938/magpie-cli-darwin-amd64"
      sha256 "95ce4ba9212789d50b50bff44c939cf86c9b671b6aceea04dcea9a5f5fa6c721"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6938/magpie-cli-linux-arm64"
      sha256 "894fc6ae401b8f0f612df490dc26391383a13c2e56fd28c3d3c327ba42c786e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6938/magpie-cli-linux-amd64"
      sha256 "29003600a022f88bbe035fb88e649c6e9160ef76c442e62a38882ab4136ee930"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
