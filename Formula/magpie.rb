class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6011/magpie-cli-darwin-arm64"
      sha256 "099f8a6cb82b8d5e451be5ff7b880eb69b7faaf645677169eb1ddf5c57633c9d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6011/magpie-cli-darwin-amd64"
      sha256 "2d154f340d342c381030d4163d2963398d598206d82d9b9a3e6a600dc68c773f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6011/magpie-cli-linux-arm64"
      sha256 "cffe5b9cc8ad53b02b6da685458bcb4c080cc81ea921bd81314b9b07b10169cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6011/magpie-cli-linux-amd64"
      sha256 "927dc1b21139d7aa1f9eaf1539e82bb07fa6f240cfd523d62c4943069b064459"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
