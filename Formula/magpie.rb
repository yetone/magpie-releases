class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7995/magpie-cli-darwin-arm64"
      sha256 "89566725803417f1f965f6028665b6f9e515553e72dafc949e03d05df9deed43"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7995/magpie-cli-darwin-amd64"
      sha256 "d3bf220beb685ee6a38dcefae308ff02dbab1c0f47dc44419d3536d79a0395ae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7995/magpie-cli-linux-arm64"
      sha256 "ff4f36c77f1aac92de753c470b4d9d9bce495ca34ebc572cdcd320ffb61f0f82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7995/magpie-cli-linux-amd64"
      sha256 "a14c384e364c0694b83efb0958153d876f339e5f443fa685d7ae4c149918c1e1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
