class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8155/magpie-cli-darwin-arm64"
      sha256 "e79e8f26a42a88b12a15ab17dc4e135018fb28612f37c5f999296418d39f4ebe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8155/magpie-cli-darwin-amd64"
      sha256 "c6cdc9aaa8eef368fc1ceb81a6ee25af5628e5e4d014bf63b1bb81de5e615522"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8155/magpie-cli-linux-arm64"
      sha256 "d6b0fc1a19f922606942b7e7e010a5875415b9367e3961d7718038c3704bc35e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8155/magpie-cli-linux-amd64"
      sha256 "6b877ac4a4cdcf3e489a0244a9edc54e9fb59b76baaa29cff21ba3676bbd960a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
