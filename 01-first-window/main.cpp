#include "raylib.h"

int main()
{
    InitWindow(1280, 720, "01 - First window");
    SetTargetFPS(60);

    while (!WindowShouldClose())
    {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawCircleV(GetMousePosition(), 40.0f, ORANGE);
        EndDrawing();
    }

    CloseWindow();
    return 0;
}
