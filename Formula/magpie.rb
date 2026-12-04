class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5601/magpie-cli-darwin-arm64"
      sha256 "204c79c999eed03064ffa0429db1c7f665e6f221baddd268243b67e03bc88900"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5601/magpie-cli-darwin-amd64"
      sha256 "3a40c176213fb84f9415c70985f4a7c3e1a1f6a62bbcccd0deb313b8573f6bbb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5601/magpie-cli-linux-arm64"
      sha256 "4547d1c2398b8926a9581d365e4f4087f083ff91d989c0399c7facfdebf41660"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5601/magpie-cli-linux-amd64"
      sha256 "8936ec1e8e8cc2b318d2ac6fd9367457b5f2b0b6f3f7e4d3fa39845ea5b2ebd4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
