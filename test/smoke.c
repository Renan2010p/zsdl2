#include <SDL.h>
#include <stdio.h>

int
main(int argc, char **argv)
{
    SDL_version compiled;
    SDL_version linked;

    (void)argc;
    (void)argv;

    SDL_VERSION(&compiled);
    SDL_GetVersion(&linked);

    printf("SDL compiled: %u.%u.%u\n", compiled.major, compiled.minor, compiled.patch);
    printf("SDL linked:   %u.%u.%u\n", linked.major, linked.minor, linked.patch);

    if (SDL_Init(SDL_INIT_VIDEO) != 0) {
        fprintf(stderr, "SDL_Init failed: %s\n", SDL_GetError());
        return 1;
    }
    printf("SDL_Init(VIDEO) ok\n");
    SDL_Quit();
    return 0;
}
