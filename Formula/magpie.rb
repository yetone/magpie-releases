class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5455/magpie-cli-darwin-arm64"
      sha256 "a116cbe7016fcb51db6882e2477e8c919daeb7dd626577b3919a04c0fe6138c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5455/magpie-cli-darwin-amd64"
      sha256 "a8b40f4aca33ca56ba035fcd6036f1f99ccb1fc5aee991b3276d710d4576e628"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5455/magpie-cli-linux-arm64"
      sha256 "1026795e04cf940b91cc001bfe8320b12a8d0ed6f8b4c4477d6ae2eac21714f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5455/magpie-cli-linux-amd64"
      sha256 "845d0dbe8f2c5dd4591ec6d0abbd180dab127df1e3a5773f22e1d32b0e4b9f5c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
