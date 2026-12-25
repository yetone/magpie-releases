class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7584/magpie-cli-darwin-arm64"
      sha256 "48297e0419a8f8340eee2f6c2f5b288be7940b8b5d9a21a72810afad0c784f23"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7584/magpie-cli-darwin-amd64"
      sha256 "ba683a344b37420b04db8207c18c7c4a8dcfb3eba15fb96dbe694960f7b4b4a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7584/magpie-cli-linux-arm64"
      sha256 "b0b28521a00978c9a071e96f110572cc1528eaf24cea9d6d7d9d6e33124fa294"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7584/magpie-cli-linux-amd64"
      sha256 "a59c4e3816e21b8fc991e79a87e5f3d30b2e4352ac8de5d0b6c5edec2f8c7033"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
