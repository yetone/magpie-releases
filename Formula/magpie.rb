class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6963/magpie-cli-darwin-arm64"
      sha256 "9f5975242e75e71c24c1e8e4dce1d04b3801fcede49bc6fc797f40578b55e671"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6963/magpie-cli-darwin-amd64"
      sha256 "9f574ddcf3d59c3d013d059409e389b8fdec6bc77aa36a536c4ed0d095f933da"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6963/magpie-cli-linux-arm64"
      sha256 "7a50fe703601d76fe6d35895457955794c8549c2c873214545fa7bc5e7158cc5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6963/magpie-cli-linux-amd64"
      sha256 "6cf8387c4df59f67b5b2f96582390b952a4646d701c3dfd464f64bf1e0a153ac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
