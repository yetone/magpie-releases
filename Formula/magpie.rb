class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7193/magpie-cli-darwin-arm64"
      sha256 "7a53338abea64d203cb7a2e369401854fcfccf84777919112b82135c384baa63"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7193/magpie-cli-darwin-amd64"
      sha256 "0f8567b91cbeca1ebb24172714442f374306c42f6cbc13cef19dc639cf8e7590"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7193/magpie-cli-linux-arm64"
      sha256 "17963527037caefdf98877977baa122f6be48e55a3358dd530ed50c78c8cd872"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7193/magpie-cli-linux-amd64"
      sha256 "044a16d9152cb0a135c681d1166b55efa099917b5cde120df830f3d0362fc54a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
