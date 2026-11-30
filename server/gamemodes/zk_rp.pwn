
#include <open.mp>
#include <mysql_samp>

#define COLOR_WHITE 0xFFFFFFFF
#define COLOR_GREEN 0x33CC66FF
#define COLOR_GREY 0xBFC0C2FF

new g_MySQL;

main()
{
    print("----------------------------------");
    print(" ZK RP | Brasil");
    print(" Inicializando Roleplay...");
    print("----------------------------------");
}

public OnGameModeInit()
{
    SetGameModeText("ZK RP | Brasil");
    ShowPlayerMarkers(PLAYER_MARKERS_MODE_GLOBAL);
    ShowNameTags(true);
    SetWorldTime(12);
    SetWeather(10);
    SetGravity(0.008);

    AddPlayerClass(26, 1481.0, -1771.0, 18.8, 0.0, 0, 0, 0, 0, 0, 0);

    print("[ZK RP] Conectando ao MariaDB...");

    g_MySQL = mysql_connect_file("mysql.ini");

    if (g_MySQL == 0)
    {
        new error[256];
        mysql_error(0, error);
        printf("[ZK RP] Erro MySQL: %s", error);
    }
    else
    {
        print("[ZK RP] MariaDB conectado com sucesso!");
    }

    print("[ZK RP] Base inicial carregada.");

    return 1;
}

public OnGameModeExit()
{
    if (g_MySQL != 0)
    {
        mysql_close(g_MySQL);
    }

    print("[ZK RP] Gamemode finalizado.");
    return 1;
}

public OnPlayerConnect(playerid)
{
    SendClientMessage(playerid, COLOR_GREEN, "Bem-vindo ao ZK RP!");
    SendClientMessage(playerid, COLOR_WHITE, "Roleplay brasileiro.");
    SendClientMessage(playerid, COLOR_GREY, "Sistema em desenvolvimento.");

    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    return 1;
}

public OnQueryError(errorid, const error[], const callback[], const query[], connId)
{
    printf("[ZK RP] Erro MySQL %d: %s", errorid, error);
    return 1;
}
