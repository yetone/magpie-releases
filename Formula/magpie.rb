class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6871/magpie-cli-darwin-arm64"
      sha256 "04d247ca8e8118ad948774c9dab7b0296a0c04b51438b820256e821f737216c8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6871/magpie-cli-darwin-amd64"
      sha256 "d4904ad5214f3c7847cf47c176998526c27c8d9ae8dd1834e637eede1cd4da3c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6871/magpie-cli-linux-arm64"
      sha256 "1cea40e1f923106e28ca5f310ae1bd469abebebc1fd5fd69a54aa9202a55ba80"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6871/magpie-cli-linux-amd64"
      sha256 "5337c9366d2010a5e1c61b53690d668cb1e57c9ea839025fa53014c038e97925"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
