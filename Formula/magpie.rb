class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5777/magpie-cli-darwin-arm64"
      sha256 "a69df3232cd2705dd457bef963fc49824db732509918f0dc1701f0ff85479d4e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5777/magpie-cli-darwin-amd64"
      sha256 "54a113557b3561659f814559d6df4ab0b169e7a5e0a1819a2a49b0cb9774b0a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5777/magpie-cli-linux-arm64"
      sha256 "0c1646b136ae8c7ec69729265b3a43a8cfb7d9efda155427724eb35c36150bb9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5777/magpie-cli-linux-amd64"
      sha256 "7cd582b8dea41aa7d82c3679df3747d82aa2c573fb09a39df98c6a217e3f4950"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
