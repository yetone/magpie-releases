class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6734/magpie-cli-darwin-arm64"
      sha256 "b20ca70758e57b8833f81f47bad3f271a8ce73e5651ddb80367c84aaaac3a9c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6734/magpie-cli-darwin-amd64"
      sha256 "75cb4a10f7816373f707b0bb511dff35e77f376e35bae68700a4a409b8e050ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6734/magpie-cli-linux-arm64"
      sha256 "72cd2b07b0fbf47a749727846ba55209757ed263bd48205956ef46df3671e1bd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6734/magpie-cli-linux-amd64"
      sha256 "66f98f789f15cc5267d0a4638ab69d29b9290315412f58d3ac3ce6b5dc0cd8d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
