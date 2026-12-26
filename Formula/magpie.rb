class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7716/magpie-cli-darwin-arm64"
      sha256 "93a2771c8f3e934f157a6a52c1acfbfc37881f4688e3917d4579a18a0ea2edf9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7716/magpie-cli-darwin-amd64"
      sha256 "800f9a0486f320369284c618ac82fdba481d099ea846e001a521f5a6f9519e9e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7716/magpie-cli-linux-arm64"
      sha256 "c4368695ceea9999cf07e4b75c77556799bcaa709a771b54aaa58aa20acaa9ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7716/magpie-cli-linux-amd64"
      sha256 "6a7882b3b4011102d498c197988cab4ee3a2f57776bd20e18e2e11ff19be1d6a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
