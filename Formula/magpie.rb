class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8147/magpie-cli-darwin-arm64"
      sha256 "8cec639659cbddbb096ba1fc80e953afdf57f4f5c5fd4430cca15457717091c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8147/magpie-cli-darwin-amd64"
      sha256 "4e1070f2d99adfb1f77009be77bfb3f8d9beff5f6a39533e883357eedabcf165"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8147/magpie-cli-linux-arm64"
      sha256 "468a285d8919c6cf8f4c0671c5f4d1ed7e981614718d787d69466d2aa2415cb6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8147/magpie-cli-linux-amd64"
      sha256 "24e09db5ad6d66e9d931171649c5e99431415269a4dbc2b057432ccc93c542f7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
