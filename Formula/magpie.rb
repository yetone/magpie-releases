class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7920/magpie-cli-darwin-arm64"
      sha256 "9009d78735cf3eed9181d41dfdefbc31c5866d1475774496039b4cb2f74a8def"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7920/magpie-cli-darwin-amd64"
      sha256 "fa6619f50f1289db7c769adae437847630ec4d5b217d1d0a42de49a7b91b5357"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7920/magpie-cli-linux-arm64"
      sha256 "6bddd5cca6712a51e630038ded1277597ce17b0431f9a50ffb00a544f70db29c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7920/magpie-cli-linux-amd64"
      sha256 "afcdd5b2ff04a8f6a3831c2ea78dbc2f06f5dfc49f41685a18e4ba943deb7178"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
