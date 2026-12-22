class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7075/magpie-cli-darwin-arm64"
      sha256 "78ca99d680516b310030b8c02bd3570ffce84a244495494fe8cb183ef7e805c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7075/magpie-cli-darwin-amd64"
      sha256 "beab46a8168d87020e46b0dee4f1bee7acca3a5d37ef051a3ab16b17a864aefa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7075/magpie-cli-linux-arm64"
      sha256 "239a88f616cb36d5c05ca4a7e1c0fb85e2b96acd4929048b22e6df0d9223f9fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7075/magpie-cli-linux-amd64"
      sha256 "afbad9ebcb6decc63ccf076dbc1052d7ef4daf6c4186aad1621aaac4d6331033"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
