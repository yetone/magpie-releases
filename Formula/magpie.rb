class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8238/magpie-cli-darwin-arm64"
      sha256 "16b494e3cca8a395c4ea110857184d017be1baa38e28d9ddc7d9b5554d3ba8e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8238/magpie-cli-darwin-amd64"
      sha256 "d00ebc68f22cb0d6452d26a4741c6598a5fc4db3e21bb64cf8c6f008abd987b7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8238/magpie-cli-linux-arm64"
      sha256 "cb06d9a0ea247659f3e31f1c63561b2df3fb399841f09351d4620aebff8e72f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8238/magpie-cli-linux-amd64"
      sha256 "053576da774c4b089e0739e3b6ff75f25b9717f6a0cebf5520c2e00db39efe74"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
