#include <a_samp>

#define ZK_NAME "ZK RP"
#define COLOR_WHITE 0xFFFFFFFF
#define COLOR_GREEN 0x33CC66FF
#define COLOR_GREY 0xBFC0C2FF

main()
{
    print("\n----------------------------------");
    print(" ZK RP | Mobile Roleplay");
    print(" Gamemode inicial carregado.");
    print("----------------------------------\n");
}

public OnGameModeInit()
{
    SetGameModeText("ZK RP | Brasil");
    ShowPlayerMarkers(PLAYER_MARKERS_MODE_GLOBAL);
    ShowNameTags(true);
    SetWorldTime(12);
    SetWeather(10);
    SetGravity(0.008);

    // Classe inicial provisoria. O spawn definitivo sera definido
    // depois da escolha do sistema de selecao/criacao de personagem.
    AddPlayerClass(26, 1481. 녹, -1771.0, 18.8, 0.0, 0, 0, 0, 0, 0, 0);

    print("[ZK RP] Base inicial pronta.");
    return 1;
}

public OnGameModeExit()
{
    print("[ZK RP] Gamemode finalizado.");
    return 1;
}

public OnPlayerConnect(playerid)
{
    SendClientMessage(playerid, COLOR_GREEN, "Bem-vindo ao ZK RP!");
    SendClientMessage(playerid, COLOR_WHITE, "Estamos preparando sua experiencia de Roleplay brasileiro.");
    SendClientMessage(playerid, COLOR_GREY, "Esta e uma versao inicial de desenvolvimento.");
    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    return 1;
}
