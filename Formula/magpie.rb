class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5933/magpie-cli-darwin-arm64"
      sha256 "2d4f0c61664d278f1334b34c21d6107b3ba77c6145ae849fadd785ddb4141629"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5933/magpie-cli-darwin-amd64"
      sha256 "7d2418f53b8db67570775c0cb077a698324473cbabc1afada3272ac70f2be407"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5933/magpie-cli-linux-arm64"
      sha256 "959414cacd5e6061cef09c68fb881c04b03146a8a488cfff2847b9963b5e31c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5933/magpie-cli-linux-amd64"
      sha256 "5b77ecd6123a0f22925c1f49a9fea40aca73e3721d295f39ea3aa6b8bc8d514c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
