class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6532/magpie-cli-darwin-arm64"
      sha256 "0f45922a36614d2452174b6b2a79c1eb0bcafceb4b6287298caa9a5a6ac514dd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6532/magpie-cli-darwin-amd64"
      sha256 "f9e566e831bf8907fa6880d4e92e283b9074917e5d7992067a92fd1de542a174"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6532/magpie-cli-linux-arm64"
      sha256 "85f74950ee80b1c5e08e603624159715c86799028f37c8969657f77a77d8c582"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6532/magpie-cli-linux-amd64"
      sha256 "4d91f70307647fe4fb06daa2b6fc11fb380385666a0445e5ad214fdec3fc4d2b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
