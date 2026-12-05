/*
  Favourites list for "Meu OPL".

  The list is stored in a plain text file ("favourites.cfg") placed next to the
  OPL configuration file, with one game path per line.
*/

#include "include/opl.h"
#include "include/favourites.h"
#include "include/util.h"
#include "include/ioman.h"
#include "include/config.h"

#define FAV_MAX_ENTRIES 1024
#define FAV_PATH_LEN    256

static char *favEntries[FAV_MAX_ENTRIES];
static int favEntryCount = 0;

static void favClear(void)
{
    for (int i = 0; i < favEntryCount; i++) {
        if (favEntries[i]) {
            free(favEntries[i]);
            favEntries[i] = NULL;
        }
    }
    favEntryCount = 0;
}

static void favGetPath(char *path, int length)
{
    config_set_t *configOPL = configGetByType(CONFIG_OPL);

    path[0] = '\0';

    if (!configOPL || !configOPL->filename)
        return;

    strncpy(path, configOPL->filename, length - 1);
    path[length - 1] = '\0';

    char *lastSlash = strrchr(path, '/');
    if (lastSlash)
        *(lastSlash + 1) = '\0';
    else
        path[0] = '\0';

    strncat(path, "favourites.cfg", length - strlen(path) - 1);
}

static void favSave(void)
{
    char path[FAV_PATH_LEN];

    favGetPath(path, sizeof(path));
    if (!path[0])
        return;

    file_buffer_t *fileBuffer = openFileBuffer(path, O_WRONLY | O_CREAT | O_TRUNC, 0, 1024);
    if (!fileBuffer)
        return;

    for (int i = 0; i < favEntryCount; i++) {
        if (!favEntries[i])
            continue;
        writeFileBuffer(fileBuffer, favEntries[i], strlen(favEntries[i]));
        writeFileBuffer(fileBuffer, "\n", 1);
    }

    closeFileBuffer(fileBuffer);
}

void favInit(void)
{
    char path[FAV_PATH_LEN];

    favClear();

    favGetPath(path, sizeof(path));
    if (!path[0])
        return;

    file_buffer_t *fileBuffer = openFileBuffer(path, O_RDONLY, 1, 512);
    if (!fileBuffer)
        return;

    char *line = NULL;
    while (favEntryCount < FAV_MAX_ENTRIES && readFileBuffer(fileBuffer, &line)) {
        if (line && *line) {
            int length = strlen(line) + 1;
            char *entry = (char *)malloc(length);
            if (entry) {
                memcpy(entry, line, length);
                favEntries[favEntryCount++] = entry;
            }
            free(line);
        }
        line = NULL;
    }

    closeFileBuffer(fileBuffer);
}

void favEnd(void)
{
    favClear();
}

int favGetCount(void)
{
    return favEntryCount;
}

int favIsFavourite(const char *path)
{
    if (!path || !*path)
        return 0;

    for (int i = 0; i < favEntryCount; i++) {
        if (favEntries[i] && strcmp(favEntries[i], path) == 0)
            return 1;
    }

    return 0;
}

int favToggle(const char *path)
{
    if (!path || !*path)
        return 0;

    for (int i = 0; i < favEntryCount; i++) {
        if (favEntries[i] && strcmp(favEntries[i], path) == 0) {
            free(favEntries[i]);
            for (int j = i; j < favEntryCount - 1; j++)
                favEntries[j] = favEntries[j + 1];
            favEntries[--favEntryCount] = NULL;
            favSave();
            return 0;
        }
    }

    if (favEntryCount >= FAV_MAX_ENTRIES)
        return 0;

    int length = strlen(path) + 1;
    char *entry = (char *)malloc(length);
    if (!entry)
        return 0;

    memcpy(entry, path, length);
    favEntries[favEntryCount++] = entry;

    favSave();

    return 1;
}
