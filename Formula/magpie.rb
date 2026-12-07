class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5895/magpie-cli-darwin-arm64"
      sha256 "49ecfaa7474eae44b8ace7fea39bc4fe0478f4d76736f571f6451a065b6dd0b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5895/magpie-cli-darwin-amd64"
      sha256 "d815f0ce462b248204d43d2a014c70026f9618f520c857b9b4aa42e21d93d665"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5895/magpie-cli-linux-arm64"
      sha256 "b3b29132d8926476c07775cb6048d53f47d2cc6ff0eee7d2e198e09dbaf2fbfd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5895/magpie-cli-linux-amd64"
      sha256 "297543c5bec0b6583202e3d755bd8d93ddf499f19b69b40657ff94ee7aa1d0ce"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
