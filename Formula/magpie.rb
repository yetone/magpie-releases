class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7663/magpie-cli-darwin-arm64"
      sha256 "f07f1888e2466555f3a722e6b608f7695db659cbf93b606278af70cebbcc837c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7663/magpie-cli-darwin-amd64"
      sha256 "cd9632788c205560410ace92e0241b59c5e116feb08c83d346642922b810b141"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7663/magpie-cli-linux-arm64"
      sha256 "0ad4c773abb2bf242e7e54542f30b8d1de41de6b92e174ae031855f89f6130d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7663/magpie-cli-linux-amd64"
      sha256 "759e4c3453eec74dfde38f2ea3970d53da38d1cfc22858c2fccfc76f631bdad5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
