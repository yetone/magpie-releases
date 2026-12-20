class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6960/magpie-cli-darwin-arm64"
      sha256 "7579aec94535737edc1b04b065e55727e98c5193477abcd1f0325605799ec56a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6960/magpie-cli-darwin-amd64"
      sha256 "ddcf2a7a99304b1a4ee981348584447303997a65f37a97bad281486e8c381580"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6960/magpie-cli-linux-arm64"
      sha256 "3160dc80e24424d2dfb676f86a0c67560ee7c6617a862f4d01d87b5acb33020a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6960/magpie-cli-linux-amd64"
      sha256 "1c1c42456a45d3ca5067b48fb06179a90368b0c6c7b12d39664d75346c1b1339"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
