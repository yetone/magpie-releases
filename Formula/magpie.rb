class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6834/magpie-cli-darwin-arm64"
      sha256 "ec7d306008d2c0ecab294ce94559a1b7a5b57a4e9b9e7dcc8bda2a73f89a0f39"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6834/magpie-cli-darwin-amd64"
      sha256 "4f0e314908208219efcbd1162599e999903bcd59fcd6d7030820d7582d19d588"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6834/magpie-cli-linux-arm64"
      sha256 "6489dbacdbf4458f98ec391baf15db3b33be40e13adf0d1ce376b5fa79155cbf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6834/magpie-cli-linux-amd64"
      sha256 "d442a9b36e21de2fa9645d2e07aeeb422e639ea1c815d29ab52d4901f889a1c5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
