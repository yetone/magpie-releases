class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7785/magpie-cli-darwin-arm64"
      sha256 "53ddc126badabe344dc22521427b0f47ec8019a8d9c6dcadb22dc2af464963cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7785/magpie-cli-darwin-amd64"
      sha256 "d796f5a6e99888fbdb1323618d414eb7755fb46bff33ca858cd83c994a6c5554"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7785/magpie-cli-linux-arm64"
      sha256 "ee6479c87fdb95fe3078299d3aef3defb07d85cd71b51d8008f7d5b91508e0f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7785/magpie-cli-linux-amd64"
      sha256 "a2ead9bed094837382ca2b29e6ba25aeea7a755c0a38297050f8136e49b93e92"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
