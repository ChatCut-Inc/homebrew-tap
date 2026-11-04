cask "chatcut" do
  version "0.9.1"

  on_arm do
    sha256 "587faa904d02ea5832d6f7e6f75f68beb7db71432cf5d58c29973752e3445aa4"

    url "https://api.chatcut.io/desktop/update/global/ChatCut-#{version}-arm64-candidate-41623966093-1.dmg"
  end
  on_intel do
    sha256 "c6abca058c1108e23ab2746f87c1fb79e57ac5c8b14236d2ef9fc0d39a5f4d9c"

    url "https://api.chatcut.io/desktop/update/global/ChatCut-#{version}-x64-candidate-41623966093-1.dmg"
  end

  name "ChatCut"
  desc "AI-powered video editor"
  homepage "https://chatcut.io/"

  livecheck do
    url "https://api.chatcut.io/desktop/update/global/latest-mac.yml"
    regex(/^version:\s*["']?(\d+\.\d+\.\d+)/i)
  end

  auto_updates true
  depends_on macos: :ventura

  app "ChatCut.app"

  # Preserve Application Support: it contains local projects and user data.
  zap trash: [
    "~/Library/Caches/io.chatcut.desktop",
    "~/Library/Logs/ChatCut",
    "~/Library/Saved Application State/io.chatcut.desktop.savedState",
  ]
end
