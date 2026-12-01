class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5307/magpie-cli-darwin-arm64"
      sha256 "363c3924763ba870f0bdabf0ab04848db017ddd666eecc5822b4e87cd973af6e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5307/magpie-cli-darwin-amd64"
      sha256 "ef4d502ca5eeb9de31f35506c8e24d8ea483a200cf97cd07d5747acf0d16c73e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5307/magpie-cli-linux-arm64"
      sha256 "9f3bd232f9be05ef1f58db924b27687f3f7937171722219afb04c9223c0b2462"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5307/magpie-cli-linux-amd64"
      sha256 "e1b3950a699422398c8d420f8fa989e82f1159b32f6f8433e604747f013e2b1b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
