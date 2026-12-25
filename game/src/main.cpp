#include "raylib.h"

#include <iostream>
#include <algorithm>

// Window
constexpr auto aspect_ratio  = 4.0 / 3.0;
constexpr int  window_width  = 800;
constexpr int  window_height = std::max(1, int(window_width / aspect_ratio)); 
                            // std::max() ensures window's height can't be zero.
constexpr const char window_title[30] = "Super Mario Bros. in Raylib";
constexpr const char* window_icon_path = "assets/icons/smb-head-big.png";

int main(void) {
    // Window set up
    InitWindow(window_width, window_height, window_title);
    SetWindowIcon(LoadImage(window_icon_path));

    std::cerr << window_width << " x " << window_height << std::endl;

    while (!WindowShouldClose()) {
        BeginDrawing();
            ClearBackground(RAYWHITE);
            DrawText("Congrats! You created your first window!", 190, 200, 20, LIGHTGRAY);
        EndDrawing();
    }

    CloseWindow();

    return 0;
}