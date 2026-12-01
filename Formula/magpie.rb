class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5244/magpie-cli-darwin-arm64"
      sha256 "58705c30a7404a16681491b03b33eb222547ecd55204f08108b72d3e17ffe5b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5244/magpie-cli-darwin-amd64"
      sha256 "de27a5a338bde6c0c31338cc2e09fc88ac9824e2be53b9432b8c806e438c08b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5244/magpie-cli-linux-arm64"
      sha256 "304b9dbd5832b7d18ffa3a49d7879939397689d1d033fe409c2a8f05dfc46d2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5244/magpie-cli-linux-amd64"
      sha256 "3830519e4f37eddb42bb7fac5a8f2cb936ecf777dc38cdfad1469f3db45f8ea8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
