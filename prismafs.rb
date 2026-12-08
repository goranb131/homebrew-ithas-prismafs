class Prismafs < Formula
  desc "A lightweight, layered userspace filesystem inspired by Plan 9"
  homepage "http://ithas-site.com"
  url "https://github.com/goranb131/ITHAS-prismaFS/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "469b2f91e450be0ddf1120d813ae1276ce7aa55bc94ddb580ea10426a0984915"
  license "Apache-2.0"

  depends_on "libsodium"
  depends_on "ncurses"

  def install
    # macFUSE is in /usr/local, outside homebrew on Apple Silicon.
    # Homebrew compiler strips -I/usr/local/include & -L/usr/local/lib,
    # so using CPATH/LIBRARY_PATH 
    ENV.append_path "CPATH", "/usr/local/include"
    ENV.append_path "LIBRARY_PATH", "/usr/local/lib"

    system "make", "install", "BINDIR=#{bin}", "MANDIR=#{man1}"
    system "make", "install-tui", "BINDIR=#{bin}"
  end

  test do
    assert_predicate bin/"prismafs", :exist?, "prismafs binary not installed"
    assert_predicate bin/"prismafs-tui", :exist?, "prismafs-tui binary not installed"
    assert_predicate man1/"prismafs.1", :exist?, "prismafs man page not installed"
    # runs correctly and supports -v not --version
    system "#{bin}/prismafs", "-v"
    system "#{bin}/prismafs", "-h"
    system "#{bin}/prismafs-tui", "-h"
  end
end