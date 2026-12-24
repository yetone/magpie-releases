class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7380/magpie-cli-darwin-arm64"
      sha256 "51be21c5d847f446f25dd2ee1b5870c06cb6053b1e615c0b28037ca5762ac87c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7380/magpie-cli-darwin-amd64"
      sha256 "11348675429b64f3dfc45863596c8de459c70a905d6a5c467fb2e574c58cf887"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7380/magpie-cli-linux-arm64"
      sha256 "26e66b502d99f16cba8d8f4aba1e147e1bbf71a35723bd61a4047a59602714ae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7380/magpie-cli-linux-amd64"
      sha256 "dd668d8784541d8736879f246cdcbeb415a341bed99431696cb56d5c34952c3c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
