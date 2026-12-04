class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5571/magpie-cli-darwin-arm64"
      sha256 "8dbde5a5024684e2225a35b753d820d3e8086a76bf66d6142b2e016eae48a3e1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5571/magpie-cli-darwin-amd64"
      sha256 "123eed66b2a2bb0c2856689df53feb8a86d457a500feed555b13a01a079c01dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5571/magpie-cli-linux-arm64"
      sha256 "ab7ec795eb04459ab1fb64f45a7d50cedc55892622617befe1c6913788b369ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5571/magpie-cli-linux-amd64"
      sha256 "44f8e9afdbd633093f9291ca321f058bc17d87bc3dc5d6a75fd7bac90841664a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
