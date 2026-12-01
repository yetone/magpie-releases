class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5237/magpie-cli-darwin-arm64"
      sha256 "97490efeecd846e52c3a582b6c9eadebc234fb8e59d80e67de89a0738dcea634"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5237/magpie-cli-darwin-amd64"
      sha256 "f9e355dce2d588f4016aa8080b2744c2e744b6c03c76efb0144351633e67f77e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5237/magpie-cli-linux-arm64"
      sha256 "bead70ced883d999ae0b8ac1e8e558ba983042a300d761e0d09e0f8ee7890ede"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5237/magpie-cli-linux-amd64"
      sha256 "06a80369a6dc5b8af6c663261553b45324141f8abeba0c3643305581b9a561d4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
