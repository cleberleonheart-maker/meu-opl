#ifndef __FAVOURITES_H
#define __FAVOURITES_H

void favInit(void);
void favEnd(void);
int favIsFavourite(const char *path);
int favToggle(const char *path);
int favGetCount(void);

#endif
