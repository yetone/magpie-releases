class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5263/magpie-cli-darwin-arm64"
      sha256 "cb1dfd1b237c4f0dd166ba5b5fd17cd1dbae3919e3cd7198ce6f91b177e63b5d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5263/magpie-cli-darwin-amd64"
      sha256 "14c0588549b6f95baa45f1c453099059f2dc8c541c3e4dde28386d46326a8d40"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5263/magpie-cli-linux-arm64"
      sha256 "e60f4df1cb6774abffb75c73cd6028c67b1bf38cdd93b1b17067e3230c16491b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5263/magpie-cli-linux-amd64"
      sha256 "a0d101e35fa8ed23f99ed7c7cfdc8c061c250c70fc0f47ce5e6c17cd1b347864"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
