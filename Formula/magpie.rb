class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7698/magpie-cli-darwin-arm64"
      sha256 "85af57cff2e94855a6d6191ce8d2085f20054b7683521d8cb2034d9626cd0d38"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7698/magpie-cli-darwin-amd64"
      sha256 "1b84d55d685fbb08a95e414cabb245be590e45469ecb3a2c542d7e3faed77cc9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7698/magpie-cli-linux-arm64"
      sha256 "dc29a3b7155801b3e829a805a93f4266e4f775adb467ac820840b0280100f22c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7698/magpie-cli-linux-amd64"
      sha256 "8f429396e36e9d8b499585ac5db0b9f278ff3d91dde083d9640761b34c31ea82"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
