class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8265/magpie-cli-darwin-arm64"
      sha256 "1a78982c0b018ea57fe34454bd6b3e9acee259132a79e73200fab03ebc2972ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8265/magpie-cli-darwin-amd64"
      sha256 "90d0c9bcf758e936804ba62130b704ff4483c90b559bfe6890250de0d699438a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8265/magpie-cli-linux-arm64"
      sha256 "6e8e9f150ca002b57fef57804d4c4a002bbfa53139c872eae9938361fbe77113"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8265/magpie-cli-linux-amd64"
      sha256 "786b9bb7d972edb53d8b9fcdb7ef80792d2a784933ea04d0c2ee21a2038decb5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
