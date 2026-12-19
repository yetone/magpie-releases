class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6841/magpie-cli-darwin-arm64"
      sha256 "0d7abf190bd327ba6c2c77e53829da290f45c5b1a71b8d332a28a2c179233f95"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6841/magpie-cli-darwin-amd64"
      sha256 "2d8580b1b3ae834ec26968d448f5e2d40ac469fb413b4b7c1e04bbabc553725d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6841/magpie-cli-linux-arm64"
      sha256 "a579b505ac3de1aeb6e556ecb61f4e120f8454c9d3059f37dd133046c67dc9e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6841/magpie-cli-linux-amd64"
      sha256 "de12042230130ab464eb2abf947f9b2eff4c25c98185ac297328f69eb9a7879c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
