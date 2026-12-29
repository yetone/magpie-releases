class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8001/magpie-cli-darwin-arm64"
      sha256 "077e5a5b6c5ae4ce5a75c7683348b03ac105742e29e7285d99195afdd6c88f24"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8001/magpie-cli-darwin-amd64"
      sha256 "08729ed27fc5c7a9f9871dce14701555e351348c6075833aab87e60738aea24c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8001/magpie-cli-linux-arm64"
      sha256 "e0e3ea9132218d0bff426e375d550f24c1f639d982cb98f55fe48df3ef77cde2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8001/magpie-cli-linux-amd64"
      sha256 "bf0f9655704171dc18fa6c142740c11ca4110c25acbbe4bb01694406c6e4b034"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
