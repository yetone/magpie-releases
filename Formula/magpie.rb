class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6255/magpie-cli-darwin-arm64"
      sha256 "0fcfbb11be11832d275aa667ea18d76b9203e0462264c31fc84f2c18ee0a75f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6255/magpie-cli-darwin-amd64"
      sha256 "7fff355301033e3b755f0cc8fe78916e9601f90bbf58edf9b0e34b8251dbc25c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6255/magpie-cli-linux-arm64"
      sha256 "ce3ea574182c6e13ca0d6e253bec593c11de7e3816b91c485fc393b500080e22"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6255/magpie-cli-linux-amd64"
      sha256 "258a5fa188eabc97e99d75edd2263540dc97052cac6ccbcb691742a17c99b514"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
