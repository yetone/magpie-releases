class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5700/magpie-cli-darwin-arm64"
      sha256 "dd450b08747f0d1e6b0ed61b677b8085b73651318a3adab9382654a5d7297b7e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5700/magpie-cli-darwin-amd64"
      sha256 "5bbd2eea2273498413270aca3e8994998a0ff7f503d5c643b38f449f4f9a198b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5700/magpie-cli-linux-arm64"
      sha256 "5c5876a801ed14206d7952597823af7005b6faf170374bf85a324e60afc1935c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5700/magpie-cli-linux-amd64"
      sha256 "ae01f5d2606ecc609b1186e01a17dd14bb170b5639f31effb822378cb090cd4d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
