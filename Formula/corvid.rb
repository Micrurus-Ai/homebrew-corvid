class Corvid < Formula
  desc "General-purpose programming language for AI-native software"
  homepage "https://github.com/Micrurus-Ai/Corvid-lang"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  # NOTE: sha256 placeholders below are filled in automatically by the
  # publish-managers.yml workflow in Micrurus-Ai/Corvid-lang on every
  # release. Do not hand-edit unless cutting a release manually.

  on_macos do
    on_arm do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-aarch64-apple-darwin.tar.gz"
      sha256 "c8a0bee9248a472f879ddd1f1b0fb7eb77cbb3c37b62cd6a849859acdee13e80"
    end
    on_intel do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-x86_64-apple-darwin.tar.gz"
      sha256 "2cdff56497dc2261b3bafb70e4541a21dcad4f93f2d5d59946e4a9ed61178cdc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e83694711f5224cacbf9a810a21cbe4650e5bbd7c16b893a0765a65b1348a7e8"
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
