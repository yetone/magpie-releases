class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8079/magpie-cli-darwin-arm64"
      sha256 "dc3452e0f9ea8640cd0f05b4deeeb0bc8fce3ddc6734eda182d2d06bd5f0a71b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8079/magpie-cli-darwin-amd64"
      sha256 "bde7bd6b4ca66ae9fec681fab7cf3ef2ad4eb7200402c65f1639d01a73f4fe09"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8079/magpie-cli-linux-arm64"
      sha256 "9167214795193f1196fd881c4c0a2c7f93680d970026eb9e544322ba8ffc67fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8079/magpie-cli-linux-amd64"
      sha256 "76d4a02d68e7fcd13ad13bf0f7bc8610b141d4132cfa7faa6cb0bc98023c0799"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
