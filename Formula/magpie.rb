class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7372/magpie-cli-darwin-arm64"
      sha256 "ff10bd10fdc371b3ff0e02ca60d294815c7cb2eb1d93f91b8629e93847f92534"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7372/magpie-cli-darwin-amd64"
      sha256 "aee2eb8dfa8ca595639b9806fb339b299fef214e23bd577beaba63bb16064876"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7372/magpie-cli-linux-arm64"
      sha256 "7429d359b803bf873fea0c17a0f0a3cd48e05e8d72275f15fa272bb071283c06"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7372/magpie-cli-linux-amd64"
      sha256 "5c63b6a2d52dd25c2a31eaf9e3681f73318356d3f25dd80ff4d76ad948b599ea"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
