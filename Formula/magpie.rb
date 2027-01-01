class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8219/magpie-cli-darwin-arm64"
      sha256 "8570ffbaf895da84067a61def97d742c8e38ebbac2e59685f3d80738297e1c72"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8219/magpie-cli-darwin-amd64"
      sha256 "90d4fe17bf0c5d120dc191f825f69fe7b84bc471565566e74726725b3e02e4c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8219/magpie-cli-linux-arm64"
      sha256 "1e08040f4d3d308114e46d3b825f9ebb817e4ddf8785474010d295d8cc15ba65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8219/magpie-cli-linux-amd64"
      sha256 "bd411d9fb827340b57535a97ff0b9c32d8e830f9b1dcef3889e5610c0523ca78"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
