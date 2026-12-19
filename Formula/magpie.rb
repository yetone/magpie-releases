class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6829/magpie-cli-darwin-arm64"
      sha256 "665785cb106c3df7c7d034361e1d877997ef2dabd975943de241338d2a537143"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6829/magpie-cli-darwin-amd64"
      sha256 "ee274d2ce726fd9788b0dd3cebfdf0b83471039602936813375afe01e341bb9f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6829/magpie-cli-linux-arm64"
      sha256 "245691f1acb47e432e53f83159c099449c383bd94155f5b056fdbbe081e90670"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6829/magpie-cli-linux-amd64"
      sha256 "8a51500b0efbd0c524daba6437f01b4a40b49c3a7752807c7fc428a4cc96feec"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
