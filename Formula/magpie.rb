class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8044/magpie-cli-darwin-arm64"
      sha256 "048edf329d431578a7b9715b8d23e21f6e85c6d53d4f4f4c7c1f2a7ac1f7f86b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8044/magpie-cli-darwin-amd64"
      sha256 "1362ea4dc8ef54331167c1fcc0e1f2ee93123a11b53dffec1e73751d234ba373"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8044/magpie-cli-linux-arm64"
      sha256 "322dc4387fb775af6907dfca6323ba32bddb2ac7e41e50d8359826840809b085"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8044/magpie-cli-linux-amd64"
      sha256 "060d6febcc7967fe985729363b893091c94f70e943998d3c9a3a181056aea770"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
