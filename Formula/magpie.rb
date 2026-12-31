class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8096/magpie-cli-darwin-arm64"
      sha256 "970a8a55758fefe8063953c601455bc3468cd3cb021061ba12af3382fca52401"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8096/magpie-cli-darwin-amd64"
      sha256 "341bf49ac734cad39ec8c69a2003725e4add0a3a60a9dc5d8a9e7ee41d5607d7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8096/magpie-cli-linux-arm64"
      sha256 "8d949b7739b8c3b012487fc875cdc7dfebd279402c3a9943784f040bbcea8f27"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8096/magpie-cli-linux-amd64"
      sha256 "226b201a036f667f7f9477693b818d707695d74e3223a7d8deefbaa1d57ad07f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
