class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8033/magpie-cli-darwin-arm64"
      sha256 "21828ffdd89ed14753d1ea9bab08214aa0292b7cc77bef15d066202db43cec5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8033/magpie-cli-darwin-amd64"
      sha256 "651ba41347a6ba0be13725a7ff8ac08bb4a3513b8f8f40778b8e7077f85adff4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8033/magpie-cli-linux-arm64"
      sha256 "0bcf595b555c4a28d2e5e627910490fc06a74c84c09ac544f365ab763110214e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8033/magpie-cli-linux-amd64"
      sha256 "74503bc6d75411b54615be40ac098e10fb61bd36dffb98f51ccd7fd18f595255"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
