class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7303/magpie-cli-darwin-arm64"
      sha256 "a80a5a750a2bc8a4c2abdd1c055fefe2667d64eba95f86a212ca2fd27c493937"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7303/magpie-cli-darwin-amd64"
      sha256 "0465327094a0f42f1a85ea67170390b4abd18535fc3962f242a48bd45305da30"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7303/magpie-cli-linux-arm64"
      sha256 "a18be20808eca57d1d81aaba505470fdcb83e495a2866b7b922536ff1d578900"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7303/magpie-cli-linux-amd64"
      sha256 "d7c4430e7490e652d03d8b08457f391fc4b9ab493efabddc0f881d93ab2661c0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
