class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5213/magpie-cli-darwin-arm64"
      sha256 "b7abe079defde181b174c8bc62be102b67fc8da86a87bfd24f1dcb6f5bdf1294"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5213/magpie-cli-darwin-amd64"
      sha256 "7a2461541d93c81cc409add1a881fd73bc63a67aa16584ad5aeef862bf35d7d5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5213/magpie-cli-linux-arm64"
      sha256 "6d21dd5a6cc2fb4178f06c5ad15f304321d5249e285241ada327530693e5d711"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5213/magpie-cli-linux-amd64"
      sha256 "12247565cb460f6450bdf5b3c20e9093b3b45438089bfdcef640a8af6566bfe0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
