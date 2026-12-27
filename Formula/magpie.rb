class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7879/magpie-cli-darwin-arm64"
      sha256 "3cfecf63908b98c51711b08d1b5dfbafadedbabeebb01a064bad67b596ab2847"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7879/magpie-cli-darwin-amd64"
      sha256 "5a364475ddd80a484580abfec24f0b1143e88250e6bed803a977d553abe162ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7879/magpie-cli-linux-arm64"
      sha256 "3e3dd6023c44ac400d6741ef10cc098ae32973f3ea6765cac660e7df5f40bde7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7879/magpie-cli-linux-amd64"
      sha256 "876b13c9022a499a2ceecfcd0b2a2bdbdc001e629ca860156621da0b61c5091c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
