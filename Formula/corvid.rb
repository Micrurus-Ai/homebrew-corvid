class Corvid < Formula
  desc "General-purpose programming language for AI-native software"
  homepage "https://github.com/Micrurus-Ai/Corvid-lang"
  version "0.2.6-beta.3"
  license any_of: ["MIT", "Apache-2.0"]

  # NOTE: sha256 placeholders below are filled in automatically by the
  # publish-managers.yml workflow in Micrurus-Ai/Corvid-lang on every
  # release. Do not hand-edit unless cutting a release manually.

  on_macos do
    on_arm do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-aarch64-apple-darwin.tar.gz"
      sha256 "9f68950a3710a48f7a9916f463e5d971990ed41b774ccf862f208ccba933ff5a"
    end
    on_intel do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-x86_64-apple-darwin.tar.gz"
      sha256 "6902739ed96198d0f49f2d22a691e4399642b92c2562d6ca9a735c13c16c70af"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78f231ae3f5507f2d2497c4ed671789d13013af25f6aaa6f0e0fdacd2fa6e4c6"
    end
  end

  def install
    bin.install "bin/corvid"
    # Place stdlib next to bin/ so `corvid new` can vendor it via the
    # find_std_source `<exe-dir>/../std` resolution path. current_exe on
    # macOS/Linux canonicalizes Homebrew's bin/ symlink, so this layout
    # is what the resolver actually sees at runtime.
    prefix.install "std" if File.directory?("std")
  end

  test do
    assert_match(/corvid/i, shell_output("#{bin}/corvid --help"))
  end
end
