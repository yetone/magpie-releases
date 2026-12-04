class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5622/magpie-cli-darwin-arm64"
      sha256 "38ca0390714d22df3ccb5a24c177c5231c217202e5e8fb24e62302713cf2b569"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5622/magpie-cli-darwin-amd64"
      sha256 "82535239eda6db10b03ee564cde0cc9588b7fd5d4ce9ee73da4af2ca10d4eecd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5622/magpie-cli-linux-arm64"
      sha256 "2b7f986f1607ffec4c4dc3e92e33a363c2b8184b3c0cd972175297d39663144f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5622/magpie-cli-linux-amd64"
      sha256 "95c0974fb7478077a44d32fd896aa6ec7e923a8d1491732d7fe3883c8940440d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
