class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8045/magpie-cli-darwin-arm64"
      sha256 "5f8664bfa67bb8e5011b20a2d5119e1e1862ee633f8c429ab82022d6b2e9fd52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8045/magpie-cli-darwin-amd64"
      sha256 "134969374015d54b965d011ff833661586e1a779ce7722644c3db2607f7a7966"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8045/magpie-cli-linux-arm64"
      sha256 "44ecee1422d4ecb9f7139be4b60c88c6e13a77d3b5a39dd903690f621cb0f127"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8045/magpie-cli-linux-amd64"
      sha256 "40d2001d73485cba27fcbec0dbde7eca928a3b24153f5f4331c339c5d6bde6f0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
