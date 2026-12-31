class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8163/magpie-cli-darwin-arm64"
      sha256 "6f258451a3fc92f124173da8bfefe56e962c4e0518a6419ef17ca86232cb855c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8163/magpie-cli-darwin-amd64"
      sha256 "85d45591688c6d28a08f20e65b4eb110444c9bf0cc707351a3732b6c85879f82"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8163/magpie-cli-linux-arm64"
      sha256 "c3257ff6e55a72042ada107086e9cf25c6171b14f252f51b053e27eec4cc7618"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8163/magpie-cli-linux-amd64"
      sha256 "d3a15f4e63067853bb53228739e2c75791cad4c6c547a052768e74e1394585eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
