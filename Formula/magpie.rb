class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6239/magpie-cli-darwin-arm64"
      sha256 "70fae72be042f139f43f34befa25645bf082c1f39d07753b94c3237a32a33908"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6239/magpie-cli-darwin-amd64"
      sha256 "523b89e68a5046681cd85b8dbca293a4c0ec30a2b2b15c206d03556a258e3ef8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6239/magpie-cli-linux-arm64"
      sha256 "f9d6da3e94e72c0f680e6a3e737af1a77444d065008082b9c4fb5bbc40242934"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6239/magpie-cli-linux-amd64"
      sha256 "6d71040a61c549083975df500b2b9891f58a1d37d5cb8e7c601d7a03ada1e7ad"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
