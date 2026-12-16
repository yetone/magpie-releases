class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6627/magpie-cli-darwin-arm64"
      sha256 "ed0c9d97bd9d62c51645cd4f8ce25782419026d4c327e0342edb9a436f9f071f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6627/magpie-cli-darwin-amd64"
      sha256 "667e40b12ad11f79479a3e7b4ceafc3101751fd06f7ede359357c0bcd96a51d8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6627/magpie-cli-linux-arm64"
      sha256 "475c173889ce4ee2533a920fba20b5f2d28d9305d47ea1c66e374accd24c258e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6627/magpie-cli-linux-amd64"
      sha256 "2f141dd92b2200a190300cd89b2468a8db87c90e132a40df74a5d76d24fb2e91"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
