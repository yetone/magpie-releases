class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6442/magpie-cli-darwin-arm64"
      sha256 "8b88c29a33f5abe08c51cb460635e913a32fc8abacaed44edc878647d216868a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6442/magpie-cli-darwin-amd64"
      sha256 "f30c0053e78d58818e0024e62a2fcafc0e175bb022d81fe43e2cbc4bc840302b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6442/magpie-cli-linux-arm64"
      sha256 "13bb4c9c010c56f63277f228a4169b48ad3ce4f56fa07541c850dfdb7a47dee1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6442/magpie-cli-linux-amd64"
      sha256 "e0107362ab5be0b86ce74d913f80c2675a60a82806c558e661334090d691e5a7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
