state("SneakThief01", "Legacy")
{
    uint mnchek: 0x101EE68, 0x0, 0x230, 0x14, 0xAC8;
    uint lngchek: 0x1023B40, 0x8, 0x58;
    uint lvlnd11111: 0x1022708, 0xC4, 0x78, 0x50, 0xF0, 0x10, 0x20, 0xA6C;
    uint mnycunt: 0x102FFE0, 0x10, 0x4, 0x24, 0x8, 0xC, 0xC, 0x24;
    uint lvlonecount: 0x1064160, 0x20, 0x0, 0x14, 0x1EC, 0xB34;
    uint lvlnd22222: 0x1037CE8, 0x50, 0xD4, 0xC, 0x18, 0x38, 0x474;
    uint mnchek22222: 0x101FDDC;
    float timrcount: 0x0FD3828, 0x78, 0xF8, 0x490;
}

state("SneakThief01", "v1.0")
{
    uint mnchek: "UnityPlayer.dll", 0x1A58E88, 0x820, 0x588, 0xF0, 0xE8, 0x18, 0x858, 0x114;
    uint lngchek: "GameAssembly.dll", 0x2082508, 0x210, 0x618, 0x8C;
    uint lvlndnzr: "GameAssembly.dll", 0x2079B38, 0xC48, 0x108, 0x20, 0x2D0, 0x98, 0x668, 0x61C;
}

init
{
    int fileSize = modules.First().ModuleMemorySize;
    if (fileSize == 0x11B8000)
    {
        version = "Legacy";
    }
    if (fileSize == 0xA5000)
    {
        version = "v1.0";
    }

}

start
{
    if (current.lngchek == 0 && old.lngchek > 0 && current.mnchek != 0)
    {
        return true;
    }
}

split
{
    if (current.lvlnd22222 > 0 && old.lvlnd22222 == 0 && current.timrcount > 10.0)
    {
        return true;
    }
    if (current.lvlnd11111 > 0 && old.lvlnd11111 == 0 && current.timrcount > 10.0)
    {
        return true;
    }
    if (current.lvlnd22222 > 0 && old.lvlnd22222 == 0 && current.lvlonecount > 0)
    {
        return true;
    }
    if (current.lvlndnzr > 0 && old.lvlndnzr == 0)
    {
        return true;
    }
}

onSplit
{
    return false;
}

isLoading
{
    if (current.lngchek > 0 && old.lngchek == 0)
    {
        return true;
    }
    if (current.lngchek == 0 && old.lngchek > 0)
    {
        return false;
    }
    if (current.mnchek == 0)
    {
        return true;
    }
}

reset
{
    if (timer.CurrentSplitIndex == 0 && current.lngchek == 0 && old.lngchek > 0 && current.mnchek == 0)
    {
        return true;
    }
}
