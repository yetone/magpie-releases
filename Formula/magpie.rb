class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7482/magpie-cli-darwin-arm64"
      sha256 "85130444a47ce4c6eecdcb3891fbe11a268e6f06cc71605ad2ee79cf51fc1121"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7482/magpie-cli-darwin-amd64"
      sha256 "e97543d700d6ebb81fe9f08c40a2abce484abebc508069001eeb7593440f3ed7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7482/magpie-cli-linux-arm64"
      sha256 "36d7773a10491499572bd8e54f754f7072d974b73f6a269fe9ead3374ecb19c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7482/magpie-cli-linux-amd64"
      sha256 "410662165db7c0b0e57d47d5bb013a0e10dad049b640e36b5230dd62520e321a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
