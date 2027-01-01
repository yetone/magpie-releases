class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8202/magpie-cli-darwin-arm64"
      sha256 "0793108659fba838c82a9de01818bd05612172dc4127687a4983cf47a8e19b70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8202/magpie-cli-darwin-amd64"
      sha256 "b96538f3ed95303b43c9d3ba67381dd9da66dbac4942a191d0e970e4cd6787f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8202/magpie-cli-linux-arm64"
      sha256 "c4e4829dbcd03474b04dc3e7763101f45690f8a894c26f9108720895712f8ab3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8202/magpie-cli-linux-amd64"
      sha256 "167acd518d900c6e6c8c61fd00d34fa0f3d1650aaa447c75a90364dcbd681d02"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
