class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8137/magpie-cli-darwin-arm64"
      sha256 "b942c400738280599fe4074f9e91d4593a451cf86c86ee35bea1268e5ac5815c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8137/magpie-cli-darwin-amd64"
      sha256 "aa93bff2a2e42b115e66844f18dcbde88f4b7ba5d9ab8d1d7fefaa424fbd451d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8137/magpie-cli-linux-arm64"
      sha256 "fb8bfa5f2daca61c1b2be2e5ef98dab32fece9b3166124afec679f237393283f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8137/magpie-cli-linux-amd64"
      sha256 "ccd536b5d5e114f191a278668d0dd44984033547a9da2bceaf630e18eee2552e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
