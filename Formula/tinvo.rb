class Tinvo < Formula
  desc "Keyboard-driven terminal digital audio workstation"
  homepage "https://github.com/IACBI/tinvo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IACBI/tinvo/releases/download/v0.33.0/tinvo-0.33.0-macos-universal.tar.gz"
      sha256 "5cc458dd28a9e722ec191fc89b0718d140506750318953eafe3967a453fcc88d"
    end
    on_intel do
      url "https://github.com/IACBI/tinvo/releases/download/v0.33.0/tinvo-0.33.0-macos-universal.tar.gz"
      sha256 "5cc458dd28a9e722ec191fc89b0718d140506750318953eafe3967a453fcc88d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IACBI/tinvo/releases/download/v0.33.0/tinvo-0.33.0-linux-arm64.tar.gz"
      sha256 "62d4374c434dc48785054afe3446616af445777fe5a748134deb7a4453bce724"
    end
    on_intel do
      url "https://github.com/IACBI/tinvo/releases/download/v0.33.0/tinvo-0.33.0-linux-x86_64.tar.gz"
      sha256 "9d49b132109f53c5f8f0cb0626743f3ac473755c548d63e8036d1fd7af8568eb"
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
