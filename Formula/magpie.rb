class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6047/magpie-cli-darwin-arm64"
      sha256 "eda22e324739caaf39329db1158a3e57cda597da98aa13394cae2dc7a31016c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6047/magpie-cli-darwin-amd64"
      sha256 "64a959045011be1bc84a5528256a78acf347d927ab01102cdbe1d79ae397a725"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6047/magpie-cli-linux-arm64"
      sha256 "fc1a087fe599328581cfdc32c4158e2f10c80c2d62ad1e92517117ed05242a9e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6047/magpie-cli-linux-amd64"
      sha256 "6eb4399414f5ee5bc2d2864380ad869e306112ed594b4f93ff1495a2aa13801b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
