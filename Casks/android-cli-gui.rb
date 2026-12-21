cask "android-cli-gui" do
  arch arm: "macos-arm64", intel: "macos-x86_64"

  version "0.1.6"
  sha256 arm:   "693257f4884cd0f14ff15e02034082481894da5cca5734c99a7127d0bd48e53c",
         intel: "3ee97263a20311972fa03ce505eda2ace7a08199084249247d02b37e35dbbfe4"

  url "https://github.com/RayhanHamada/android-cli-gui/releases/download/v#{version}/android-cli-gui-v#{version}-#{arch}.dmg"
  name "Android CLI GUI"
  desc "Unofficial GUI for the official Android CLI"
  homepage "https://github.com/RayhanHamada/android-cli-gui"

  depends_on cask: "android-cli"
  depends_on macos: :sequoia

  app "Android CLI GUI.app"

  uninstall quit: "io.github.rayhanhamada.android-cli-gui"

  zap trash: [
    "~/Library/Application Support/io.github.rayhanhamada.android-cli-gui",
    "~/Library/Caches/io.github.rayhanhamada.android-cli-gui",
    "~/Library/Saved Application State/io.github.rayhanhamada.android-cli-gui.savedState",
  ]

  caveats "If macOS blocks the first launch, open System Settings > Privacy & Security and choose Open Anyway."
end
