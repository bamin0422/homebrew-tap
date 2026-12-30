class FastDeviceUse < Formula
  desc "Operate other phones, tablets and computers fast (CLI, HTTP and MCP server)"
  homepage "https://github.com/bamin0422/fast-device-use"
  version "0.2.0"
  license "MIT"

  bottle do
    root_url "https://github.com/bamin0422/fast-device-use/releases/download/v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1ad2627c9d98f824684eece7e21c6655ef5c4577df94e164b83e67ac416d806d"
    sha256 cellar: :any_skip_relocation, sequoia: "553cda8a99d9b201c0cdacc31c7241464e2e2df040531019eb7bc710cdc1cc92"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "93ec7b407aba922bd2db336d092bbe97f48ae4a12f978ffac41b2ba62d0be23f"
  end

  # native/bin 의 스트림·커서 도우미가 macOS 15.0 이상용으로 빌드된다.
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.2.0/fast-device-use-macos-arm64.tar.gz"
      sha256 "f05b933bb8bbd1749f5d2c009cc832fcff34cc900392ed1883808ddd5480ab90"
    end
    on_intel do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.2.0/fast-device-use-macos-x64.tar.gz"
      sha256 "ad44d26dcea9bdda7acd103fc8976c703f5f4872f94d71b8ae2b08ea82c655f7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.2.0/fast-device-use-linux-x64.tar.gz"
      sha256 "0c953100f1ecd8c8523d60aaba440c194ecd3e70f13d22d150871e9d7da1d415"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"fast-device-use"
  end

  def caveats
    <<~EOS
      On macOS, allow Screen Recording and Accessibility for your terminal on first run.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fast-device-use --version")
  end
end
