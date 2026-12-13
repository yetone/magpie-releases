class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6372/magpie-cli-darwin-arm64"
      sha256 "341e699f4112c8e68039be69d35a1c8e6b1fd672e7162e18acbf3871005d4d73"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6372/magpie-cli-darwin-amd64"
      sha256 "f783008608473c323b2b264ff00670b80498a226c5f6ef9dc9b81e044862785e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6372/magpie-cli-linux-arm64"
      sha256 "d7daafb2e204551069362ab086d8262e3abacf66e62adad412066d84b70deb39"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6372/magpie-cli-linux-amd64"
      sha256 "735c508031ba378ec5d74f696eff94ad80e447bd15fc27ee0fa86cf9f13863c8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
