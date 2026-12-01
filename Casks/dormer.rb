cask "dormer" do
  version "0.9.1,40"
  sha256 "228cd257577ac3d0682415ffff4330fb033b2bb55385ed28f48827ed8b54efbf"

  url "https://github.com/Zerdoxy741/dormer/releases/download/v#{version.csv.second}/Dormer-#{version.csv.first}.zip"
  name "Dormer"
  desc "Notch app for MacBooks: music, calendar, shelf, companion and more"
  homepage "https://dormernotch.com/"

  # Tag GitHub « v35 » = numéro de build, titre « Dormer 0.6.1 » = version affichée.
  # Toutes les publications : la « dernière » reste la passerelle, gardée pour les anciennes copies.
  livecheck do
    url :url
    strategy :github_releases do |json|
      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        build = release["tag_name"]&.delete_prefix("v")
        shown = release["name"]&.delete_prefix("Dormer ")&.strip
        next if shown.blank? || !build&.match?(/\A\d+\z/)

        "#{shown},#{build}"
      end
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Dormer/Dormer.app"

  zap trash: [
    "~/Library/Application Support/Dormer",
    "~/Library/Application Support/Notchy",
    "~/Library/Caches/local.notchy.app",
    "~/Library/Logs/Dormer",
    "~/Library/Preferences/local.notchy.app.plist",
  ]
end
