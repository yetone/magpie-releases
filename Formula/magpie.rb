class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7311/magpie-cli-darwin-arm64"
      sha256 "1b08482515c643a4bab44f230f3474744a538bb16f83dca7be65df50b01c40fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7311/magpie-cli-darwin-amd64"
      sha256 "4d7b88df7d7bf926b107dd156d13d81f5269c6aede61ea6dd68eca8574b15652"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7311/magpie-cli-linux-arm64"
      sha256 "b6ee2d2ce49400318ffb9eadfbdf2ed7c1af706096ac555c5f2d32c049a2256c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7311/magpie-cli-linux-amd64"
      sha256 "14e50e1e3c9c2bf682a940bb892dd47628b762068f90d38298c46830790db14a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
