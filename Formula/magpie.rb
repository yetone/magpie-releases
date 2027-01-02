class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8247/magpie-cli-darwin-arm64"
      sha256 "50a2b4d2e096851f8ff80ef405f5c7715bd41d5f0beb8f23e0da62452c6e6c16"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8247/magpie-cli-darwin-amd64"
      sha256 "a64c9c479e874441b1a20bda2ec52eed1482c939d57feb9ce62c2100fb196a31"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8247/magpie-cli-linux-arm64"
      sha256 "0785e651eb77ad3f9158905dc72b6b0b7b3f2ad22055204367f287844bbe4827"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8247/magpie-cli-linux-amd64"
      sha256 "2b8522617ac7911f5a3e7c14344fdadffaf4783a4551e74e9be90411ceef77a0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
