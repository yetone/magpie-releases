class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6228/magpie-cli-darwin-arm64"
      sha256 "84244c8966dc88b61cb43134fdc8e3ff1656fddfda7ab25bb94563d2e981923f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6228/magpie-cli-darwin-amd64"
      sha256 "5e494b7abf03b554ec858cb0d359a619637197d7c397bddcfef00ecc74007479"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6228/magpie-cli-linux-arm64"
      sha256 "16f4f1bf6c1fd7b21273ae0a66e4cc2d1c18a53adfb71e22a3b01a65532fb9a9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6228/magpie-cli-linux-amd64"
      sha256 "378fac9f189e3de47f9cca224fbae263295df28b29e95d15650dc7d0eb3816b7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
