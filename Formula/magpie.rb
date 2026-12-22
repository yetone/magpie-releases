class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7069/magpie-cli-darwin-arm64"
      sha256 "82470ca616aa770e017b2e11a3d2e1b4f616526204fd87afa13748356b807da8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7069/magpie-cli-darwin-amd64"
      sha256 "bc5da5693366f25b1d24877e0965d2f3d949dead9b5f34596b314b474d826c14"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7069/magpie-cli-linux-arm64"
      sha256 "ad06e3b1c3dc46dfdd68dd4ef6a8f06d44858ccaafe6698915c5fdfccb7094b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7069/magpie-cli-linux-amd64"
      sha256 "6cddbf810b07b95caaaa17eb512b1142f31ad410848eeff3f04f7bd766bac3f1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
