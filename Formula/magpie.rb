class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8062/magpie-cli-darwin-arm64"
      sha256 "f3aaa4ade84d00a00b658132aeffcb0689298d4321f683f6420c135ed91c05d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8062/magpie-cli-darwin-amd64"
      sha256 "f5820218b79252f13797fd5269f25c05e4ed2c438a8d56faff828011da55fffe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8062/magpie-cli-linux-arm64"
      sha256 "cff0fe504464847765be8a4675a2df1d7aa3c970e749b0111433dec8772cbc07"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8062/magpie-cli-linux-amd64"
      sha256 "80700a640295ff0a8a9b42db727de643da02c2036a43c9262e62d0ac276634b6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
