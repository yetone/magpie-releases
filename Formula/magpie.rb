class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5242/magpie-cli-darwin-arm64"
      sha256 "0fb5c2a23ba4bd08c216be62d54874b7deb28264ad261f39e38ebdc4cfa5a43f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5242/magpie-cli-darwin-amd64"
      sha256 "7e37d77f67265f919f7d2da20c156fef762017b348bfd73e5204a613c4b14bb8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5242/magpie-cli-linux-arm64"
      sha256 "903121e36ec0caa8f1784a8e2a0ccb71a8f27c0178d9b32a611c069b7317bad1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5242/magpie-cli-linux-amd64"
      sha256 "90f61b8d604647a3de78da3ea3a1ec120e1e2effcbf08d3c54343aabde491bc3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
