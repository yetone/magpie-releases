class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5878/magpie-cli-darwin-arm64"
      sha256 "616cfec1dfb0d4177cd6c4afbd0b49ec92b5795ee8220da0696b579d17485445"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5878/magpie-cli-darwin-amd64"
      sha256 "37c2a2d3e17a4611632d723bea2d5d531e223016f821e203ae9aeff536d7ad7e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5878/magpie-cli-linux-arm64"
      sha256 "2e28199b91466aea909624d8143708fb803540e25b79523dd9f64b78b87299c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5878/magpie-cli-linux-amd64"
      sha256 "4f59c6547bc92c46be7f26feecf907245a51fbf617acb9208cb1a081c35b8761"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
