class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5988/magpie-cli-darwin-arm64"
      sha256 "4cf2ca61fa9cad3c39c8f85853fe9c08c030434e14e69790827bf924eced1e77"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5988/magpie-cli-darwin-amd64"
      sha256 "9eb7f584124bb3f804c881a1242f9932b2a8020cba40503d1678aaded0998173"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5988/magpie-cli-linux-arm64"
      sha256 "50ecb4e5b8a2d6c926945b1fd97bbdb2242a281a7600e8f229eb838bcc8ad2e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5988/magpie-cli-linux-amd64"
      sha256 "db83a2936bd588879db50df3b4a7cfb99c038c80a238383cb5a0578b019df649"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
