class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6899/magpie-cli-darwin-arm64"
      sha256 "2b921a797bd983b916a3f90a55e1eab1ce622e8db714336293576e7bbd419575"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6899/magpie-cli-darwin-amd64"
      sha256 "34890f0615a24d400b280b878b59a04ebd269fe23616fde86ca6308357565a8e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6899/magpie-cli-linux-arm64"
      sha256 "40e026f1e75061b012e586162cfc41e6eceb9b621502d616aca901d78bd5597c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6899/magpie-cli-linux-amd64"
      sha256 "e8d4103d2167a3195d112594d9c71df08043186a162fe933291414903dc75703"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
