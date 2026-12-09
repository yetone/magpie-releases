class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6020/magpie-cli-darwin-arm64"
      sha256 "0d63a7b91310571e9d179cc63eeef09b73b4f24b6c24f4f25edc27fa304cb3b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6020/magpie-cli-darwin-amd64"
      sha256 "f2e2c92be021a1b19fd6f510425f5f2eeaf10775687f859acdf0d8cb5b422d7a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6020/magpie-cli-linux-arm64"
      sha256 "d8c53e36574b8ddaf4eda69bb24de6ebe8dae83c142269ecdcdddbfc0afacf6a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6020/magpie-cli-linux-amd64"
      sha256 "75400a16a45b44f3f5e37e440568ea653aff0fa7792251bcd039de715c7642ee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
