# Steamworks API coverage

This list comes from Steamworks SDK 1.65 `public/steam/steam_api.json`.
Each current interface method is marked implemented when this module binds it.
The Added column is the steamworks-v version that first shipped the binding.

Implemented methods: **831 / 831**.

| Interface                                                                         | File                                                            | Implemented | Added |
| --------------------------------------------------------------------------------- | --------------------------------------------------------------- | ----------- | ----- |
| [ISteamClient](#isteamclient)                                                     | `src/client.v`                                                  | 33 / 33     | 0.1.0 |
| [ISteamUser](#isteamuser)                                                         | `src/user.v`, `src/steam.v`                                     | 31 / 31     | 0.1.0 |
| [ISteamFriends](#isteamfriends)                                                   | `src/friends.v`, `src/steam.v`                                  | 77 / 77     | 0.1.0 |
| [ISteamUtils](#isteamutils)                                                       | `src/utils.v`                                                   | 39 / 39     | 0.1.0 |
| [ISteamMatchmaking](#isteammatchmaking)                                           | `src/matchmaking.v`                                             | 38 / 38     | 0.1.0 |
| [ISteamMatchmakingServerListResponse](#isteammatchmakingserverlistresponse)       | `src/matchmaking_servers.v`, `src/bridge/matchmaking_servers.c` | 3 / 3       | 0.1.0 |
| [ISteamMatchmakingPingResponse](#isteammatchmakingpingresponse)                   | `src/matchmaking_servers.v`, `src/bridge/matchmaking_servers.c` | 2 / 2       | 0.1.0 |
| [ISteamMatchmakingPlayersResponse](#isteammatchmakingplayersresponse)             | `src/matchmaking_servers.v`, `src/bridge/matchmaking_servers.c` | 3 / 3       | 0.1.0 |
| [ISteamMatchmakingRulesResponse](#isteammatchmakingrulesresponse)                 | `src/matchmaking_servers.v`, `src/bridge/matchmaking_servers.c` | 3 / 3       | 0.1.0 |
| [ISteamMatchmakingServerFriendsResponse](#isteammatchmakingserverfriendsresponse) | `src/matchmaking_servers.v`, `src/bridge/matchmaking_servers.c` | 3 / 3       | 0.1.0 |
| [ISteamMatchmakingServers](#isteammatchmakingservers)                             | `src/matchmaking_servers.v`                                     | 18 / 18     | 0.1.0 |
| [ISteamParties](#isteamparties)                                                   | `src/parties.v`                                                 | 12 / 12     | 0.1.0 |
| [ISteamRemoteStorage](#isteamremotestorage)                                       | `src/remote_storage.v`                                          | 35 / 35     | 0.1.0 |
| [ISteamUserStats](#isteamuserstats)                                               | `src/stats.v`, `src/achievements.v`, `src/leaderboards.v`       | 44 / 44     | 0.1.0 |
| [ISteamApps](#isteamapps)                                                         | `src/apps.v`                                                    | 33 / 33     | 0.1.0 |
| [ISteamScreenshots](#isteamscreenshots)                                           | `src/screenshots.v`                                             | 9 / 9       | 0.1.0 |
| [ISteamMusic](#isteammusic)                                                       | `src/music.v`                                                   | 9 / 9       | 0.1.0 |
| [ISteamHTTP](#isteamhttp)                                                         | `src/http.v`                                                    | 25 / 25     | 0.1.0 |
| [ISteamInput](#isteaminput)                                                       | `src/input.v`                                                   | 48 / 48     | 0.1.0 |
| [ISteamUGC](#isteamugc)                                                           | `src/ugc.v`                                                     | 98 / 98     | 0.1.0 |
| [ISteamHTMLSurface](#isteamhtmlsurface)                                           | `src/html_surface.v`                                            | 37 / 37     | 0.1.0 |
| [ISteamInventory](#isteaminventory)                                               | `src/inventory.v`                                               | 38 / 38     | 0.1.0 |
| [ISteamTimeline](#isteamtimeline)                                                 | `src/timeline.v`                                                | 18 / 18     | 0.1.0 |
| [ISteamVideo](#isteamvideo)                                                       | `src/video.v`                                                   | 4 / 4       | 0.1.0 |
| [ISteamParentalSettings](#isteamparentalsettings)                                 | `src/parental.v`                                                | 6 / 6       | 0.1.0 |
| [ISteamRemotePlay](#isteamremoteplay)                                             | `src/remote_play.v`                                             | 20 / 20     | 0.1.0 |
| [ISteamNetworkingMessages](#isteamnetworkingmessages)                             | `src/networking_messages.v`                                     | 6 / 6       | 0.1.0 |
| [ISteamNetworkingSockets](#isteamnetworkingsockets)                               | `src/networking_sockets.v`                                      | 47 / 47     | 0.1.0 |
| [ISteamNetworkingUtils](#isteamnetworkingutils)                                   | `src/networking_utils.v`                                        | 41 / 41     | 0.1.0 |
| [ISteamGameServer](#isteamgameserver)                                             | `src/game_server.v`                                             | 37 / 37     | 0.1.0 |
| [ISteamGameServerStats](#isteamgameserverstats)                                   | `src/game_server_stats.v`                                       | 10 / 10     | 0.1.0 |
| [ISteamNetworkingFakeUDPPort](#isteamnetworkingfakeudpport)                       | `src/networking_fake_udp.v`                                     | 4 / 4       | 0.1.0 |

## ISteamClient

File: `src/client.v`

| Method                        | Implemented | Added |
| ----------------------------- | ----------- | ----- |
| `CreateSteamPipe`             | yes         | 0.1.0 |
| `BReleaseSteamPipe`           | yes         | 0.1.0 |
| `ConnectToGlobalUser`         | yes         | 0.1.0 |
| `CreateLocalUser`             | yes         | 0.1.0 |
| `ReleaseUser`                 | yes         | 0.1.0 |
| `GetISteamUser`               | yes         | 0.1.0 |
| `GetISteamGameServer`         | yes         | 0.1.0 |
| `SetLocalIPBinding`           | yes         | 0.1.0 |
| `GetISteamFriends`            | yes         | 0.1.0 |
| `GetISteamUtils`              | yes         | 0.1.0 |
| `GetISteamMatchmaking`        | yes         | 0.1.0 |
| `GetISteamMatchmakingServers` | yes         | 0.1.0 |
| `GetISteamGenericInterface`   | yes         | 0.1.0 |
| `GetISteamUserStats`          | yes         | 0.1.0 |
| `GetISteamGameServerStats`    | yes         | 0.1.0 |
| `GetISteamApps`               | yes         | 0.1.0 |
| `GetISteamNetworking`         | yes         | 0.1.0 |
| `GetISteamRemoteStorage`      | yes         | 0.1.0 |
| `GetISteamScreenshots`        | yes         | 0.1.0 |
| `GetIPCCallCount`             | yes         | 0.1.0 |
| `SetWarningMessageHook`       | yes         | 0.1.0 |
| `BShutdownIfAllPipesClosed`   | yes         | 0.1.0 |
| `GetISteamHTTP`               | yes         | 0.1.0 |
| `GetISteamController`         | yes         | 0.1.0 |
| `GetISteamUGC`                | yes         | 0.1.0 |
| `GetISteamMusic`              | yes         | 0.1.0 |
| `GetISteamHTMLSurface`        | yes         | 0.1.0 |
| `GetISteamInventory`          | yes         | 0.1.0 |
| `GetISteamVideo`              | yes         | 0.1.0 |
| `GetISteamParentalSettings`   | yes         | 0.1.0 |
| `GetISteamInput`              | yes         | 0.1.0 |
| `GetISteamParties`            | yes         | 0.1.0 |
| `GetISteamRemotePlay`         | yes         | 0.1.0 |

## ISteamUser

File: `src/user.v`, `src/steam.v`

| Method                           | Implemented | Added |
| -------------------------------- | ----------- | ----- |
| `GetHSteamUser`                  | yes         | 0.1.0 |
| `BLoggedOn`                      | yes         | 0.1.0 |
| `GetSteamID`                     | yes         | 0.1.0 |
| `TrackAppUsageEvent`             | yes         | 0.1.0 |
| `GetUserDataFolder`              | yes         | 0.1.0 |
| `StartVoiceRecording`            | yes         | 0.1.0 |
| `StopVoiceRecording`             | yes         | 0.1.0 |
| `GetAvailableVoice`              | yes         | 0.1.0 |
| `GetVoice`                       | yes         | 0.1.0 |
| `DecompressVoice`                | yes         | 0.1.0 |
| `GetVoiceOptimalSampleRate`      | yes         | 0.1.0 |
| `GetAuthSessionTicket`           | yes         | 0.1.0 |
| `GetAuthTicketForWebApi`         | yes         | 0.1.0 |
| `BeginAuthSession`               | yes         | 0.1.0 |
| `EndAuthSession`                 | yes         | 0.1.0 |
| `CancelAuthTicket`               | yes         | 0.1.0 |
| `UserHasLicenseForApp`           | yes         | 0.1.0 |
| `BIsBehindNAT`                   | yes         | 0.1.0 |
| `AdvertiseGame`                  | yes         | 0.1.0 |
| `RequestEncryptedAppTicket`      | yes         | 0.1.0 |
| `GetEncryptedAppTicket`          | yes         | 0.1.0 |
| `GetGameBadgeLevel`              | yes         | 0.1.0 |
| `GetPlayerSteamLevel`            | yes         | 0.1.0 |
| `RequestStoreAuthURL`            | yes         | 0.1.0 |
| `BIsPhoneVerified`               | yes         | 0.1.0 |
| `BIsTwoFactorEnabled`            | yes         | 0.1.0 |
| `BIsPhoneIdentifying`            | yes         | 0.1.0 |
| `BIsPhoneRequiringVerification`  | yes         | 0.1.0 |
| `GetMarketEligibility`           | yes         | 0.1.0 |
| `GetDurationControl`             | yes         | 0.1.0 |
| `BSetDurationControlOnlineState` | yes         | 0.1.0 |

## ISteamFriends

File: `src/friends.v`, `src/steam.v`

| Method                                              | Implemented | Added |
| --------------------------------------------------- | ----------- | ----- |
| `GetPersonaName`                                    | yes         | 0.1.0 |
| `GetPersonaState`                                   | yes         | 0.1.0 |
| `GetFriendCount`                                    | yes         | 0.1.0 |
| `GetFriendByIndex`                                  | yes         | 0.1.0 |
| `GetFriendRelationship`                             | yes         | 0.1.0 |
| `GetFriendPersonaState`                             | yes         | 0.1.0 |
| `GetFriendPersonaName`                              | yes         | 0.1.0 |
| `GetFriendGamePlayed`                               | yes         | 0.1.0 |
| `GetFriendPersonaNameHistory`                       | yes         | 0.1.0 |
| `GetFriendSteamLevel`                               | yes         | 0.1.0 |
| `GetFriendsGroupCount`                              | yes         | 0.1.0 |
| `GetFriendsGroupIDByIndex`                          | yes         | 0.1.0 |
| `GetFriendsGroupName`                               | yes         | 0.1.0 |
| `GetFriendsGroupMembersCount`                       | yes         | 0.1.0 |
| `GetFriendsGroupMembersList`                        | yes         | 0.1.0 |
| `HasFriend`                                         | yes         | 0.1.0 |
| `GetClanCount`                                      | yes         | 0.1.0 |
| `GetClanByIndex`                                    | yes         | 0.1.0 |
| `GetClanName`                                       | yes         | 0.1.0 |
| `GetClanTag`                                        | yes         | 0.1.0 |
| `GetClanActivityCounts`                             | yes         | 0.1.0 |
| `DownloadClanActivityCounts`                        | yes         | 0.1.0 |
| `GetFriendCountFromSource`                          | yes         | 0.1.0 |
| `GetFriendFromSourceByIndex`                        | yes         | 0.1.0 |
| `IsUserInSource`                                    | yes         | 0.1.0 |
| `SetInGameVoiceSpeaking`                            | yes         | 0.1.0 |
| `ActivateGameOverlay`                               | yes         | 0.1.0 |
| `ActivateGameOverlayToUser`                         | yes         | 0.1.0 |
| `ActivateGameOverlayToWebPage`                      | yes         | 0.1.0 |
| `ActivateGameOverlayToStore`                        | yes         | 0.1.0 |
| `SetPlayedWith`                                     | yes         | 0.1.0 |
| `ActivateGameOverlayInviteDialog`                   | yes         | 0.1.0 |
| `GetSmallFriendAvatar`                              | yes         | 0.1.0 |
| `GetMediumFriendAvatar`                             | yes         | 0.1.0 |
| `GetLargeFriendAvatar`                              | yes         | 0.1.0 |
| `RequestUserInformation`                            | yes         | 0.1.0 |
| `RequestClanOfficerList`                            | yes         | 0.1.0 |
| `GetClanOwner`                                      | yes         | 0.1.0 |
| `GetClanOfficerCount`                               | yes         | 0.1.0 |
| `GetClanOfficerByIndex`                             | yes         | 0.1.0 |
| `SetRichPresence`                                   | yes         | 0.1.0 |
| `ClearRichPresence`                                 | yes         | 0.1.0 |
| `GetFriendRichPresence`                             | yes         | 0.1.0 |
| `GetFriendRichPresenceKeyCount`                     | yes         | 0.1.0 |
| `GetFriendRichPresenceKeyByIndex`                   | yes         | 0.1.0 |
| `RequestFriendRichPresence`                         | yes         | 0.1.0 |
| `InviteUserToGame`                                  | yes         | 0.1.0 |
| `GetCoplayFriendCount`                              | yes         | 0.1.0 |
| `GetCoplayFriend`                                   | yes         | 0.1.0 |
| `GetFriendCoplayTime`                               | yes         | 0.1.0 |
| `GetFriendCoplayGame`                               | yes         | 0.1.0 |
| `JoinClanChatRoom`                                  | yes         | 0.1.0 |
| `LeaveClanChatRoom`                                 | yes         | 0.1.0 |
| `GetClanChatMemberCount`                            | yes         | 0.1.0 |
| `GetChatMemberByIndex`                              | yes         | 0.1.0 |
| `SendClanChatMessage`                               | yes         | 0.1.0 |
| `GetClanChatMessage`                                | yes         | 0.1.0 |
| `IsClanChatAdmin`                                   | yes         | 0.1.0 |
| `IsClanChatWindowOpenInSteam`                       | yes         | 0.1.0 |
| `OpenClanChatWindowInSteam`                         | yes         | 0.1.0 |
| `CloseClanChatWindowInSteam`                        | yes         | 0.1.0 |
| `SetListenForFriendsMessages`                       | yes         | 0.1.0 |
| `ReplyToFriendMessage`                              | yes         | 0.1.0 |
| `GetFriendMessage`                                  | yes         | 0.1.0 |
| `GetFollowerCount`                                  | yes         | 0.1.0 |
| `IsFollowing`                                       | yes         | 0.1.0 |
| `EnumerateFollowingList`                            | yes         | 0.1.0 |
| `IsClanPublic`                                      | yes         | 0.1.0 |
| `IsClanOfficialGameGroup`                           | yes         | 0.1.0 |
| `GetNumChatsWithUnreadPriorityMessages`             | yes         | 0.1.0 |
| `ActivateGameOverlayRemotePlayTogetherInviteDialog` | yes         | 0.1.0 |
| `RegisterProtocolInOverlayBrowser`                  | yes         | 0.1.0 |
| `ActivateGameOverlayInviteDialogConnectString`      | yes         | 0.1.0 |
| `RequestEquippedProfileItems`                       | yes         | 0.1.0 |
| `BHasEquippedProfileItem`                           | yes         | 0.1.0 |
| `GetProfileItemPropertyString`                      | yes         | 0.1.0 |
| `GetProfileItemPropertyUint`                        | yes         | 0.1.0 |

## ISteamUtils

File: `src/utils.v`

| Method                            | Implemented | Added |
| --------------------------------- | ----------- | ----- |
| `GetSecondsSinceAppActive`        | yes         | 0.1.0 |
| `GetSecondsSinceComputerActive`   | yes         | 0.1.0 |
| `GetConnectedUniverse`            | yes         | 0.1.0 |
| `GetServerRealTime`               | yes         | 0.1.0 |
| `GetIPCountry`                    | yes         | 0.1.0 |
| `GetImageSize`                    | yes         | 0.1.0 |
| `GetImageRGBA`                    | yes         | 0.1.0 |
| `GetCurrentBatteryPower`          | yes         | 0.1.0 |
| `GetAppID`                        | yes         | 0.1.0 |
| `SetOverlayNotificationPosition`  | yes         | 0.1.0 |
| `IsAPICallCompleted`              | yes         | 0.1.0 |
| `GetAPICallFailureReason`         | yes         | 0.1.0 |
| `GetAPICallResult`                | yes         | 0.1.0 |
| `GetIPCCallCount`                 | yes         | 0.1.0 |
| `SetWarningMessageHook`           | yes         | 0.1.0 |
| `IsOverlayEnabled`                | yes         | 0.1.0 |
| `BOverlayNeedsPresent`            | yes         | 0.1.0 |
| `CheckFileSignature`              | yes         | 0.1.0 |
| `ShowGamepadTextInput`            | yes         | 0.1.0 |
| `GetEnteredGamepadTextLength`     | yes         | 0.1.0 |
| `GetEnteredGamepadTextInput`      | yes         | 0.1.0 |
| `GetSteamUILanguage`              | yes         | 0.1.0 |
| `IsSteamRunningInVR`              | yes         | 0.1.0 |
| `SetOverlayNotificationInset`     | yes         | 0.1.0 |
| `IsSteamInBigPictureMode`         | yes         | 0.1.0 |
| `StartVRDashboard`                | yes         | 0.1.0 |
| `IsVRHeadsetStreamingEnabled`     | yes         | 0.1.0 |
| `SetVRHeadsetStreamingEnabled`    | yes         | 0.1.0 |
| `IsSteamChinaLauncher`            | yes         | 0.1.0 |
| `InitFilterText`                  | yes         | 0.1.0 |
| `FilterText`                      | yes         | 0.1.0 |
| `GetIPv6ConnectivityState`        | yes         | 0.1.0 |
| `ShowFloatingGamepadTextInput`    | yes         | 0.1.0 |
| `SetGameLauncherMode`             | yes         | 0.1.0 |
| `DismissFloatingGamepadTextInput` | yes         | 0.1.0 |
| `DismissGamepadTextInput`         | yes         | 0.1.0 |
| `IsRunningOnSteamHardware`        | yes         | 0.1.0 |
| `GetSteamHardwareDefaultConfig`   | yes         | 0.1.0 |
| `IsRunningUnderProton`            | yes         | 0.1.0 |

## ISteamMatchmaking

File: `src/matchmaking.v`

| Method                                       | Implemented | Added |
| -------------------------------------------- | ----------- | ----- |
| `GetFavoriteGameCount`                       | yes         | 0.1.0 |
| `GetFavoriteGame`                            | yes         | 0.1.0 |
| `AddFavoriteGame`                            | yes         | 0.1.0 |
| `RemoveFavoriteGame`                         | yes         | 0.1.0 |
| `RequestLobbyList`                           | yes         | 0.1.0 |
| `AddRequestLobbyListStringFilter`            | yes         | 0.1.0 |
| `AddRequestLobbyListNumericalFilter`         | yes         | 0.1.0 |
| `AddRequestLobbyListNearValueFilter`         | yes         | 0.1.0 |
| `AddRequestLobbyListFilterSlotsAvailable`    | yes         | 0.1.0 |
| `AddRequestLobbyListDistanceFilter`          | yes         | 0.1.0 |
| `AddRequestLobbyListResultCountFilter`       | yes         | 0.1.0 |
| `AddRequestLobbyListCompatibleMembersFilter` | yes         | 0.1.0 |
| `GetLobbyByIndex`                            | yes         | 0.1.0 |
| `CreateLobby`                                | yes         | 0.1.0 |
| `JoinLobby`                                  | yes         | 0.1.0 |
| `LeaveLobby`                                 | yes         | 0.1.0 |
| `InviteUserToLobby`                          | yes         | 0.1.0 |
| `GetNumLobbyMembers`                         | yes         | 0.1.0 |
| `GetLobbyMemberByIndex`                      | yes         | 0.1.0 |
| `GetLobbyData`                               | yes         | 0.1.0 |
| `SetLobbyData`                               | yes         | 0.1.0 |
| `GetLobbyDataCount`                          | yes         | 0.1.0 |
| `GetLobbyDataByIndex`                        | yes         | 0.1.0 |
| `DeleteLobbyData`                            | yes         | 0.1.0 |
| `GetLobbyMemberData`                         | yes         | 0.1.0 |
| `SetLobbyMemberData`                         | yes         | 0.1.0 |
| `SendLobbyChatMsg`                           | yes         | 0.1.0 |
| `GetLobbyChatEntry`                          | yes         | 0.1.0 |
| `RequestLobbyData`                           | yes         | 0.1.0 |
| `SetLobbyGameServer`                         | yes         | 0.1.0 |
| `GetLobbyGameServer`                         | yes         | 0.1.0 |
| `SetLobbyMemberLimit`                        | yes         | 0.1.0 |
| `GetLobbyMemberLimit`                        | yes         | 0.1.0 |
| `SetLobbyType`                               | yes         | 0.1.0 |
| `SetLobbyJoinable`                           | yes         | 0.1.0 |
| `GetLobbyOwner`                              | yes         | 0.1.0 |
| `SetLobbyOwner`                              | yes         | 0.1.0 |
| `SetLinkedLobby`                             | yes         | 0.1.0 |

## ISteamMatchmakingServerListResponse

File: `src/matchmaking_servers.v`, `src/bridge/matchmaking_servers.c`

| Method                  | Implemented | Added |
| ----------------------- | ----------- | ----- |
| `ServerResponded`       | yes         | 0.1.0 |
| `ServerFailedToRespond` | yes         | 0.1.0 |
| `RefreshComplete`       | yes         | 0.1.0 |

## ISteamMatchmakingPingResponse

File: `src/matchmaking_servers.v`, `src/bridge/matchmaking_servers.c`

| Method                  | Implemented | Added |
| ----------------------- | ----------- | ----- |
| `ServerResponded`       | yes         | 0.1.0 |
| `ServerFailedToRespond` | yes         | 0.1.0 |

## ISteamMatchmakingPlayersResponse

File: `src/matchmaking_servers.v`, `src/bridge/matchmaking_servers.c`

| Method                   | Implemented | Added |
| ------------------------ | ----------- | ----- |
| `AddPlayerToList`        | yes         | 0.1.0 |
| `PlayersFailedToRespond` | yes         | 0.1.0 |
| `PlayersRefreshComplete` | yes         | 0.1.0 |

## ISteamMatchmakingRulesResponse

File: `src/matchmaking_servers.v`, `src/bridge/matchmaking_servers.c`

| Method                 | Implemented | Added |
| ---------------------- | ----------- | ----- |
| `RulesResponded`       | yes         | 0.1.0 |
| `RulesFailedToRespond` | yes         | 0.1.0 |
| `RulesRefreshComplete` | yes         | 0.1.0 |

## ISteamMatchmakingServerFriendsResponse

File: `src/matchmaking_servers.v`, `src/bridge/matchmaking_servers.c`

| Method                   | Implemented | Added |
| ------------------------ | ----------- | ----- |
| `AddFriendToList`        | yes         | 0.1.0 |
| `FriendsFailedToRespond` | yes         | 0.1.0 |
| `FriendsRefreshComplete` | yes         | 0.1.0 |

## ISteamMatchmakingServers

File: `src/matchmaking_servers.v`

| Method                       | Implemented | Added |
| ---------------------------- | ----------- | ----- |
| `RequestInternetServerList`  | yes         | 0.1.0 |
| `RequestLANServerList`       | yes         | 0.1.0 |
| `RequestFriendsServerList`   | yes         | 0.1.0 |
| `RequestFavoritesServerList` | yes         | 0.1.0 |
| `RequestHistoryServerList`   | yes         | 0.1.0 |
| `RequestSpectatorServerList` | yes         | 0.1.0 |
| `ReleaseRequest`             | yes         | 0.1.0 |
| `GetServerDetails`           | yes         | 0.1.0 |
| `CancelQuery`                | yes         | 0.1.0 |
| `RefreshQuery`               | yes         | 0.1.0 |
| `IsRefreshing`               | yes         | 0.1.0 |
| `GetServerCount`             | yes         | 0.1.0 |
| `RefreshServer`              | yes         | 0.1.0 |
| `PingServer`                 | yes         | 0.1.0 |
| `PlayerDetails`              | yes         | 0.1.0 |
| `ServerRules`                | yes         | 0.1.0 |
| `ServerFriends`              | yes         | 0.1.0 |
| `CancelServerQuery`          | yes         | 0.1.0 |

## ISteamParties

File: `src/parties.v`

| Method                           | Implemented | Added |
| -------------------------------- | ----------- | ----- |
| `GetNumActiveBeacons`            | yes         | 0.1.0 |
| `GetBeaconByIndex`               | yes         | 0.1.0 |
| `GetBeaconDetails`               | yes         | 0.1.0 |
| `JoinParty`                      | yes         | 0.1.0 |
| `GetNumAvailableBeaconLocations` | yes         | 0.1.0 |
| `GetAvailableBeaconLocations`    | yes         | 0.1.0 |
| `CreateBeacon`                   | yes         | 0.1.0 |
| `OnReservationCompleted`         | yes         | 0.1.0 |
| `CancelReservation`              | yes         | 0.1.0 |
| `ChangeNumOpenSlots`             | yes         | 0.1.0 |
| `DestroyBeacon`                  | yes         | 0.1.0 |
| `GetBeaconLocationData`          | yes         | 0.1.0 |

## ISteamRemoteStorage

File: `src/remote_storage.v`

| Method                      | Implemented | Added |
| --------------------------- | ----------- | ----- |
| `FileWrite`                 | yes         | 0.1.0 |
| `FileRead`                  | yes         | 0.1.0 |
| `FileWriteAsync`            | yes         | 0.1.0 |
| `FileReadAsync`             | yes         | 0.1.0 |
| `FileReadAsyncComplete`     | yes         | 0.1.0 |
| `FileForget`                | yes         | 0.1.0 |
| `FileDelete`                | yes         | 0.1.0 |
| `FileShare`                 | yes         | 0.1.0 |
| `SetSyncPlatforms`          | yes         | 0.1.0 |
| `FileWriteStreamOpen`       | yes         | 0.1.0 |
| `FileWriteStreamWriteChunk` | yes         | 0.1.0 |
| `FileWriteStreamClose`      | yes         | 0.1.0 |
| `FileWriteStreamCancel`     | yes         | 0.1.0 |
| `FileExists`                | yes         | 0.1.0 |
| `FilePersisted`             | yes         | 0.1.0 |
| `GetFileSize`               | yes         | 0.1.0 |
| `GetFileTimestamp`          | yes         | 0.1.0 |
| `GetSyncPlatforms`          | yes         | 0.1.0 |
| `GetFileCount`              | yes         | 0.1.0 |
| `GetFileNameAndSize`        | yes         | 0.1.0 |
| `GetQuota`                  | yes         | 0.1.0 |
| `IsCloudEnabledForAccount`  | yes         | 0.1.0 |
| `IsCloudEnabledForApp`      | yes         | 0.1.0 |
| `SetCloudEnabledForApp`     | yes         | 0.1.0 |
| `UGCDownload`               | yes         | 0.1.0 |
| `GetUGCDownloadProgress`    | yes         | 0.1.0 |
| `GetUGCDetails`             | yes         | 0.1.0 |
| `UGCRead`                   | yes         | 0.1.0 |
| `GetCachedUGCCount`         | yes         | 0.1.0 |
| `GetCachedUGCHandle`        | yes         | 0.1.0 |
| `UGCDownloadToLocation`     | yes         | 0.1.0 |
| `GetLocalFileChangeCount`   | yes         | 0.1.0 |
| `GetLocalFileChange`        | yes         | 0.1.0 |
| `BeginFileWriteBatch`       | yes         | 0.1.0 |
| `EndFileWriteBatch`         | yes         | 0.1.0 |

## ISteamUserStats

File: `src/stats.v`, `src/achievements.v`, `src/leaderboards.v`

| Method                                 | Implemented | Added |
| -------------------------------------- | ----------- | ----- |
| `GetStat (int32)`                      | yes         | 0.1.0 |
| `GetStat (float)`                      | yes         | 0.1.0 |
| `SetStat (int32)`                      | yes         | 0.1.0 |
| `SetStat (float)`                      | yes         | 0.1.0 |
| `UpdateAvgRateStat`                    | yes         | 0.1.0 |
| `GetAchievement`                       | yes         | 0.1.0 |
| `SetAchievement`                       | yes         | 0.1.0 |
| `ClearAchievement`                     | yes         | 0.1.0 |
| `GetAchievementAndUnlockTime`          | yes         | 0.1.0 |
| `StoreStats`                           | yes         | 0.1.0 |
| `GetAchievementIcon`                   | yes         | 0.1.0 |
| `GetAchievementDisplayAttribute`       | yes         | 0.1.0 |
| `IndicateAchievementProgress`          | yes         | 0.1.0 |
| `GetNumAchievements`                   | yes         | 0.1.0 |
| `GetAchievementName`                   | yes         | 0.1.0 |
| `RequestUserStats`                     | yes         | 0.1.0 |
| `GetUserStat (int32)`                  | yes         | 0.1.0 |
| `GetUserStat (float)`                  | yes         | 0.1.0 |
| `GetUserAchievement`                   | yes         | 0.1.0 |
| `GetUserAchievementAndUnlockTime`      | yes         | 0.1.0 |
| `ResetAllStats`                        | yes         | 0.1.0 |
| `FindOrCreateLeaderboard`              | yes         | 0.1.0 |
| `FindLeaderboard`                      | yes         | 0.1.0 |
| `GetLeaderboardName`                   | yes         | 0.1.0 |
| `GetLeaderboardEntryCount`             | yes         | 0.1.0 |
| `GetLeaderboardSortMethod`             | yes         | 0.1.0 |
| `GetLeaderboardDisplayType`            | yes         | 0.1.0 |
| `DownloadLeaderboardEntries`           | yes         | 0.1.0 |
| `DownloadLeaderboardEntriesForUsers`   | yes         | 0.1.0 |
| `GetDownloadedLeaderboardEntry`        | yes         | 0.1.0 |
| `UploadLeaderboardScore`               | yes         | 0.1.0 |
| `AttachLeaderboardUGC`                 | yes         | 0.1.0 |
| `GetNumberOfCurrentPlayers`            | yes         | 0.1.0 |
| `RequestGlobalAchievementPercentages`  | yes         | 0.1.0 |
| `GetMostAchievedAchievementInfo`       | yes         | 0.1.0 |
| `GetNextMostAchievedAchievementInfo`   | yes         | 0.1.0 |
| `GetAchievementAchievedPercent`        | yes         | 0.1.0 |
| `RequestGlobalStats`                   | yes         | 0.1.0 |
| `GetGlobalStat (int64)`                | yes         | 0.1.0 |
| `GetGlobalStat (double)`               | yes         | 0.1.0 |
| `GetGlobalStatHistory (int64)`         | yes         | 0.1.0 |
| `GetGlobalStatHistory (double)`        | yes         | 0.1.0 |
| `GetAchievementProgressLimits (int32)` | yes         | 0.1.0 |
| `GetAchievementProgressLimits (float)` | yes         | 0.1.0 |

## ISteamApps

File: `src/apps.v`

| Method                           | Implemented | Added |
| -------------------------------- | ----------- | ----- |
| `BIsSubscribed`                  | yes         | 0.1.0 |
| `BIsLowViolence`                 | yes         | 0.1.0 |
| `BIsVACBanned`                   | yes         | 0.1.0 |
| `GetCurrentGameLanguage`         | yes         | 0.1.0 |
| `GetAvailableGameLanguages`      | yes         | 0.1.0 |
| `BIsSubscribedApp`               | yes         | 0.1.0 |
| `BIsDlcInstalled`                | yes         | 0.1.0 |
| `GetEarliestPurchaseUnixTime`    | yes         | 0.1.0 |
| `BIsSubscribedFromFreeWeekend`   | yes         | 0.1.0 |
| `GetDLCCount`                    | yes         | 0.1.0 |
| `BGetDLCDataByIndex`             | yes         | 0.1.0 |
| `InstallDLC`                     | yes         | 0.1.0 |
| `UninstallDLC`                   | yes         | 0.1.0 |
| `RequestAppProofOfPurchaseKey`   | yes         | 0.1.0 |
| `GetCurrentBetaName`             | yes         | 0.1.0 |
| `MarkContentCorrupt`             | yes         | 0.1.0 |
| `GetInstalledDepots`             | yes         | 0.1.0 |
| `GetAppInstallDir`               | yes         | 0.1.0 |
| `BIsAppInstalled`                | yes         | 0.1.0 |
| `GetAppOwner`                    | yes         | 0.1.0 |
| `GetLaunchQueryParam`            | yes         | 0.1.0 |
| `GetDlcDownloadProgress`         | yes         | 0.1.0 |
| `GetAppBuildId`                  | yes         | 0.1.0 |
| `GetFileDetails`                 | yes         | 0.1.0 |
| `GetLaunchCommandLine`           | yes         | 0.1.0 |
| `BIsSubscribedFromFamilySharing` | yes         | 0.1.0 |
| `BIsTimedTrial`                  | yes         | 0.1.0 |
| `SetDlcContext`                  | yes         | 0.1.0 |
| `GetNumBetas`                    | yes         | 0.1.0 |
| `GetBetaInfo`                    | yes         | 0.1.0 |
| `SetActiveBeta`                  | yes         | 0.1.0 |
| `SetGamePerformanceSetting`      | yes         | 0.1.0 |
| `SetGameRenderResolution`        | yes         | 0.1.0 |

## ISteamScreenshots

File: `src/screenshots.v`

| Method                     | Implemented | Added |
| -------------------------- | ----------- | ----- |
| `WriteScreenshot`          | yes         | 0.1.0 |
| `AddScreenshotToLibrary`   | yes         | 0.1.0 |
| `TriggerScreenshot`        | yes         | 0.1.0 |
| `HookScreenshots`          | yes         | 0.1.0 |
| `SetLocation`              | yes         | 0.1.0 |
| `TagUser`                  | yes         | 0.1.0 |
| `TagPublishedFile`         | yes         | 0.1.0 |
| `IsScreenshotsHooked`      | yes         | 0.1.0 |
| `AddVRScreenshotToLibrary` | yes         | 0.1.0 |

## ISteamMusic

File: `src/music.v`

| Method              | Implemented | Added |
| ------------------- | ----------- | ----- |
| `BIsEnabled`        | yes         | 0.1.0 |
| `BIsPlaying`        | yes         | 0.1.0 |
| `GetPlaybackStatus` | yes         | 0.1.0 |
| `Play`              | yes         | 0.1.0 |
| `Pause`             | yes         | 0.1.0 |
| `PlayPrevious`      | yes         | 0.1.0 |
| `PlayNext`          | yes         | 0.1.0 |
| `SetVolume`         | yes         | 0.1.0 |
| `GetVolume`         | yes         | 0.1.0 |

## ISteamHTTP

File: `src/http.v`

| Method                                      | Implemented | Added |
| ------------------------------------------- | ----------- | ----- |
| `CreateHTTPRequest`                         | yes         | 0.1.0 |
| `SetHTTPRequestContextValue`                | yes         | 0.1.0 |
| `SetHTTPRequestNetworkActivityTimeout`      | yes         | 0.1.0 |
| `SetHTTPRequestHeaderValue`                 | yes         | 0.1.0 |
| `SetHTTPRequestGetOrPostParameter`          | yes         | 0.1.0 |
| `SendHTTPRequest`                           | yes         | 0.1.0 |
| `SendHTTPRequestAndStreamResponse`          | yes         | 0.1.0 |
| `DeferHTTPRequest`                          | yes         | 0.1.0 |
| `PrioritizeHTTPRequest`                     | yes         | 0.1.0 |
| `GetHTTPResponseHeaderSize`                 | yes         | 0.1.0 |
| `GetHTTPResponseHeaderValue`                | yes         | 0.1.0 |
| `GetHTTPResponseBodySize`                   | yes         | 0.1.0 |
| `GetHTTPResponseBodyData`                   | yes         | 0.1.0 |
| `GetHTTPStreamingResponseBodyData`          | yes         | 0.1.0 |
| `ReleaseHTTPRequest`                        | yes         | 0.1.0 |
| `GetHTTPDownloadProgressPct`                | yes         | 0.1.0 |
| `SetHTTPRequestRawPostBody`                 | yes         | 0.1.0 |
| `CreateCookieContainer`                     | yes         | 0.1.0 |
| `ReleaseCookieContainer`                    | yes         | 0.1.0 |
| `SetCookie`                                 | yes         | 0.1.0 |
| `SetHTTPRequestCookieContainer`             | yes         | 0.1.0 |
| `SetHTTPRequestUserAgentInfo`               | yes         | 0.1.0 |
| `SetHTTPRequestRequiresVerifiedCertificate` | yes         | 0.1.0 |
| `SetHTTPRequestAbsoluteTimeoutMS`           | yes         | 0.1.0 |
| `GetHTTPRequestWasTimedOut`                 | yes         | 0.1.0 |

## ISteamInput

File: `src/input.v`

| Method                                 | Implemented | Added |
| -------------------------------------- | ----------- | ----- |
| `Init`                                 | yes         | 0.1.0 |
| `Shutdown`                             | yes         | 0.1.0 |
| `SetInputActionManifestFilePath`       | yes         | 0.1.0 |
| `RunFrame`                             | yes         | 0.1.0 |
| `BWaitForData`                         | yes         | 0.1.0 |
| `BNewDataAvailable`                    | yes         | 0.1.0 |
| `GetConnectedControllers`              | yes         | 0.1.0 |
| `EnableDeviceCallbacks`                | yes         | 0.1.0 |
| `EnableActionEventCallbacks`           | yes         | 0.1.0 |
| `GetActionSetHandle`                   | yes         | 0.1.0 |
| `ActivateActionSet`                    | yes         | 0.1.0 |
| `GetCurrentActionSet`                  | yes         | 0.1.0 |
| `ActivateActionSetLayer`               | yes         | 0.1.0 |
| `DeactivateActionSetLayer`             | yes         | 0.1.0 |
| `DeactivateAllActionSetLayers`         | yes         | 0.1.0 |
| `GetActiveActionSetLayers`             | yes         | 0.1.0 |
| `GetDigitalActionHandle`               | yes         | 0.1.0 |
| `GetDigitalActionData`                 | yes         | 0.1.0 |
| `GetDigitalActionOrigins`              | yes         | 0.1.0 |
| `GetStringForDigitalActionName`        | yes         | 0.1.0 |
| `GetAnalogActionHandle`                | yes         | 0.1.0 |
| `GetAnalogActionData`                  | yes         | 0.1.0 |
| `GetAnalogActionOrigins`               | yes         | 0.1.0 |
| `GetGlyphPNGForActionOrigin`           | yes         | 0.1.0 |
| `GetGlyphSVGForActionOrigin`           | yes         | 0.1.0 |
| `GetGlyphForActionOrigin_Legacy`       | yes         | 0.1.0 |
| `GetStringForActionOrigin`             | yes         | 0.1.0 |
| `GetStringForAnalogActionName`         | yes         | 0.1.0 |
| `StopAnalogActionMomentum`             | yes         | 0.1.0 |
| `GetMotionData`                        | yes         | 0.1.0 |
| `TriggerVibration`                     | yes         | 0.1.0 |
| `TriggerVibrationExtended`             | yes         | 0.1.0 |
| `TriggerSimpleHapticEvent`             | yes         | 0.1.0 |
| `SetLEDColor`                          | yes         | 0.1.0 |
| `Legacy_TriggerHapticPulse`            | yes         | 0.1.0 |
| `Legacy_TriggerRepeatedHapticPulse`    | yes         | 0.1.0 |
| `ShowBindingPanel`                     | yes         | 0.1.0 |
| `GetInputTypeForHandle`                | yes         | 0.1.0 |
| `GetControllerForGamepadIndex`         | yes         | 0.1.0 |
| `GetGamepadIndexForController`         | yes         | 0.1.0 |
| `GetStringForXboxOrigin`               | yes         | 0.1.0 |
| `GetGlyphForXboxOrigin`                | yes         | 0.1.0 |
| `GetActionOriginFromXboxOrigin`        | yes         | 0.1.0 |
| `TranslateActionOrigin`                | yes         | 0.1.0 |
| `GetDeviceBindingRevision`             | yes         | 0.1.0 |
| `GetRemotePlaySessionID`               | yes         | 0.1.0 |
| `GetSessionInputConfigurationSettings` | yes         | 0.1.0 |
| `SetDualSenseTriggerEffect`            | yes         | 0.1.0 |

## ISteamUGC

File: `src/ugc.v`

| Method                                | Implemented | Added |
| ------------------------------------- | ----------- | ----- |
| `CreateQueryUserUGCRequest`           | yes         | 0.1.0 |
| `CreateQueryAllUGCRequest (page)`     | yes         | 0.1.0 |
| `CreateQueryAllUGCRequest (cursor)`   | yes         | 0.1.0 |
| `CreateQueryUGCDetailsRequest`        | yes         | 0.1.0 |
| `SendQueryUGCRequest`                 | yes         | 0.1.0 |
| `GetQueryUGCResult`                   | yes         | 0.1.0 |
| `GetQueryUGCNumTags`                  | yes         | 0.1.0 |
| `GetQueryUGCTag`                      | yes         | 0.1.0 |
| `GetQueryUGCTagDisplayName`           | yes         | 0.1.0 |
| `GetQueryUGCPreviewURL`               | yes         | 0.1.0 |
| `GetQueryUGCMetadata`                 | yes         | 0.1.0 |
| `GetQueryUGCChildren`                 | yes         | 0.1.0 |
| `GetQueryUGCStatistic`                | yes         | 0.1.0 |
| `GetQueryUGCNumAdditionalPreviews`    | yes         | 0.1.0 |
| `GetQueryUGCAdditionalPreview`        | yes         | 0.1.0 |
| `GetQueryUGCNumKeyValueTags`          | yes         | 0.1.0 |
| `GetQueryUGCKeyValueTag (index)`      | yes         | 0.1.0 |
| `GetQueryUGCKeyValueTag (key)`        | yes         | 0.1.0 |
| `GetNumSupportedGameVersions`         | yes         | 0.1.0 |
| `GetSupportedGameVersionData`         | yes         | 0.1.0 |
| `GetQueryUGCContentDescriptors`       | yes         | 0.1.0 |
| `ReleaseQueryUGCRequest`              | yes         | 0.1.0 |
| `AddRequiredTag`                      | yes         | 0.1.0 |
| `AddRequiredTagGroup`                 | yes         | 0.1.0 |
| `AddExcludedTag`                      | yes         | 0.1.0 |
| `SetReturnOnlyIDs`                    | yes         | 0.1.0 |
| `SetReturnKeyValueTags`               | yes         | 0.1.0 |
| `SetReturnLongDescription`            | yes         | 0.1.0 |
| `SetReturnMetadata`                   | yes         | 0.1.0 |
| `SetReturnChildren`                   | yes         | 0.1.0 |
| `SetReturnAdditionalPreviews`         | yes         | 0.1.0 |
| `SetReturnTotalOnly`                  | yes         | 0.1.0 |
| `SetReturnPlaytimeStats`              | yes         | 0.1.0 |
| `SetLanguage`                         | yes         | 0.1.0 |
| `SetAllowCachedResponse`              | yes         | 0.1.0 |
| `SetAdminQuery`                       | yes         | 0.1.0 |
| `SetCloudFileNameFilter`              | yes         | 0.1.0 |
| `SetMatchAnyTag`                      | yes         | 0.1.0 |
| `SetSearchText`                       | yes         | 0.1.0 |
| `SetRankedByTrendDays`                | yes         | 0.1.0 |
| `SetTimeCreatedDateRange`             | yes         | 0.1.0 |
| `SetTimeUpdatedDateRange`             | yes         | 0.1.0 |
| `AddRequiredKeyValueTag`              | yes         | 0.1.0 |
| `CreateItem`                          | yes         | 0.1.0 |
| `StartItemUpdate`                     | yes         | 0.1.0 |
| `SetItemTitle`                        | yes         | 0.1.0 |
| `SetItemDescription`                  | yes         | 0.1.0 |
| `SetItemUpdateLanguage`               | yes         | 0.1.0 |
| `SetItemMetadata`                     | yes         | 0.1.0 |
| `SetItemVisibility`                   | yes         | 0.1.0 |
| `SetItemTags`                         | yes         | 0.1.0 |
| `SetItemContent`                      | yes         | 0.1.0 |
| `SetItemPreview`                      | yes         | 0.1.0 |
| `SetAllowLegacyUpload`                | yes         | 0.1.0 |
| `RemoveAllItemKeyValueTags`           | yes         | 0.1.0 |
| `RemoveItemKeyValueTags`              | yes         | 0.1.0 |
| `AddItemKeyValueTag`                  | yes         | 0.1.0 |
| `AddItemPreviewFile`                  | yes         | 0.1.0 |
| `AddItemPreviewVideo`                 | yes         | 0.1.0 |
| `UpdateItemPreviewFile`               | yes         | 0.1.0 |
| `UpdateItemPreviewVideo`              | yes         | 0.1.0 |
| `RemoveItemPreview`                   | yes         | 0.1.0 |
| `AddContentDescriptor`                | yes         | 0.1.0 |
| `RemoveContentDescriptor`             | yes         | 0.1.0 |
| `SetRequiredGameVersions`             | yes         | 0.1.0 |
| `SubmitItemUpdate`                    | yes         | 0.1.0 |
| `GetItemUpdateProgress`               | yes         | 0.1.0 |
| `SetUserItemVote`                     | yes         | 0.1.0 |
| `GetUserItemVote`                     | yes         | 0.1.0 |
| `AddItemToFavorites`                  | yes         | 0.1.0 |
| `RemoveItemFromFavorites`             | yes         | 0.1.0 |
| `SubscribeItem`                       | yes         | 0.1.0 |
| `UnsubscribeItem`                     | yes         | 0.1.0 |
| `GetNumSubscribedItems`               | yes         | 0.1.0 |
| `GetSubscribedItems`                  | yes         | 0.1.0 |
| `GetItemState`                        | yes         | 0.1.0 |
| `GetItemInstallInfo`                  | yes         | 0.1.0 |
| `GetItemDownloadInfo`                 | yes         | 0.1.0 |
| `DownloadItem`                        | yes         | 0.1.0 |
| `BInitWorkshopForGameServer`          | yes         | 0.1.0 |
| `SuspendDownloads`                    | yes         | 0.1.0 |
| `StartPlaytimeTracking`               | yes         | 0.1.0 |
| `StopPlaytimeTracking`                | yes         | 0.1.0 |
| `StopPlaytimeTrackingForAllItems`     | yes         | 0.1.0 |
| `AddDependency`                       | yes         | 0.1.0 |
| `RemoveDependency`                    | yes         | 0.1.0 |
| `AddAppDependency`                    | yes         | 0.1.0 |
| `RemoveAppDependency`                 | yes         | 0.1.0 |
| `GetAppDependencies`                  | yes         | 0.1.0 |
| `DeleteItem`                          | yes         | 0.1.0 |
| `ShowWorkshopEULA`                    | yes         | 0.1.0 |
| `GetWorkshopEULAStatus`               | yes         | 0.1.0 |
| `GetUserContentDescriptorPreferences` | yes         | 0.1.0 |
| `SetItemsDisabledLocally`             | yes         | 0.1.0 |
| `SetSubscriptionsLoadOrder`           | yes         | 0.1.0 |
| `MarkDownloadedItemAsUnused`          | yes         | 0.1.0 |
| `GetNumDownloadedItems`               | yes         | 0.1.0 |
| `GetDownloadedItems`                  | yes         | 0.1.0 |

## ISteamHTMLSurface

File: `src/html_surface.v`

| Method                   | Implemented | Added |
| ------------------------ | ----------- | ----- |
| `Init`                   | yes         | 0.1.0 |
| `Shutdown`               | yes         | 0.1.0 |
| `CreateBrowser`          | yes         | 0.1.0 |
| `RemoveBrowser`          | yes         | 0.1.0 |
| `LoadURL`                | yes         | 0.1.0 |
| `SetSize`                | yes         | 0.1.0 |
| `StopLoad`               | yes         | 0.1.0 |
| `Reload`                 | yes         | 0.1.0 |
| `GoBack`                 | yes         | 0.1.0 |
| `GoForward`              | yes         | 0.1.0 |
| `AddHeader`              | yes         | 0.1.0 |
| `ExecuteJavascript`      | yes         | 0.1.0 |
| `MouseUp`                | yes         | 0.1.0 |
| `MouseDown`              | yes         | 0.1.0 |
| `MouseDoubleClick`       | yes         | 0.1.0 |
| `MouseMove`              | yes         | 0.1.0 |
| `MouseWheel`             | yes         | 0.1.0 |
| `KeyDown`                | yes         | 0.1.0 |
| `KeyUp`                  | yes         | 0.1.0 |
| `KeyChar`                | yes         | 0.1.0 |
| `SetHorizontalScroll`    | yes         | 0.1.0 |
| `SetVerticalScroll`      | yes         | 0.1.0 |
| `SetKeyFocus`            | yes         | 0.1.0 |
| `ViewSource`             | yes         | 0.1.0 |
| `CopyToClipboard`        | yes         | 0.1.0 |
| `PasteFromClipboard`     | yes         | 0.1.0 |
| `Find`                   | yes         | 0.1.0 |
| `StopFind`               | yes         | 0.1.0 |
| `GetLinkAtPosition`      | yes         | 0.1.0 |
| `SetCookie`              | yes         | 0.1.0 |
| `SetPageScaleFactor`     | yes         | 0.1.0 |
| `SetBackgroundMode`      | yes         | 0.1.0 |
| `SetDPIScalingFactor`    | yes         | 0.1.0 |
| `OpenDeveloperTools`     | yes         | 0.1.0 |
| `AllowStartRequest`      | yes         | 0.1.0 |
| `JSDialogResponse`       | yes         | 0.1.0 |
| `FileLoadDialogResponse` | yes         | 0.1.0 |

## ISteamInventory

File: `src/inventory.v`

| Method                                   | Implemented | Added |
| ---------------------------------------- | ----------- | ----- |
| `GetResultStatus`                        | yes         | 0.1.0 |
| `GetResultItems`                         | yes         | 0.1.0 |
| `GetResultItemProperty`                  | yes         | 0.1.0 |
| `GetResultTimestamp`                     | yes         | 0.1.0 |
| `CheckResultSteamID`                     | yes         | 0.1.0 |
| `DestroyResult`                          | yes         | 0.1.0 |
| `GetAllItems`                            | yes         | 0.1.0 |
| `GetItemsByID`                           | yes         | 0.1.0 |
| `SerializeResult`                        | yes         | 0.1.0 |
| `DeserializeResult`                      | yes         | 0.1.0 |
| `GenerateItems`                          | yes         | 0.1.0 |
| `GrantPromoItems`                        | yes         | 0.1.0 |
| `AddPromoItem`                           | yes         | 0.1.0 |
| `AddPromoItems`                          | yes         | 0.1.0 |
| `ConsumeItem`                            | yes         | 0.1.0 |
| `ExchangeItems`                          | yes         | 0.1.0 |
| `TransferItemQuantity`                   | yes         | 0.1.0 |
| `SendItemDropHeartbeat`                  | yes         | 0.1.0 |
| `TriggerItemDrop`                        | yes         | 0.1.0 |
| `TradeItems`                             | yes         | 0.1.0 |
| `LoadItemDefinitions`                    | yes         | 0.1.0 |
| `GetItemDefinitionIDs`                   | yes         | 0.1.0 |
| `GetItemDefinitionProperty`              | yes         | 0.1.0 |
| `RequestEligiblePromoItemDefinitionsIDs` | yes         | 0.1.0 |
| `GetEligiblePromoItemDefinitionIDs`      | yes         | 0.1.0 |
| `StartPurchase`                          | yes         | 0.1.0 |
| `RequestPrices`                          | yes         | 0.1.0 |
| `GetNumItemsWithPrices`                  | yes         | 0.1.0 |
| `GetItemsWithPrices`                     | yes         | 0.1.0 |
| `GetItemPrice`                           | yes         | 0.1.0 |
| `StartUpdateProperties`                  | yes         | 0.1.0 |
| `RemoveProperty`                         | yes         | 0.1.0 |
| `SetProperty (string)`                   | yes         | 0.1.0 |
| `SetProperty (bool)`                     | yes         | 0.1.0 |
| `SetProperty (int64)`                    | yes         | 0.1.0 |
| `SetProperty (float)`                    | yes         | 0.1.0 |
| `SubmitUpdateProperties`                 | yes         | 0.1.0 |
| `InspectItem`                            | yes         | 0.1.0 |

## ISteamTimeline

File: `src/timeline.v`

| Method                          | Implemented | Added |
| ------------------------------- | ----------- | ----- |
| `SetTimelineTooltip`            | yes         | 0.1.0 |
| `ClearTimelineTooltip`          | yes         | 0.1.0 |
| `SetTimelineGameMode`           | yes         | 0.1.0 |
| `AddInstantaneousTimelineEvent` | yes         | 0.1.0 |
| `AddRangeTimelineEvent`         | yes         | 0.1.0 |
| `StartRangeTimelineEvent`       | yes         | 0.1.0 |
| `UpdateRangeTimelineEvent`      | yes         | 0.1.0 |
| `EndRangeTimelineEvent`         | yes         | 0.1.0 |
| `RemoveTimelineEvent`           | yes         | 0.1.0 |
| `DoesEventRecordingExist`       | yes         | 0.1.0 |
| `StartGamePhase`                | yes         | 0.1.0 |
| `EndGamePhase`                  | yes         | 0.1.0 |
| `SetGamePhaseID`                | yes         | 0.1.0 |
| `DoesGamePhaseRecordingExist`   | yes         | 0.1.0 |
| `AddGamePhaseTag`               | yes         | 0.1.0 |
| `SetGamePhaseAttribute`         | yes         | 0.1.0 |
| `OpenOverlayToGamePhase`        | yes         | 0.1.0 |
| `OpenOverlayToTimelineEvent`    | yes         | 0.1.0 |

## ISteamVideo

File: `src/video.v`

| Method               | Implemented | Added |
| -------------------- | ----------- | ----- |
| `GetVideoURL`        | yes         | 0.1.0 |
| `IsBroadcasting`     | yes         | 0.1.0 |
| `GetOPFSettings`     | yes         | 0.1.0 |
| `GetOPFStringForApp` | yes         | 0.1.0 |

## ISteamParentalSettings

File: `src/parental.v`

| Method                   | Implemented | Added |
| ------------------------ | ----------- | ----- |
| `BIsParentalLockEnabled` | yes         | 0.1.0 |
| `BIsParentalLockLocked`  | yes         | 0.1.0 |
| `BIsAppBlocked`          | yes         | 0.1.0 |
| `BIsAppInBlockList`      | yes         | 0.1.0 |
| `BIsFeatureBlocked`      | yes         | 0.1.0 |
| `BIsFeatureInBlockList`  | yes         | 0.1.0 |

## ISteamRemotePlay

File: `src/remote_play.v`

| Method                                 | Implemented | Added |
| -------------------------------------- | ----------- | ----- |
| `GetSessionCount`                      | yes         | 0.1.0 |
| `GetSessionID`                         | yes         | 0.1.0 |
| `BSessionRemotePlayTogether`           | yes         | 0.1.0 |
| `GetSessionSteamID`                    | yes         | 0.1.0 |
| `GetSessionGuestID`                    | yes         | 0.1.0 |
| `GetSmallSessionAvatar`                | yes         | 0.1.0 |
| `GetMediumSessionAvatar`               | yes         | 0.1.0 |
| `GetLargeSessionAvatar`                | yes         | 0.1.0 |
| `GetSessionClientName`                 | yes         | 0.1.0 |
| `GetSessionClientFormFactor`           | yes         | 0.1.0 |
| `BGetSessionClientResolution`          | yes         | 0.1.0 |
| `ShowRemotePlayTogetherUI`             | yes         | 0.1.0 |
| `BSendRemotePlayTogetherInvite`        | yes         | 0.1.0 |
| `BEnableRemotePlayTogetherDirectInput` | yes         | 0.1.0 |
| `DisableRemotePlayTogetherDirectInput` | yes         | 0.1.0 |
| `GetInput`                             | yes         | 0.1.0 |
| `SetMouseVisibility`                   | yes         | 0.1.0 |
| `SetMousePosition`                     | yes         | 0.1.0 |
| `CreateMouseCursor`                    | yes         | 0.1.0 |
| `SetMouseCursor`                       | yes         | 0.1.0 |

## ISteamNetworkingMessages

File: `src/networking_messages.v`

| Method                     | Implemented | Added |
| -------------------------- | ----------- | ----- |
| `SendMessageToUser`        | yes         | 0.1.0 |
| `ReceiveMessagesOnChannel` | yes         | 0.1.0 |
| `AcceptSessionWithUser`    | yes         | 0.1.0 |
| `CloseSessionWithUser`     | yes         | 0.1.0 |
| `CloseChannelWithUser`     | yes         | 0.1.0 |
| `GetSessionConnectionInfo` | yes         | 0.1.0 |

## ISteamNetworkingSockets

File: `src/networking_sockets.v`

| Method                                    | Implemented | Added |
| ----------------------------------------- | ----------- | ----- |
| `CreateListenSocketIP`                    | yes         | 0.1.0 |
| `ConnectByIPAddress`                      | yes         | 0.1.0 |
| `CreateListenSocketP2P`                   | yes         | 0.1.0 |
| `ConnectP2P`                              | yes         | 0.1.0 |
| `AcceptConnection`                        | yes         | 0.1.0 |
| `CloseConnection`                         | yes         | 0.1.0 |
| `CloseListenSocket`                       | yes         | 0.1.0 |
| `SetConnectionUserData`                   | yes         | 0.1.0 |
| `GetConnectionUserData`                   | yes         | 0.1.0 |
| `SetConnectionName`                       | yes         | 0.1.0 |
| `GetConnectionName`                       | yes         | 0.1.0 |
| `SendMessageToConnection`                 | yes         | 0.1.0 |
| `SendMessages`                            | yes         | 0.1.0 |
| `FlushMessagesOnConnection`               | yes         | 0.1.0 |
| `ReceiveMessagesOnConnection`             | yes         | 0.1.0 |
| `GetConnectionInfo`                       | yes         | 0.1.0 |
| `GetConnectionRealTimeStatus`             | yes         | 0.1.0 |
| `GetDetailedConnectionStatus`             | yes         | 0.1.0 |
| `GetListenSocketAddress`                  | yes         | 0.1.0 |
| `CreateSocketPair`                        | yes         | 0.1.0 |
| `ConfigureConnectionLanes`                | yes         | 0.1.0 |
| `GetIdentity`                             | yes         | 0.1.0 |
| `InitAuthentication`                      | yes         | 0.1.0 |
| `GetAuthenticationStatus`                 | yes         | 0.1.0 |
| `CreatePollGroup`                         | yes         | 0.1.0 |
| `DestroyPollGroup`                        | yes         | 0.1.0 |
| `SetConnectionPollGroup`                  | yes         | 0.1.0 |
| `ReceiveMessagesOnPollGroup`              | yes         | 0.1.0 |
| `ReceivedRelayAuthTicket`                 | yes         | 0.1.0 |
| `FindRelayAuthTicketForServer`            | yes         | 0.1.0 |
| `ConnectToHostedDedicatedServer`          | yes         | 0.1.0 |
| `GetHostedDedicatedServerPort`            | yes         | 0.1.0 |
| `GetHostedDedicatedServerPOPID`           | yes         | 0.1.0 |
| `GetHostedDedicatedServerAddress`         | yes         | 0.1.0 |
| `CreateHostedDedicatedServerListenSocket` | yes         | 0.1.0 |
| `GetGameCoordinatorServerLogin`           | yes         | 0.1.0 |
| `ConnectP2PCustomSignaling`               | yes         | 0.1.0 |
| `ReceivedP2PCustomSignal`                 | yes         | 0.1.0 |
| `GetCertificateRequest`                   | yes         | 0.1.0 |
| `SetCertificate`                          | yes         | 0.1.0 |
| `ResetIdentity`                           | yes         | 0.1.0 |
| `RunCallbacks`                            | yes         | 0.1.0 |
| `BeginAsyncRequestFakeIP`                 | yes         | 0.1.0 |
| `GetFakeIP`                               | yes         | 0.1.0 |
| `CreateListenSocketP2PFakeIP`             | yes         | 0.1.0 |
| `GetRemoteFakeIPForConnection`            | yes         | 0.1.0 |
| `CreateFakeUDPPort`                       | yes         | 0.1.0 |

## ISteamNetworkingUtils

File: `src/networking_utils.v`

| Method                                                  | Implemented | Added |
| ------------------------------------------------------- | ----------- | ----- |
| `AllocateMessage`                                       | yes         | 0.1.0 |
| `InitRelayNetworkAccess`                                | yes         | 0.1.0 |
| `GetRelayNetworkStatus`                                 | yes         | 0.1.0 |
| `GetLocalPingLocation`                                  | yes         | 0.1.0 |
| `EstimatePingTimeBetweenTwoLocations`                   | yes         | 0.1.0 |
| `EstimatePingTimeFromLocalHost`                         | yes         | 0.1.0 |
| `ConvertPingLocationToString`                           | yes         | 0.1.0 |
| `ParsePingLocationString`                               | yes         | 0.1.0 |
| `CheckPingDataUpToDate`                                 | yes         | 0.1.0 |
| `GetPingToDataCenter`                                   | yes         | 0.1.0 |
| `GetDirectPingToPOP`                                    | yes         | 0.1.0 |
| `GetPOPCount`                                           | yes         | 0.1.0 |
| `GetPOPList`                                            | yes         | 0.1.0 |
| `GetLocalTimestamp`                                     | yes         | 0.1.0 |
| `SetDebugOutputFunction`                                | yes         | 0.1.0 |
| `IsFakeIPv4`                                            | yes         | 0.1.0 |
| `GetIPv4FakeIPType`                                     | yes         | 0.1.0 |
| `GetRealIdentityForFakeIP`                              | yes         | 0.1.0 |
| `SetGlobalConfigValueInt32`                             | yes         | 0.1.0 |
| `SetGlobalConfigValueFloat`                             | yes         | 0.1.0 |
| `SetGlobalConfigValueString`                            | yes         | 0.1.0 |
| `SetGlobalConfigValuePtr`                               | yes         | 0.1.0 |
| `SetConnectionConfigValueInt32`                         | yes         | 0.1.0 |
| `SetConnectionConfigValueFloat`                         | yes         | 0.1.0 |
| `SetConnectionConfigValueString`                        | yes         | 0.1.0 |
| `SetGlobalCallback_SteamNetConnectionStatusChanged`     | yes         | 0.1.0 |
| `SetGlobalCallback_SteamNetAuthenticationStatusChanged` | yes         | 0.1.0 |
| `SetGlobalCallback_SteamRelayNetworkStatusChanged`      | yes         | 0.1.0 |
| `SetGlobalCallback_FakeIPResult`                        | yes         | 0.1.0 |
| `SetGlobalCallback_MessagesSessionRequest`              | yes         | 0.1.0 |
| `SetGlobalCallback_MessagesSessionFailed`               | yes         | 0.1.0 |
| `SetConfigValue`                                        | yes         | 0.1.0 |
| `SetConfigValueStruct`                                  | yes         | 0.1.0 |
| `GetConfigValue`                                        | yes         | 0.1.0 |
| `GetConfigValueInfo`                                    | yes         | 0.1.0 |
| `IterateGenericEditableConfigValues`                    | yes         | 0.1.0 |
| `SteamNetworkingIPAddr_ToString`                        | yes         | 0.1.0 |
| `SteamNetworkingIPAddr_ParseString`                     | yes         | 0.1.0 |
| `SteamNetworkingIPAddr_GetFakeIPType`                   | yes         | 0.1.0 |
| `SteamNetworkingIdentity_ToString`                      | yes         | 0.1.0 |
| `SteamNetworkingIdentity_ParseString`                   | yes         | 0.1.0 |

## ISteamGameServer

File: `src/game_server.v`

| Method                                | Implemented | Added |
| ------------------------------------- | ----------- | ----- |
| `SetProduct`                          | yes         | 0.1.0 |
| `SetGameDescription`                  | yes         | 0.1.0 |
| `SetModDir`                           | yes         | 0.1.0 |
| `SetDedicatedServer`                  | yes         | 0.1.0 |
| `LogOn`                               | yes         | 0.1.0 |
| `LogOnAnonymous`                      | yes         | 0.1.0 |
| `LogOff`                              | yes         | 0.1.0 |
| `BLoggedOn`                           | yes         | 0.1.0 |
| `BSecure`                             | yes         | 0.1.0 |
| `GetSteamID`                          | yes         | 0.1.0 |
| `WasRestartRequested`                 | yes         | 0.1.0 |
| `SetMaxPlayerCount`                   | yes         | 0.1.0 |
| `SetBotPlayerCount`                   | yes         | 0.1.0 |
| `SetServerName`                       | yes         | 0.1.0 |
| `SetMapName`                          | yes         | 0.1.0 |
| `SetPasswordProtected`                | yes         | 0.1.0 |
| `SetSpectatorPort`                    | yes         | 0.1.0 |
| `SetSpectatorServerName`              | yes         | 0.1.0 |
| `ClearAllKeyValues`                   | yes         | 0.1.0 |
| `SetKeyValue`                         | yes         | 0.1.0 |
| `SetGameTags`                         | yes         | 0.1.0 |
| `SetGameData`                         | yes         | 0.1.0 |
| `SetRegion`                           | yes         | 0.1.0 |
| `SetAdvertiseServerActive`            | yes         | 0.1.0 |
| `GetAuthSessionTicket`                | yes         | 0.1.0 |
| `BeginAuthSession`                    | yes         | 0.1.0 |
| `EndAuthSession`                      | yes         | 0.1.0 |
| `CancelAuthTicket`                    | yes         | 0.1.0 |
| `UserHasLicenseForApp`                | yes         | 0.1.0 |
| `RequestUserGroupStatus`              | yes         | 0.1.0 |
| `GetPublicIP`                         | yes         | 0.1.0 |
| `HandleIncomingPacket`                | yes         | 0.1.0 |
| `GetNextOutgoingPacket`               | yes         | 0.1.0 |
| `AssociateWithClan`                   | yes         | 0.1.0 |
| `ComputeNewPlayerCompatibility`       | yes         | 0.1.0 |
| `CreateUnauthenticatedUserConnection` | yes         | 0.1.0 |
| `BUpdateUserData`                     | yes         | 0.1.0 |

## ISteamGameServerStats

File: `src/game_server_stats.v`

| Method                  | Implemented | Added |
| ----------------------- | ----------- | ----- |
| `RequestUserStats`      | yes         | 0.1.0 |
| `GetUserStat (int32)`   | yes         | 0.1.0 |
| `GetUserStat (float)`   | yes         | 0.1.0 |
| `GetUserAchievement`    | yes         | 0.1.0 |
| `SetUserStat (int32)`   | yes         | 0.1.0 |
| `SetUserStat (float)`   | yes         | 0.1.0 |
| `UpdateUserAvgRateStat` | yes         | 0.1.0 |
| `SetUserAchievement`    | yes         | 0.1.0 |
| `ClearUserAchievement`  | yes         | 0.1.0 |
| `StoreUserStats`        | yes         | 0.1.0 |

## ISteamNetworkingFakeUDPPort

File: `src/networking_fake_udp.v`

| Method                | Implemented | Added |
| --------------------- | ----------- | ----- |
| `DestroyFakeUDPPort`  | yes         | 0.1.0 |
| `SendMessageToFakeIP` | yes         | 0.1.0 |
| `ReceiveMessages`     | yes         | 0.1.0 |
| `ScheduleCleanup`     | yes         | 0.1.0 |
