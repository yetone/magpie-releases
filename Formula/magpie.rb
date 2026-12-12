class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6278/magpie-cli-darwin-arm64"
      sha256 "a45513ef985715ca6044d5ddb669efa98275c52dc8d70d4f1ed1fcf409b6df27"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6278/magpie-cli-darwin-amd64"
      sha256 "6b665ddf774fd9990c86baa0a3ff0c12262ea3b07efa85772de35de6f11476c3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6278/magpie-cli-linux-arm64"
      sha256 "a15f1fab378d7cd7ecd6af7ae217364099a36be323e575f78ec41db742406772"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6278/magpie-cli-linux-amd64"
      sha256 "1953d0918a860804f7654a6b1b6bf7b051c4d8b4de8260f580382ea32087293f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
