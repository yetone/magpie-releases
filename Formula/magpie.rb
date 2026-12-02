class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5335/magpie-cli-darwin-arm64"
      sha256 "f03dc334c0138a286da643b0713b97f4310081181efdddf30d208beb0c68de32"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5335/magpie-cli-darwin-amd64"
      sha256 "dccdee5dfc9304b12408acc815cc8b3a6fc38734c2ee2ff45d5711638d15fec3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5335/magpie-cli-linux-arm64"
      sha256 "95a8957076b37d72c62448235e9f997ecc2df8bdc5a4891e171be51b480d198b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5335/magpie-cli-linux-amd64"
      sha256 "ebf7e2d145b71d5aeed2f6fc480112a086a54235163853762a70bc963ff04f7a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
