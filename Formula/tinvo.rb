class Tinvo < Formula
  desc "Keyboard-driven terminal digital audio workstation"
  homepage "https://github.com/IACBI/tinvo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IACBI/tinvo/releases/download/v0.33.1/tinvo-0.33.1-macos-universal.tar.gz"
      sha256 "73c50409cb567aeba7860af5c20933a312d141dbbe5a1fc0eb111f01e86b2a48"
    end
    on_intel do
      url "https://github.com/IACBI/tinvo/releases/download/v0.33.1/tinvo-0.33.1-macos-universal.tar.gz"
      sha256 "73c50409cb567aeba7860af5c20933a312d141dbbe5a1fc0eb111f01e86b2a48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IACBI/tinvo/releases/download/v0.33.1/tinvo-0.33.1-linux-arm64.tar.gz"
      sha256 "7b62ba565807ec1d4126323e38d0b1bd6bebdef5f60ecc4b33dd9bfcdc7c74e8"
    end
    on_intel do
      url "https://github.com/IACBI/tinvo/releases/download/v0.33.1/tinvo-0.33.1-linux-x86_64.tar.gz"
      sha256 "eaf424684afa7f21b9cabcb1a23826a51e352cacbdaf98a18d96bdcc06b14fb5"
    end
  end

  def install
    bin.install "tinvo"
    pkgshare.install "examples"
  end

  def caveats
    on_linux do
      <<~EOS
        TINVO plays through the system's ALSA library, which desktop
        distributions already have. If it is missing, install libasound2
        (libasound2t64 on newer Debian and Ubuntu) or alsa-lib (Fedora, Arch).
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tinvo --version")
    system bin/"tinvo", "demo", "demo.tvo"
    system bin/"tinvo", "render", "demo.tvo", "demo.wav", "--loops", "1"
    assert_path_exists testpath/"demo.wav"
  end
end
