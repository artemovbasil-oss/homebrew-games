class KickflipSource < Formula
  desc "Action runner starring a skateboarding crocodile"
  homepage "https://github.com/artemovbasil-oss/homebrew-games/"
  url "https://github.com/artemovbasil-oss/homebrew-games/releases/download/kickflip-392/Kickflip-Source-392.tar.gz"
  version "1.0.2.392"
  sha256 "79c04cd1dd3ef3fb1f615b637191246807affe125079f01fc12a52ca70bdff99"

  depends_on macos: :sonoma

  def install
    app = libexec/"Kickflip.app"
    contents = app/"Contents"
    (contents/"MacOS").mkpath
    contents.install "Info.plist", "Resources"

    arch = Hardware::CPU.arm? ? "arm64" : "x86_64"
    system "/usr/bin/xcrun", "--sdk", "macosx", "swiftc",
           "-parse-as-library", "-target", "#{arch}-apple-macos14", "-O",
           "-module-cache-path", buildpath/"ModuleCache",
           "App.swift", "LaunchMeter.swift", "RunMusic.swift",
           "-o", contents/"MacOS/Kickflip"
    system "/usr/bin/codesign", "--force", "--sign", "-", "--timestamp=none", app
    system "/usr/bin/codesign", "--verify", "--strict", "--deep", app

    (bin/"kickflip").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/Kickflip.app"
    SH
  end

  def caveats
    <<~EOS
      Run kickflip to play. You can keep the running app in the Dock.
      Quit Kickflip before upgrading or switching between the formula and the cask.
    EOS
  end

  test do
    app = libexec/"Kickflip.app"
    assert_path_exists app/"Contents/Resources/Kickflip/runner.html"
    assert_predicate app/"Contents/MacOS/Kickflip", :executable?
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
    assert_equal "392", shell_output("/usr/bin/plutil -extract CFBundleVersion raw '#{app}/Contents/Info.plist'").strip
  end
end
