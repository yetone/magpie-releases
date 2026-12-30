class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8059/magpie-cli-darwin-arm64"
      sha256 "022168eeb3466bab8fda819aedf171ae369f37aa9bd5a054cc7c2d8e9c3a1dac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8059/magpie-cli-darwin-amd64"
      sha256 "a63215e3670c6d7134b2b36eefe82f810f505506d5681e9e35f2a2283bffe8bf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8059/magpie-cli-linux-arm64"
      sha256 "4dff122162f4d3124bb5d575f2b66fab0b7107d2cc823deadce66583d58ba5a9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8059/magpie-cli-linux-amd64"
      sha256 "3e739c7f40858b4aefd45bf7dcc5c7d63598ced98c32a0f7d750bebf5cb2edb2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
