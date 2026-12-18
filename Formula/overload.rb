class Overload < Formula
  desc "macOS terminal tool to find and kill resource-hungry processes fast"
  homepage "https://github.com/latreon/overload"
  license "MIT"

  head do
    url "https://github.com/latreon/overload.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/latreon/overload/releases/download/v0.6.0/overload-aarch64-apple-darwin.tar.gz"
      sha256 "6d9cb2c0a32312129901d8bf65b494912dba2f6631b9869cf5ff900aec854927"
    end
    on_intel do
      url "https://github.com/latreon/overload/releases/download/v0.6.0/overload-x86_64-apple-darwin.tar.gz"
      sha256 "8c84df233f24fdfc23885e8cb687f7fadb01b163a348a595da313cef9e2ceb92"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "overload"
    end
  end

  test do
    assert_match "overload", shell_output("#{bin}/overload --help")
  end
end
