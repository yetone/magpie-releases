class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5480/magpie-cli-darwin-arm64"
      sha256 "6fdc064d1fdcceb663173c2aee2b2bc755b42be4b1af4f60ebd162a94104b716"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5480/magpie-cli-darwin-amd64"
      sha256 "8f00fa88b6acd2da6118ae961a2b7c299acf6bd9a1b1e71b56c0680603bd112b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5480/magpie-cli-linux-arm64"
      sha256 "568961a5424719609c839567d9aacdfbd2809846c933e4c714218062fb1ea94c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5480/magpie-cli-linux-amd64"
      sha256 "316dce41cbd4bbadc2f28e7e24fa3078243c7aabde84393d99dca4b8acaa15c0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
