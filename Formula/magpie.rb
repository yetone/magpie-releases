class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6922/magpie-cli-darwin-arm64"
      sha256 "419955f67858a9f00f7874a6609bfe2e8f3329ea2dab154d79142894046f090c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6922/magpie-cli-darwin-amd64"
      sha256 "8ab27532e9c7c9511d6ba2b194d68e0251d057e092f646b1b6c689afc699990e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6922/magpie-cli-linux-arm64"
      sha256 "3006c2fd5c161953cacf73c0a0061d17a7b85ef73e90e8a8d2614e0f8d80f747"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6922/magpie-cli-linux-amd64"
      sha256 "7b02a7b7d6b7ecb8df0bf6594caacac66860361eedc83207bbb95eb94a548cfe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
