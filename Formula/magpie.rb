class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7137/magpie-cli-darwin-arm64"
      sha256 "85af7b5329955a4ac898caf3d758eaaa34f9a329ffaf815154268d6a54baef3b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7137/magpie-cli-darwin-amd64"
      sha256 "c280431415718464a4a98e692bb7ea39a5220e1ff661cf72cbafc5f16aadc5a7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7137/magpie-cli-linux-arm64"
      sha256 "6b3eb67e7544efcf26276fbc5faad6d8d1ba73151e303521cc436b0c75d464ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7137/magpie-cli-linux-amd64"
      sha256 "1cade8a48b4f90fb4bb461dc2d1efc20bcf6f8d3a589782ae47d82f547ebfea1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
