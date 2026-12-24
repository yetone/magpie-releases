class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7353/magpie-cli-darwin-arm64"
      sha256 "8c05b3365ed5fca648129b6c6c37ef5a82665b43d5861c73cd4bcfa0bab96fc0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7353/magpie-cli-darwin-amd64"
      sha256 "cc03bdde4861244c831d3acf9fd5498d23c6ca8b4bb9644b784f1e197a49a9b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7353/magpie-cli-linux-arm64"
      sha256 "b0504e1a9b6afce8cc93fbea6d802603c745f074b1ad6cf04c9c26537ee14fb1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7353/magpie-cli-linux-amd64"
      sha256 "bac34f5e36b64b8d01d6010fad054f026ddb6685bac8f3855a028bcc10c8776e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
