class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5556/magpie-cli-darwin-arm64"
      sha256 "9908922bb656ea5595ad50524c9931e85599dfc152b21840759a9e0f52d7c8c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5556/magpie-cli-darwin-amd64"
      sha256 "7dfe33d9f5fd67a5509b03c25d26eaef0289c513e482430613918308dabddd8d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5556/magpie-cli-linux-arm64"
      sha256 "c8fd81358e3aae2fd1c75f82dfedfbe7ab4a6f12c9eb93db09e96430b72d1bf8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5556/magpie-cli-linux-amd64"
      sha256 "4d19e0304728cb622f8e1acc78f06b736fc45dcae7b01bdcd3cba3b6cc26fc9a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
