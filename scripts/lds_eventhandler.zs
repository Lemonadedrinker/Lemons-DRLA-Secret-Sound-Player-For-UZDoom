class LDS_EventHandler : EventHandler
{
    private int secretCount;
    //private ui int messageTime;
    
    override void WorldLoaded(WorldEvent e)
    {
        secretCount = players[ConsolePlayer].SecretCount;
    }

    // Detects whenever a secret is found
    override void WorldTick()
    {
        if (secretCount == players[ConsolePlayer].SecretCount) return;

        secretCount = players[ConsolePlayer].SecretCount;

        //Console.printf("Secret count: %i", secretCount);
        // A SECRET IS REVEALED!

        // Send to the other players to play the sound
        EventHandler.SendNetworkEvent("LDS_SecretFound");
    }

    override void NetworkProcess(ConsoleEvent event)
    {
        if (event.Name != "LDS_SecretFound") return;

        int randomIndex = random(1, 42);

        String randomString;

        if (randomIndex < 10)
        {
            randomString = "0"..randomIndex;
        }
        else
        {
            randomString = ""..randomIndex;
        }

        float volume = CVar.GetCVar("LDS_Volume", players[ConsolePlayer]).GetFloat();
        float dropoff = CVar.GetCVar("LDS_Dropoff", players[ConsolePlayer]).GetFloat();

        // Set volume to 0 if secret messages are off
        if (!CVar.GetCVar("cl_showsecretmessage", players[ConsolePlayer]).GetBool()) volume = 0;

        players[event.Player].mo.A_StartSound("secret"..randomString, CHAN_AUTO, CHANF_DEFAULT, volume, dropoff * 0.5);
    }
}