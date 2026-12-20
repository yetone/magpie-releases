class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6848/magpie-cli-darwin-arm64"
      sha256 "1f86d01c4e5e3e08188577ccae9be3305307f771acf61ee96b5ec4011e842052"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6848/magpie-cli-darwin-amd64"
      sha256 "36034931e14fcd6ce7aa479818606f6e46357672a200e1d7f1931acfc0c6c4ad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6848/magpie-cli-linux-arm64"
      sha256 "8583c00a9a6ca782c0eb36e105643178bba25a7b9831aebe1e0d3ee1eaaa1174"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6848/magpie-cli-linux-amd64"
      sha256 "24b79e4efce5e53caf950be014fae46d7f45a1b26af851e92d07dcfd09a3b980"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
