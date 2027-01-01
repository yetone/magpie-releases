class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8183/magpie-cli-darwin-arm64"
      sha256 "2d4bde69155589da3893be3515598841569e89a17bbadb61e385e0d746bcbb2f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8183/magpie-cli-darwin-amd64"
      sha256 "567814a5453f08f4713a2d0b6aefc316c5df67681d5b08224471579ce6f97362"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8183/magpie-cli-linux-arm64"
      sha256 "7c2dca20460a9c0b0c80b9d32c0cc9891e52cfda7917c60c70099d4b8327a988"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8183/magpie-cli-linux-amd64"
      sha256 "adca8fa124f47ab4c2f531f85d147ac96101fd98f3e6b885a317663e5fb494fd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
