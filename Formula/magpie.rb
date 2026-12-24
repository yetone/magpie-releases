class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7345/magpie-cli-darwin-arm64"
      sha256 "bf3fdcd951a354facbcfc8d390e8041ac25c5a126b4d9c0a77da1a7c781dd993"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7345/magpie-cli-darwin-amd64"
      sha256 "9e7535a4826b8f8a518db4d52fd36fa7e7fe2ba211d98c62d6cefd74fdf786fe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7345/magpie-cli-linux-arm64"
      sha256 "0e7f2ba27460657e1fe001b2304f933cfb957fd4e0e40a9b61f0a0754a29c9ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7345/magpie-cli-linux-amd64"
      sha256 "319b5351e63b43f1817e0992f23d18f7a1619c708b0766347409d12b3cb77f42"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
