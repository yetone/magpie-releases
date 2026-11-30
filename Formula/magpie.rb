class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5201/magpie-cli-darwin-arm64"
      sha256 "f007428b3068d2c6c7d6a5373d18bae471d05d2233e13aabc6c2339f914a48f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5201/magpie-cli-darwin-amd64"
      sha256 "9ed794625296e5fd0f9be16bc8d4739aae3fec82e4e2d5becd3d0b1c141d9740"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5201/magpie-cli-linux-arm64"
      sha256 "79bcc7f27a4ba0575d22663e7cdedaedd849819fa191d03b085d0bf4b69c2463"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5201/magpie-cli-linux-amd64"
      sha256 "c8ad7e212ddee10217c5dd083043e2e11d27375e39a7d805e8332e0967ac6f2b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
