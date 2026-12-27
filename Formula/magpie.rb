class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7875/magpie-cli-darwin-arm64"
      sha256 "430760dca8bebbc1365fbf52cb6757a17fd7ab9fd3f7192cae9be560b21a7bfc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7875/magpie-cli-darwin-amd64"
      sha256 "f2f756f62238ed394f7e6329ba19a6fbe67bad8e390ab30228f637949bc5aefa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7875/magpie-cli-linux-arm64"
      sha256 "ddcb87e8e47ab9974941f6c5d466fe26fa3c3a6c6b53ce79eac2cf6c0dc43243"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7875/magpie-cli-linux-amd64"
      sha256 "8a0f0183938fd41653fb69c089f28aff69e9a08bc7e7833abf07e58068d92c7c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
