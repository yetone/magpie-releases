class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5573/magpie-cli-darwin-arm64"
      sha256 "a1bf96338374ae48a1cbb9e185ba0632d8a04de677384cb1a7cc284d1ac7afcf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5573/magpie-cli-darwin-amd64"
      sha256 "94e0cd3a07fc6143504dfb3855a9790d1a2e19188170e0371dbbf5c28295be0d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5573/magpie-cli-linux-arm64"
      sha256 "2f715b2e596f3774b8f15a3bb9179e869bf9ee041c18bf79320181138b5b358a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5573/magpie-cli-linux-amd64"
      sha256 "e7dff26c77447df8d9d940bdefea198a0d4d56109b542643c0d1732be6f1b88d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
