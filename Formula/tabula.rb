class Tabula < Formula
  desc "i3-style tiling window manager for macOS"
  homepage "https://github.com/MYAN-DEVELOPMENTS/tabula"
  url "https://github.com/MYAN-DEVELOPMENTS/tabula/releases/download/v0.1.5/Tabula-v0.1.5-macos-arm64.zip"
  sha256 "a15b373f3a6cc3d99937c8bf890265e171f4ac832287bdfda3dd7000abbe1048"
  revision 1

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    if (buildpath/"Tabula.app").directory?
      libexec.install "Tabula.app"
    else
      (libexec/"Tabula.app").install "Contents"
    end
    bin.mkpath
    launcher = bin/"tabula"
    launcher.write <<~SH
      #!/bin/sh
      exec "#{opt_libexec}/Tabula.app/Contents/MacOS/Tabula" "$@"
    SH
    launcher.chmod 0755
  end

  service do
    run [opt_libexec/"Tabula.app/Contents/MacOS/Tabula", "--service"]
    log_path var/"log/tabula.log"
    error_log_path var/"log/tabula.log"
  end

  def caveats
    <<~EOS
      Open #{opt_libexec}/Tabula.app and grant Accessibility, then quit
      Tabula from the menu bar. Start it at login using:
        brew services start tabula
    EOS
  end

  test do
    assert_match "10 output assignments", shell_output("#{bin}/tabula --check-config")
  end
end
