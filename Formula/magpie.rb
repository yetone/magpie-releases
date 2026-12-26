class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7752/magpie-cli-darwin-arm64"
      sha256 "55b3e8ea1809070ffb2d407e7d1ea47685ed772f21592cf0fe7c08cbc1a4d40f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7752/magpie-cli-darwin-amd64"
      sha256 "a6d6396fbdec26741deb4aee3043fa23d6ae7d88e3bc3110eed824b7059be98b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7752/magpie-cli-linux-arm64"
      sha256 "10142d48dcb421227c9078321334cc86142cb23a49d3e44e4a1818a71f8deaa8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7752/magpie-cli-linux-amd64"
      sha256 "723498d7b7d42a40d1e0c7416093cedc7bee759af4b77357715b631f1a28c41f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
