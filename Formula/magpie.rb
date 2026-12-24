class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7363/magpie-cli-darwin-arm64"
      sha256 "1ca291c092296e6d28c687f06aaeaea29946128b33b1d0381b7e9ff23def8299"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7363/magpie-cli-darwin-amd64"
      sha256 "aea48a701cea7d3c44ece6fd7bef4e4469bb5966160901dbc0c636202acdd5bc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7363/magpie-cli-linux-arm64"
      sha256 "2f4fb9a6688c36bcaa008ba0ca52c5e3cb498945868e4b9bb4084d097db1e43f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7363/magpie-cli-linux-amd64"
      sha256 "984b3b999e5c9265752dd70cb15d2ce04a09310d92c7d45224697f2b77534d84"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
