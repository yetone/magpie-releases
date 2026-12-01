class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5279/magpie-cli-darwin-arm64"
      sha256 "bb0fef4ebf04bd1c5e7b54685393c46c36783bc8fab9c9922ec005e1434582b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5279/magpie-cli-darwin-amd64"
      sha256 "b1e240111029b93432a31980ab76edb2efa4e376ed1e5087b32e6221256b3714"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5279/magpie-cli-linux-arm64"
      sha256 "72b6fde199b4fd7070ab02a827e441b116416aec83c08228a3dcc217d9fd9c09"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5279/magpie-cli-linux-amd64"
      sha256 "38d7667a10f58b0fc1721979d924aed870b39c49cd90c556b49d14ad035e1ab5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
