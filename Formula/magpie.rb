class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5227/magpie-cli-darwin-arm64"
      sha256 "3e2ef6ccad53468f5ff220eef4823af8b159b9451b9b4bdb3974302a9dbd855a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5227/magpie-cli-darwin-amd64"
      sha256 "94294c4ba58996a4a48cd049f7db4ac6330527e85239d17a3609398d112795fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5227/magpie-cli-linux-arm64"
      sha256 "38cd6b49cbf933ca46b8b65dc916db4dea95669ad8d2ae19139a701d3fc5f8df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5227/magpie-cli-linux-amd64"
      sha256 "4c50cb5604e78322a57e2f3d008b3493e100294c6b209384ac00a91843b807bf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
