class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5956/magpie-cli-darwin-arm64"
      sha256 "8bfa48a797e6f9935d307d38ecf4e85eccc1235873ba8a22c787f260663c7887"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5956/magpie-cli-darwin-amd64"
      sha256 "a18cf745a419ec0ed68866f7e3c8617dcea589ae6fb4f3a49e460471d370b592"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5956/magpie-cli-linux-arm64"
      sha256 "ff78abfbe3b495a46b090634ba3cca00d1f870277951e2a619284213b3065325"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5956/magpie-cli-linux-amd64"
      sha256 "bdc14ab800d595a5b2381df3e0b42a68ceab560ed057f67587ff4664b634657b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
