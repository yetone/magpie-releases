class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7531/magpie-cli-darwin-arm64"
      sha256 "a6d46d8ba6db784f27a5acec14dea7f079f1065c6288ff6d6cc1ca9d5edf5ac3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7531/magpie-cli-darwin-amd64"
      sha256 "c112ab90f53d3ac4f83ed48389ba9ca78e77d2e45bd340a04558475b904c5eac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7531/magpie-cli-linux-arm64"
      sha256 "680c8179f3716732ab01401af5f6c3cdd6203110080f2c71c873a629e9720809"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7531/magpie-cli-linux-amd64"
      sha256 "42d4076c04783cca37bfde0a77ccdc37156847b5edb0f4b06035fe8ec2c18cd1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
