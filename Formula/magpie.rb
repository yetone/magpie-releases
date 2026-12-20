class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6982/magpie-cli-darwin-arm64"
      sha256 "71912f7d5abc1f6ba8d7879f2b2b039ceb19f8e22ef90e4569226303d506e16d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6982/magpie-cli-darwin-amd64"
      sha256 "b467ecc0c389d4cd2b90bba7c19431406a586b663c98c3434d323ff75e8ede59"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6982/magpie-cli-linux-arm64"
      sha256 "f26c8ae745d91b05ba8c20fade4949b02eafa179619bda3eed6a543524d1c975"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6982/magpie-cli-linux-amd64"
      sha256 "71d84af6c397fb704a8a541930484982b3eae78d3b9de13144614ee39a7d0891"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
