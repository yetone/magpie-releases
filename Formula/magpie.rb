class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5314/magpie-cli-darwin-arm64"
      sha256 "a70eae6308a9ebe2f7cc16d0120620263053b0a9d5d8924d453aba5953e58318"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5314/magpie-cli-darwin-amd64"
      sha256 "c181db26dba205dae220873f8c994b5c74d863ca4169141d5aaac5a1b8b2b974"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5314/magpie-cli-linux-arm64"
      sha256 "547bcd22c78a690b3029af621cf77968c28ec9fcf9211a639d0c8bfa351a74da"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5314/magpie-cli-linux-amd64"
      sha256 "563ff2f97787e02fc44977579d5a84075e7463f28cdefddcd8dade8465f7ef2d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
