class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6097/magpie-cli-darwin-arm64"
      sha256 "607f4e51b84baf2652709de9a88a24abda84d6182bfffa97051e74c3d2495df6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6097/magpie-cli-darwin-amd64"
      sha256 "fab01d65d70046f826b588faf912c7e108f68d2f1097c8b83396fc4d7a508c1b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6097/magpie-cli-linux-arm64"
      sha256 "bbad2c813cad23e20b4c7e4ace49b15d4dd665721ca9a03487c2fef3176dba1c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6097/magpie-cli-linux-amd64"
      sha256 "e17ed6014d8c2ffafabbe3961235637ac97ee46100e3086a709eea28b7a113f3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
