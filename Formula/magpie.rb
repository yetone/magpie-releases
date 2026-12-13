class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6396/magpie-cli-darwin-arm64"
      sha256 "17378a66f2e5f39c2ab5d60b45f76d65e9b0d035e2abebf09560c8213aa194b6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6396/magpie-cli-darwin-amd64"
      sha256 "6de0969a042636e5dc77123e6b5d19976b306ca6c95be0efa7d4fe21e4ba8d14"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6396/magpie-cli-linux-arm64"
      sha256 "0c1c556475be9d5895e0fc1929a9c6bc65117d37b79c9c8eacaaff979ff233f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6396/magpie-cli-linux-amd64"
      sha256 "5c45a76ecd21be6df6ec58d80c1afd83e10aa69303a9a251b7413628b5c1ab9a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
