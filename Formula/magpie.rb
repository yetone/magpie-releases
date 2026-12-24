class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7508/magpie-cli-darwin-arm64"
      sha256 "b84f9e40702b5bd9c806c1aacd3eea6de1406a837d575d4e88f23f55ea6117ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7508/magpie-cli-darwin-amd64"
      sha256 "184fe964e5def2605e755bcfb17d83fd6a2500ff750a49b28a758ebdafe80cd1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7508/magpie-cli-linux-arm64"
      sha256 "8051d7d82895c7905b72ee07af1f7db4bbedd43a6e5fdd047518accc31676deb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7508/magpie-cli-linux-amd64"
      sha256 "4d877645a1bfa64a0a9d0883ab79d6ed9fca911ca345ffcc2d62aa5d018c2320"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
