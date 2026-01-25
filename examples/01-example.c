#define AGNES_IMPLEMENTATION
#include <agnes.h>


int main() {
  char game_data[1024 * 512]; // Placeholder for game data
  size_t game_data_size = sizeof(game_data);
  agnes_t *agnes = agnes_make();
  agnes_load_ines_data(agnes, game_data, game_data_size);
  while (true) {
    agnes_input_t input;
    // get_input(&input);
    agnes_set_input(agnes, &input, NULL);
    agnes_next_frame(agnes);
    for (int y = 0; y < AGNES_SCREEN_HEIGHT; y++) {
      for (int x = 0; x < AGNES_SCREEN_WIDTH; x++) {
        agnes_color_t c = agnes_get_screen_pixel(agnes, x, y);
        // display_pixel(x, y, c);
      }
    }
  }
  agnes_destroy(agnes);
}
