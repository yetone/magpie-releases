class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7366/magpie-cli-darwin-arm64"
      sha256 "6a26e8345f01ac441092c340e872d692300f25c9b25bd281a39e55d6796997f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7366/magpie-cli-darwin-amd64"
      sha256 "b74d44f662ea8af9ab038f598c4a18da683353ffe2f98db4ecfc3dca871ad272"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7366/magpie-cli-linux-arm64"
      sha256 "529c76f38fdcc96aac809ebb2b1264e8da979d1a6b22a5eef1bc3997e9239fab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7366/magpie-cli-linux-amd64"
      sha256 "f7e6c2413e3313fa5b48a29b15eb45bf54d0091bf81e1b26a0275901fde659dd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
