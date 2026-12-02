class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5344/magpie-cli-darwin-arm64"
      sha256 "0d09f6b7911e8584088761c2056116aa6f191d73c8e3b72276ee72567025529e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5344/magpie-cli-darwin-amd64"
      sha256 "b4b0a261c5b977b5ab77e3dd386037c34ea7dfb50c4e63407083cffd78930845"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5344/magpie-cli-linux-arm64"
      sha256 "c2e34e3e142cae7ab6b5a00b65e1e58081f65cab02dfd54d5045dbc82e4cbc38"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5344/magpie-cli-linux-amd64"
      sha256 "25d27c9c8e20c06a1f4cbab8503dfd711137714d5c004867587d2f6ab605a592"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
