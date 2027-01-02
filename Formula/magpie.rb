class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8283/magpie-cli-darwin-arm64"
      sha256 "b999df00444ec4bc925cca773e0967c002d0454699ea7f20e46ae806ab494ff5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8283/magpie-cli-darwin-amd64"
      sha256 "5535ce443881996387613f635a9e9c165fec90db222e69a8a100a4763bfbe956"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8283/magpie-cli-linux-arm64"
      sha256 "16fd02af123ebab98f3d52e78a819cb593d15bbcf4483bf5556927a44b1b406d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8283/magpie-cli-linux-amd64"
      sha256 "06706fe9ea784621dbd0eb54450676a7f04876331d98679656633f6d13cf658e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
