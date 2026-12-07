class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5872/magpie-cli-darwin-arm64"
      sha256 "dd8de1821f644742818f3a03ee29f50ec0e9f83bd73df4e8aad3632beeabfeb2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5872/magpie-cli-darwin-amd64"
      sha256 "00465ff8147bbd8ee5caa399167c208da7797d3b5667f361e2b2f9b5b82d217d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5872/magpie-cli-linux-arm64"
      sha256 "9d359e2c9473b3828b3bd441d783b50137c553488340a75d8424556836896352"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5872/magpie-cli-linux-amd64"
      sha256 "075fc77f690898ef4311ddeec8c9043dd6ef783d20a26155e66bcfb1a05c5692"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
