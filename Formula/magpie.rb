class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7856/magpie-cli-darwin-arm64"
      sha256 "0105ec7844e5d95413f5a0519652052eed424da5c488206624a3c65e1cc989a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7856/magpie-cli-darwin-amd64"
      sha256 "bc4c2765f3db1564ddc06f57eebb4cb3eaeb0bbccc6882b05b0d72be2fda5b38"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7856/magpie-cli-linux-arm64"
      sha256 "a4c398622a4230e4a49d3d0b3bbe5037ae015472a3041401a239c8812a77e388"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7856/magpie-cli-linux-amd64"
      sha256 "84f698d6a11bb2bf37fd7acce9a47fce3bae936f33ca12b92500ef7d0d01d6c2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
