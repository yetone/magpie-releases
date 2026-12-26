class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7799/magpie-cli-darwin-arm64"
      sha256 "ca1325515629c79123fb9221ad06890e62bc079bb8e741cfa697974f98ff2cd9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7799/magpie-cli-darwin-amd64"
      sha256 "3c0801111ea8bdbad3ad8859db55ec9c3bb3a4caff74e03650568c83baa0b1ad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7799/magpie-cli-linux-arm64"
      sha256 "7ed81a338404cdc6c8cab4b57f917de44cdd5193e1eb2abc405288faae63010d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7799/magpie-cli-linux-amd64"
      sha256 "654045c781b10791bce1c86bc5a23ff973295c4e7d15255e3c7ae215fd73e3bf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
