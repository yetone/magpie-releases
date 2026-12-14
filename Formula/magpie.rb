class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6486/magpie-cli-darwin-arm64"
      sha256 "976a1c33ac91dfdcb6a8a7e5fad80779380c159e242798c4579d2d0acdfb7195"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6486/magpie-cli-darwin-amd64"
      sha256 "e602d5103be209fd57877d735607cada1c2765ce3ec72773898fe1fc5c5a475d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6486/magpie-cli-linux-arm64"
      sha256 "32503a7b56654f36d96b5e0281f84b8ac7d72f27e7b16ec95201e6aa80708c26"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6486/magpie-cli-linux-amd64"
      sha256 "76ec49cb482fbbcb11d3342a5e7366602ce6d74f5b1ce6edc140b9caeb2d2da4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
