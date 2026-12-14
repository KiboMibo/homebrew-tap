# Glide.app from the KiboMibo/glide fork; bump version/sha256 per release.
cask "glide-kibo" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.19-kibo.1"
  sha256 arm:   "2016b23a2a83a6364b14182a7d6350d5c9381408123089a4b63d211f3c0b3239",
         intel: "a6a961f07c5b42a59c2a1362f44d2bdf9a0cb79bb38af1e45ca30240e98a9215"

  url "https://github.com/KiboMibo/glide/releases/download/v#{version}/Glide_#{version}_#{arch}.app.zip"
  name "Glide"
  desc "Tiling window manager (KiboMibo fork: scratchpads, desktop rules)"
  homepage "https://github.com/KiboMibo/glide"

  # Both install Glide.app.
  conflicts_with cask: "glide"

  app "Glide.app"
  binary "#{appdir}/Glide.app/Contents/MacOS/glide"

  # The app is ad-hoc signed, not notarized: without this Gatekeeper refuses
  # the first launch with "Apple could not verify...".
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Glide.app"]
  end

  uninstall quit: "org.glidewm.glide"

  zap trash: [
    "~/.config/glide",
    "~/.glide",
    "~/.glide.toml",
  ]
end
