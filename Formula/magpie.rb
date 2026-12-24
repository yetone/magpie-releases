class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7526/magpie-cli-darwin-arm64"
      sha256 "2581559d26d58f488a58e1eabee277c626255e95408fe409e9acceaaf509294c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7526/magpie-cli-darwin-amd64"
      sha256 "215353bdd87e108e9e0127baf032e10e2bc663294aa2a5e8e17f9cca903e7b0d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7526/magpie-cli-linux-arm64"
      sha256 "e131475f32fa4627845d6dd3bde79a255e78c8ac35163dcb903b558a14c74c43"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7526/magpie-cli-linux-amd64"
      sha256 "b981a47040cd20a240c2198fc20930e77b27196c625fe069fb4b08238e3da944"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
