class Hb < Formula
  desc "CLI tool for receiving webhooks locally during development"
  homepage "https://github.com/hookbridge/hookbridge-cli"
  version "1.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/hookbridge/hookbridge-cli/releases/download/v1.2.1/hb_v1.2.1_darwin_arm64.tar.gz"
      sha256 "86c1913bd86fdc09778978e1aac65b67ad9a0af2a954cd24995a555a845ae78c"
    end

    on_intel do
      url "https://github.com/hookbridge/hookbridge-cli/releases/download/v1.2.1/hb_v1.2.1_darwin_amd64.tar.gz"
      sha256 "3d6b40a6cb8dd3e71a69ceff3d1f1222e3e3c7f6ddb4b744a82f943f6ffc7887"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hookbridge/hookbridge-cli/releases/download/v1.2.1/hb_v1.2.1_linux_arm64.tar.gz"
      sha256 "dad3df464cdc616705609e98c0e154c199f687b58d96ed7715406545c98257e9"
    end

    on_intel do
      url "https://github.com/hookbridge/hookbridge-cli/releases/download/v1.2.1/hb_v1.2.1_linux_amd64.tar.gz"
      sha256 "7dd608e14e48507d9c7405c2c4f9d0db1ceffc92a4756a6bdab3f3097b70415c"
    end
  end

  def install
    bin.install "hb"
  end

  test do
    assert_match "hb version v#{version}", shell_output("#{bin}/hb version")
  end
end
