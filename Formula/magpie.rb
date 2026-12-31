class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8138/magpie-cli-darwin-arm64"
      sha256 "1219d0bd5fb0734d757698bc7fd57d57a6018724c6629207d8cb0f03bc7fd891"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8138/magpie-cli-darwin-amd64"
      sha256 "90243d6f54b4ac6a32f8a5af6e7b892ca4ecbd9d7350b049ec42dab6eefe5521"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8138/magpie-cli-linux-arm64"
      sha256 "f32a89b9ed8f997851356d65cf976bc6ffe7857f88eff1364434b908f0a5c6d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8138/magpie-cli-linux-amd64"
      sha256 "1ef729de30db054a49c46184fea401bef2fb0814dbfbcd61f604e6664c42fc77"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
