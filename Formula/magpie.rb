class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6583/magpie-cli-darwin-arm64"
      sha256 "7092e8b4c07f8281c2efe465cc131ef5eca01c27da72dcd43683927772834a0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6583/magpie-cli-darwin-amd64"
      sha256 "5eb0d5f464e24bca79851ecf3b30e7593ff914cf83257378fd5417d595c72eef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6583/magpie-cli-linux-arm64"
      sha256 "4adb708c4acfedeb6509319a4a30dda946e3685a58784bdb35081d9732126948"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6583/magpie-cli-linux-amd64"
      sha256 "c2b40a3205cefeb6fbc19f7566c859d4ff2622377391f9e61f60cd07205fe733"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
