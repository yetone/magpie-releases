class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5071/magpie-cli-darwin-arm64"
      sha256 "8dc4b134deab7ef43ac35a9da6a4657831aca63b953d4d504284b7b340d56a6e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5071/magpie-cli-darwin-amd64"
      sha256 "db49161d90b01005549ea06f8ce4a0965d91251148552db8bcf29e1cb8a59c73"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5071/magpie-cli-linux-arm64"
      sha256 "2d040e9f69f51942b08686a3d86c9d2f8a2d7fe22e3590c71b0cb158a6cb687d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5071/magpie-cli-linux-amd64"
      sha256 "8a9179d75f5cbfc8e736e39f7855b0de3f1edcde5e2d856141535ca2f17113b2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
