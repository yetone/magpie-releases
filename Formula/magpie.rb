class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5675/magpie-cli-darwin-arm64"
      sha256 "1f1d99472d67dcf767772887f65148249252c8072563fba5021eaa86ac726a54"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5675/magpie-cli-darwin-amd64"
      sha256 "1d1194a781fcc55dfbb93ea11ee36934cbe5445a3566f4025177aeccd126932b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5675/magpie-cli-linux-arm64"
      sha256 "b848e7b5a2b85f46cbeecbc29140ab63bf6ea5bd3bfd74f843ddc5919fcfdcf5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5675/magpie-cli-linux-amd64"
      sha256 "271a6bfbef9b5d77d0fd7a8c56f2c38ef0ca04cb58a85e768fe45613d82a59fd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
