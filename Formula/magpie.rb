class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6373/magpie-cli-darwin-arm64"
      sha256 "0487621828521ec23d2cb541ac7813845f394db99a4f88750f5ead187ff5ce57"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6373/magpie-cli-darwin-amd64"
      sha256 "317e98fd5060c1e5bea31d3247ca7ffdde889cd43972909e9a3b5dd3ce0dcc45"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6373/magpie-cli-linux-arm64"
      sha256 "4ed262246dfe9a412ac754842e03d65c15324a673f080b5c6eabb59c80a94dbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6373/magpie-cli-linux-amd64"
      sha256 "de68eef8e525ce6ff08ce98b512b10111d41e58747ac0a6fe00b0cf41ed50809"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
