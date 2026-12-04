class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5669/magpie-cli-darwin-arm64"
      sha256 "a55fa6aace3f77cfdcba34d5de2126dc8c42e3b1089f01754ba5c00e6771d1bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5669/magpie-cli-darwin-amd64"
      sha256 "8479e6be2bb323dff4ede9534de5fea40da36b9b575ba80b153719258fdf1939"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5669/magpie-cli-linux-arm64"
      sha256 "bbc10f8b1522ffb82e86646bb8cc2a42ba5388f7514d67ec555b471eb5dbe781"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5669/magpie-cli-linux-amd64"
      sha256 "85ca8042038d66503012ac9ce6c0f9ad7c5f1c3a7a642b3f0326a5f2d8c0db7f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
