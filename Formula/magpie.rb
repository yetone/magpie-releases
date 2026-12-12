class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6321/magpie-cli-darwin-arm64"
      sha256 "65ee76f8159583a09693755abf4727a01f774085a23ea760c95de9d4591d3554"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6321/magpie-cli-darwin-amd64"
      sha256 "411b13fdc376878b323ee1d582bff335d818e3aa2b61b7463d6ffc423eed0c42"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6321/magpie-cli-linux-arm64"
      sha256 "7a9d8c283a770ec692f71d80a93106f42b1dd26ee974c9edf8497c1d8d4b1d9d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6321/magpie-cli-linux-amd64"
      sha256 "cdac847d14e6660d17770f5e39770c40d783ebb7bafbf82c132c89b3ee11c846"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
