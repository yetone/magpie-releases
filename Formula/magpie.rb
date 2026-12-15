class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6589/magpie-cli-darwin-arm64"
      sha256 "551f6eb73c149cbdc3f4fc96644eda11a0583cede94a96742426636902e0181d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6589/magpie-cli-darwin-amd64"
      sha256 "312eadad7aa29aa3cbf6dadc45fa8008152690a9f1fb918c44013b4ca3f19fb2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6589/magpie-cli-linux-arm64"
      sha256 "72a29f825905d9f21baf15ba5a89680412ff1a7b8f3a71f523a08f7e16388fce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6589/magpie-cli-linux-amd64"
      sha256 "45f7de4cdebf405368fdfa27ef7abc0588a4f1930cb5de01405432e699cb3621"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
