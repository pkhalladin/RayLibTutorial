#include "raylib.h"
#include <algorithm>
#include <iterator>

// Keeps one axis of the box inside the window. Returns true when it bounced.
bool Bounce(float& position, float& speed, float size, float limit)
{
    if (position >= 0 && position + size <= limit) return false;
    speed = -speed;
    position = std::clamp(position, 0.0f, limit - size);
    return true;
}

int main()
{
    const int screenWidth = 1280;
    const int screenHeight = 720;
    InitWindow(screenWidth, screenHeight, "01 - First window");
    SetTargetFPS(60);

    Rectangle box = { 560, 280, 160, 90 };
    Vector2 speed = { 240, 240 };   // pixels per second
    const Color colors[] = { ORANGE, SKYBLUE, LIME, PINK, GOLD, VIOLET };
    size_t colorIndex = 0;

    while (!WindowShouldClose())
    {
        // update
        box.x += speed.x * GetFrameTime();
        box.y += speed.y * GetFrameTime();
        bool hitX = Bounce(box.x, speed.x, box.width, screenWidth);
        bool hitY = Bounce(box.y, speed.y, box.height, screenHeight);
        if (hitX || hitY) colorIndex = (colorIndex + 1) % std::size(colors);

        // draw
        BeginDrawing();
        ClearBackground(BLACK);
        DrawRectangleRec(box, colors[colorIndex]);
        EndDrawing();
    }

    CloseWindow();
    return 0;
}
