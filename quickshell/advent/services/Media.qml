// Date edited: 02/09/2026

pragma Singleton

import QtQuick
import QtQml.Models

import Quickshell
import Quickshell.Services.Mpris
import Quickshell.Hyprland


Singleton {
    id: root


    // =========================================================
    // PLAYERS
    // =========================================================

    readonly property var players:
        Mpris.players.values


    // =========================================================
    // CURRENT PLAYER
    // =========================================================

    property string selectedPlayerId: ""


    readonly property var player:
        selectedPlayerId === ""
        ? null
        : players.find(
            player =>
                player.dbusName
                === selectedPlayerId
        ) || null


    // =========================================================
    // STORED MEDIA
    // =========================================================

    property string storedTitle: ""
    property string storedArtist: ""
    property string storedAlbum: ""
    property string storedArtUrl: ""


    readonly property string title:
        storedTitle

    readonly property string artist:
        storedArtist

    readonly property string album:
        storedAlbum

    readonly property string artUrl:
        storedArtUrl


    readonly property bool available:
        player !== null


    readonly property bool playing:
        available
        && player.isPlaying


    // =========================================================
    // BROWSER STATE
    // =========================================================

    // Most recent browser title received from Hyprland.
    property string pendingBrowserTitle: ""


    // Window which currently owns the tracked browser media.
    property string selectedBrowserWindowAddress: ""


    // Page title corresponding to the currently tracked media.
    property string selectedBrowserPageTitle: ""


    // =========================================================
    // HYPRLAND
    // =========================================================

    readonly property string activeWindowTitle:
        Hyprland.activeToplevel
        ? String(
            Hyprland.activeToplevel.title
            || ""
        )
        : ""


    // =========================================================
    // PLAYER IDENTIFICATION
    // =========================================================

    function playerDescription(player) {
        if (!player)
            return "";


        return (
            (player.identity || "")
            + " "
            + (player.desktopEntry || "")
            + " "
            + (player.dbusName || "")
        )
            .toLowerCase();
    }


    function isBrowser(player) {
        const description =
            root.playerDescription(
                player
            );


        return (
            description.includes("firefox")
            || description.includes("zen")
            || description.includes("chromium")
            || description.includes("chrome")
            || description.includes("brave")
        );
    }


    function isSpotify(player) {
        return root
            .playerDescription(
                player
            )
            .includes(
                "spotify"
            );
    }


    function hasTrack(player) {
        if (!player)
            return false;


        return (
            String(
                player.trackTitle
                || ""
            )
                .trim()
            !== ""
        );
    }


    // =========================================================
    // WINDOW ADDRESS HELPERS
    // =========================================================

    function normalizeWindowAddress(address) {
        return String(
            address
            || ""
        )
            .toLowerCase()
            .replace(
                /^0x/,
                ""
            );
    }


    function activeWindowAddress() {
        if (!Hyprland.activeToplevel)
            return "";


        return root.normalizeWindowAddress(
            Hyprland.activeToplevel.address
        );
    }


    function isRelevantWindowAddress(address) {
        const eventAddress =
            root.normalizeWindowAddress(
                address
            );


        if (eventAddress === "")
            return false;


        // If browser media is already selected,
        // always accept events from that exact window.
        if (
            root.selectedBrowserWindowAddress !== ""
            && eventAddress
                === root.selectedBrowserWindowAddress
        ) {
            return true;
        }


        // Also accept events from the currently active
        // window.
        //
        // This is important when a new browser video was
        // clicked but the browser has not become the
        // selected MPRIS player yet.
        const activeAddress =
            root.activeWindowAddress();


        return (
            activeAddress !== ""
            && eventAddress === activeAddress
        );
    }


    // =========================================================
    // TITLE NORMALISATION
    // =========================================================

    function cleanBrowserTitle(title) {
        let cleaned =
            String(
                title
                || ""
            )
                .trim()
                .toLowerCase();


        // Remove common browser suffixes.
        cleaned = cleaned.replace(
            /\s+[—–-]\s+(mozilla firefox|firefox|zen browser|zen|chromium|google chrome|brave)$/i,
            ""
        );


        return cleaned.trim();
    }


    function comparableText(text) {
        return String(
            text
            || ""
        )
            .toLowerCase()

            // Convert punctuation into spaces so things such
            // as "Song: Name" and "Song - Name" can match.
            .replace(
                /[^\p{L}\p{N}]+/gu,
                " "
            )

            .replace(
                /\s+/g,
                " "
            )

            .trim();
    }


    // =========================================================
    // UNIVERSAL BROWSER MEDIA MATCHING
    // =========================================================

    function browserMediaMatchesTitle(
        player,
        pageTitle
    ) {
        if (!player)
            return false;


        const mediaTitle =
            root.comparableText(
                player.trackTitle
            );


        const browserTitle =
            root.comparableText(
                root.cleanBrowserTitle(
                    pageTitle
                )
            );


        if (
            mediaTitle === ""
            || browserTitle === ""
        ) {
            return false;
        }


        // -----------------------------------------------------
        // DIRECT MATCH
        // -----------------------------------------------------

        // Examples:
        //
        // media:
        // "Song Name"
        //
        // page:
        // "Song Name - Website"
        //
        // OR:
        //
        // media:
        // "Anime Name"
        //
        // page:
        // "Watch Anime Name Episode 9"
        if (
            browserTitle.includes(
                mediaTitle
            )
            || mediaTitle.includes(
                browserTitle
            )
        ) {
            return true;
        }


        // -----------------------------------------------------
        // PARTIAL WORD MATCH
        // -----------------------------------------------------

        const mediaWords =
            mediaTitle
                .split(/\s+/)
                .filter(
                    word =>
                        word.length >= 3
                );


        if (
            mediaWords.length === 0
        ) {
            return false;
        }


        let matchingWords = 0;


        for (
            let i = 0;
            i < mediaWords.length;
            i++
        ) {
            if (
                browserTitle.includes(
                    mediaWords[i]
                )
            ) {
                matchingWords++;
            }
        }


        const matchRatio =
            matchingWords
            / mediaWords.length;


        return (
            matchRatio >= 0.6
        );
    }


    // =========================================================
    // MEDIA STORAGE
    // =========================================================

    function storeTrack(player) {
        if (!player)
            return;


        storedTitle =
            player.trackTitle
            || "Unknown Title";


        storedArtist =
            player.trackArtist
            || "";


        storedAlbum =
            player.trackAlbum
            || "";


        storedArtUrl =
            player.trackArtUrl
            || "";
    }


    // =========================================================
    // SELECT PLAYER
    // =========================================================

    function selectPlayer(player) {
        if (!player)
            return;


        selectedPlayerId =
            player.dbusName;


        root.storeTrack(
            player
        );


        // -----------------------------------------------------
        // BROWSER
        // -----------------------------------------------------

        if (
            root.isBrowser(
                player
            )
        ) {
            if (
                Hyprland.activeToplevel
            ) {
                selectedBrowserWindowAddress =
                    root.normalizeWindowAddress(
                        Hyprland.activeToplevel.address
                    );


                selectedBrowserPageTitle =
                    root.cleanBrowserTitle(
                        Hyprland.activeToplevel.title
                    );


                pendingBrowserTitle =
                    String(
                        Hyprland.activeToplevel.title
                        || ""
                    );
            }


            return;
        }


        // -----------------------------------------------------
        // NON-BROWSER
        // -----------------------------------------------------

        selectedBrowserWindowAddress = "";
        selectedBrowserPageTitle = "";
        pendingBrowserTitle = "";
    }


    // =========================================================
    // CLEAR PLAYER
    // =========================================================

    function clearSelection() {
        selectedPlayerId = "";

        storedTitle = "";
        storedArtist = "";
        storedAlbum = "";
        storedArtUrl = "";

        pendingBrowserTitle = "";
        selectedBrowserWindowAddress = "";
        selectedBrowserPageTitle = "";
    }


    // =========================================================
    // SPOTIFY
    // =========================================================

    function trySelectSpotify(player) {
        if (
            root.selectedPlayerId !== ""
            || !root.isSpotify(
                player
            )
            || !root.hasTrack(
                player
            )
        ) {
            return false;
        }


        root.selectPlayer(
            player
        );


        return true;
    }


    function selectSpotifyFallback() {
        if (
            root.selectedPlayerId !== ""
        ) {
            return;
        }


        const spotifyPlayer =
            root.players.find(
                player =>
                    root.isSpotify(
                        player
                    )
                    && root.hasTrack(
                        player
                    )
            );


        if (
            spotifyPlayer
        ) {
            root.selectPlayer(
                spotifyPlayer
            );
        }
    }


    // =========================================================
    // UNIVERSAL BROWSER SELECTION
    // =========================================================

    function trySelectPlayingBrowser(
        player,
        pageTitle
    ) {
        if (!player)
            return false;


        if (
            !root.isBrowser(
                player
            )
        ) {
            return false;
        }


        if (!player.isPlaying)
            return false;


        if (
            !root.hasTrack(
                player
            )
        ) {
            return false;
        }


        const titleToCheck =
            pageTitle !== undefined
            && pageTitle !== ""
            ? String(
                pageTitle
            )
            : root.activeWindowTitle;


        // Do not trust browser MPRIS metadata unless the
        // media title also corresponds to the actual page.
        //
        // This prevents hover previews from taking over.
        if (
            !root.browserMediaMatchesTitle(
                player,
                titleToCheck
            )
        ) {
            return false;
        }


        root.selectPlayer(
            player
        );


        selectedBrowserPageTitle =
            root.cleanBrowserTitle(
                titleToCheck
            );


        pendingBrowserTitle =
            titleToCheck;


        return true;
    }


    // =========================================================
    // FIND MATCHING BROWSER PLAYER
    // =========================================================

    function selectMatchingPlayingBrowser(
        pageTitle
    ) {
        for (
            let i = 0;
            i < root.players.length;
            i++
        ) {
            const candidate =
                root.players[i];


            if (
                root.trySelectPlayingBrowser(
                    candidate,
                    pageTitle
                )
            ) {
                return true;
            }
        }


        return false;
    }


    // =========================================================
    // BROWSER TRACK SYNCHRONISATION
    // =========================================================

    function scheduleBrowserSync(player) {
        if (!player)
            return;


        if (
            root.selectedPlayerId
            !== player.dbusName
        ) {
            return;
        }


        if (
            !root.isBrowser(
                player
            )
        ) {
            return;
        }


        browserTrackSyncTimer.restart();
    }


    function syncSelectedBrowserTrack() {
        const currentPlayer =
            root.player;


        if (!currentPlayer)
            return;


        if (
            !root.isBrowser(
                currentPlayer
            )
        ) {
            return;
        }


        if (
            !root.hasTrack(
                currentPlayer
            )
        ) {
            return;
        }


        const pageTitle =
            root.pendingBrowserTitle !== ""
            ? root.pendingBrowserTitle
            : root.activeWindowTitle;


        // Do not overwrite stored metadata with something
        // such as a hover preview unless it matches the
        // actual browser page.
        if (
            !root.browserMediaMatchesTitle(
                currentPlayer,
                pageTitle
            )
        ) {
            return;
        }


        root.storeTrack(
            currentPlayer
        );


        selectedBrowserPageTitle =
            root.cleanBrowserTitle(
                pageTitle
            );
    }


    // =========================================================
    // UNIVERSAL BROWSER NAVIGATION CHECK
    // =========================================================

    function checkSelectedBrowserPage(
        pageTitle
    ) {
        const newPageTitle =
            root.cleanBrowserTitle(
                pageTitle
            );


        if (
            newPageTitle === ""
        ) {
            return;
        }


        // ---------------------------------------------------------
        // NEW PLAYING MEDIA
        // ---------------------------------------------------------

        // Maybe the user clicked another video/media item.
        //
        // Try to find a playing browser MPRIS player whose
        // media title matches the new page.
        if (
            root.selectMatchingPlayingBrowser(
                pageTitle
            )
        ) {
            selectedBrowserPageTitle =
                newPageTitle;

            return;
        }


        const currentPlayer =
            root.player;


        if (!currentPlayer)
            return;


        if (
            !root.isBrowser(
                currentPlayer
            )
        ) {
            return;
        }


        // ---------------------------------------------------------
        // CURRENT MEDIA IS STILL PLAYING
        // ---------------------------------------------------------

        // IMPORTANT:
        //
        // Switching browser tabs changes the browser window title,
        // even though the media from the previous tab may still
        // be playing.
        //
        // Therefore a title mismatch while the selected media is
        // still playing must NOT clear the player.
        if (
            currentPlayer.isPlaying
        ) {
            return;
        }


        // ---------------------------------------------------------
        // SAME PAGE
        // ---------------------------------------------------------

        if (
            newPageTitle
            === root.selectedBrowserPageTitle
        ) {
            return;
        }


        // ---------------------------------------------------------
        // PAUSED MEDIA STILL ON ITS PAGE
        // ---------------------------------------------------------

        // Pausing the media must not clear it.
        //
        // If the current page title still corresponds to the
        // paused media, keep it displayed.
        if (
            root.browserMediaMatchesTitle(
                currentPlayer,
                pageTitle
            )
        ) {
            selectedBrowserPageTitle =
                newPageTitle;

            return;
        }


        // ---------------------------------------------------------
        // LEFT MEDIA PAGE
        // ---------------------------------------------------------

        // At this point:
        //
        // 1. browser media is no longer playing
        // 2. browser title changed
        // 3. new page does not match the stored media
        //
        // Therefore consider the browser MPRIS entry stale.
        root.clearSelection();


        Qt.callLater(
            root.selectSpotifyFallback
        );
    }


    // =========================================================
    // NEW PLAYBACK
    // =========================================================

    function handlePlaying(player) {
        if (!player)
            return;


        // -----------------------------------------------------
        // BROWSER
        // -----------------------------------------------------

        if (
            root.isBrowser(
                player
            )
        ) {
            root.trySelectPlayingBrowser(
                player
            );

            return;
        }


        // -----------------------------------------------------
        // NATIVE PLAYER
        // -----------------------------------------------------

        root.selectPlayer(
            player
        );
    }


    // =========================================================
    // SELECTED METADATA REFRESH
    // =========================================================

    function refreshSelectedMetadata(player) {
        if (!player)
            return;


        if (
            root.selectedPlayerId
            !== player.dbusName
        ) {
            return;
        }


        if (
            root.isBrowser(
                player
            )
        ) {
            root.scheduleBrowserSync(
                player
            );

            return;
        }


        root.storeTrack(
            player
        );
    }


    // =========================================================
    // WATCH ALL MPRIS PLAYERS
    // =========================================================

    Instantiator {
        model:
            Mpris.players


        delegate: Connections {
            required property var modelData


            target:
                modelData


            // -------------------------------------------------
            // TITLE
            // -------------------------------------------------

            function onTrackTitleChanged() {
                // Browser/native media actively started or
                // changed while playing.
                if (
                    modelData.isPlaying
                ) {
                    root.handlePlaying(
                        modelData
                    );


                    // If it is already selected, also schedule
                    // a metadata verification.
                    if (
                        root.selectedPlayerId
                            === modelData.dbusName
                        && root.isBrowser(
                            modelData
                        )
                    ) {
                        root.scheduleBrowserSync(
                            modelData
                        );
                    }


                    return;
                }


                // Spotify may exist before all metadata has
                // been populated.
                if (
                    root.trySelectSpotify(
                        modelData
                    )
                ) {
                    return;
                }


                // If selected media changes while paused,
                // verify it rather than trusting it blindly.
                root.refreshSelectedMetadata(
                    modelData
                );
            }


            // -------------------------------------------------
            // ARTIST
            // -------------------------------------------------

            function onTrackArtistChanged() {
                root.refreshSelectedMetadata(
                    modelData
                );
            }


            // -------------------------------------------------
            // ALBUM
            // -------------------------------------------------

            function onTrackAlbumChanged() {
                root.refreshSelectedMetadata(
                    modelData
                );
            }


            // -------------------------------------------------
            // ARTWORK
            // -------------------------------------------------

            function onTrackArtUrlChanged() {
                root.refreshSelectedMetadata(
                    modelData
                );
            }


            // -------------------------------------------------
            // PLAYBACK STATE
            // -------------------------------------------------

            function onPlaybackStateChanged() {
                // Playing can select/take over.
                if (
                    modelData.isPlaying
                ) {
                    root.handlePlaying(
                        modelData
                    );
                }


                // IMPORTANT:
                //
                // We deliberately do NOTHING when playback
                // becomes paused.
                //
                // Pause must not clear browser media.
            }


            // -------------------------------------------------
            // WHOLE TRACK
            // -------------------------------------------------

            function onPostTrackChanged() {
                if (
                    modelData.isPlaying
                ) {
                    root.handlePlaying(
                        modelData
                    );


                    if (
                        root.selectedPlayerId
                            === modelData.dbusName
                        && root.isBrowser(
                            modelData
                        )
                    ) {
                        root.scheduleBrowserSync(
                            modelData
                        );
                    }


                    return;
                }


                if (
                    root.trySelectSpotify(
                        modelData
                    )
                ) {
                    return;
                }


                root.refreshSelectedMetadata(
                    modelData
                );
            }


            // -------------------------------------------------
            // PLAYER CREATED
            // -------------------------------------------------

            Component.onCompleted: {
                if (
                    modelData.isPlaying
                ) {
                    root.handlePlaying(
                        modelData
                    );

                    return;
                }


                if (
                    root.trySelectSpotify(
                        modelData
                    )
                ) {
                    return;
                }


                // Generic non-browser fallback.
                if (
                    root.selectedPlayerId === ""
                    && !root.isBrowser(
                        modelData
                    )
                    && root.hasTrack(
                        modelData
                    )
                ) {
                    root.selectPlayer(
                        modelData
                    );
                }
            }
        }
    }


    // =========================================================
    // PLAYER LIST CHANGES
    // =========================================================

    onPlayersChanged: {
        if (
            root.selectedPlayerId !== ""
        ) {
            const stillExists =
                players.some(
                    player =>
                        player.dbusName
                        === root.selectedPlayerId
                );


            if (!stillExists) {
                root.clearSelection();
            }
        }


        if (
            root.selectedPlayerId === ""
        ) {
            root.selectSpotifyFallback();
        }
    }


    // =========================================================
    // POSITION
    // =========================================================

    readonly property bool seekSupported:
        available
        && player.canSeek

    readonly property real position:
        available
        ? player.position
        : 0


    readonly property real length:
        available
        ? player.length
        : 0


    readonly property real progress:
        length > 0
        ? position / length
        : 0


    // =========================================================
    // VOLUME
    // =========================================================

    readonly property bool volumeSupported:
        available && player.volumeSupported


    readonly property real volume:
        volumeSupported
        ? player.volume
        : 0


    readonly property int volumePercent:
        Math.round(
            volume * 100
        )

    readonly property double volumeIncrement: 0.05

    // =========================================================
    // CONTROLS
    // =========================================================

    function seekForward() {
        if (!seekSupported)
            return;

        player.seek(5);
    }


    function seekBackward() {
        if (!seekSupported)
            return;

        player.seek(-5);
    }

    function scrollUpAudio() {
        if (root.isBrowser(player)) {
            seekForward()
        }

        setVolume(volume + volumeIncrement)
    }

    function scrollDownAudio() {
        if (root.isBrowser(player)) {
            seekBackward();
        }
        else {
            setVolume(volume - volumeIncrement)
        }
        
    }

    function togglePlaying() {
        if (
            available
            && player.canTogglePlaying
        ) {
            player.togglePlaying();
        }
    }


    function next() {
        if (
            available
            && player.canGoNext
        ) {
            player.next();
        }
    }

    function previous() {
        if (
            available
            && player.canGoPrevious
        ) {
            player.previous();
        }
    }


    function setVolume(value) {
        if (!volumeSupported)
            return;

        if (root.isBrowser(player)) {

        }
        else {
            player.volume = Math.max(0, Math.min(1, value));
        }

    }


    // =========================================================
    // POSITION UPDATE TIMER
    // =========================================================

    Timer {
        interval:
            1000


        repeat:
            true


        running:
            root.available
            && root.playing
            && root.player.positionSupported


        onTriggered:
            root.player.positionChanged()
    }


    // =========================================================
    // BROWSER NAVIGATION TIMER
    // =========================================================

    Timer {
        id: browserPageCheckTimer


        // Give the browser/MPRIS a little time to update
        // after its actual page title changes.
        interval:
            250


        repeat:
            false


        onTriggered: {
            if (
                root.pendingBrowserTitle === ""
            ) {
                return;
            }


            root.checkSelectedBrowserPage(
                root.pendingBrowserTitle
            );
        }
    }


    // =========================================================
    // BROWSER METADATA TIMER
    // =========================================================

    Timer {
        id: browserTrackSyncTimer


        interval:
            150


        repeat:
            false


        onTriggered:
            root.syncSelectedBrowserTrack()
    }


    // =========================================================
    // HYPRLAND WINDOW TITLE EVENTS
    // =========================================================

    Connections {
        target:
            Hyprland


        function onRawEvent(event) {
            if (
                event.name
                !== "windowtitlev2"
            ) {
                return;
            }


            const values =
                event.parse(2);


            if (
                values.length < 2
            ) {
                return;
            }


            const windowAddress =
                root.normalizeWindowAddress(
                    values[0]
                );


            const newTitle =
                String(
                    values[1]
                );


            // Ignore title changes belonging to unrelated
            // windows.
            //
            // Accept either:
            //
            // 1. the window currently owning selected browser
            //    media, or
            //
            // 2. the currently active window, which allows a
            //    newly clicked browser video to be detected
            //    before it has become selected.
            if (
                !root.isRelevantWindowAddress(
                    windowAddress
                )
            ) {
                return;
            }


            // Uncomment these while debugging:
            //
            // console.log(
            //     "[Media] window address:",
            //     windowAddress
            // );
            //
            // console.log(
            //     "[Media] new browser title:",
            //     newTitle
            // );

            root.pendingBrowserTitle =
                newTitle;


            browserPageCheckTimer.restart();
        }
    }
}