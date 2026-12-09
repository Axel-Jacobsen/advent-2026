#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

const char *CYCLE = "roygbv";

const char *get_test_input(void) { return "roygbvroygbvroygbv"; }

const char *get_input(void) {
  FILE *f = fopen("inputs/day2.txt", "r");
  char *line = NULL;
  size_t len = 0;
  ssize_t nread;

  nread = getline(&line, &len, f);

  if (nread == -1) {
    fprintf(stderr, "Invalid input file");
    exit(1);
  }
  if (line[nread - 1] == '\n') {
    line[nread - 1] = '\0';
  }

  return line;
}

int distance_to(char c, int starting_index) {
  const int period = strlen(CYCLE);

  // starting point in the repeating string
  int current_index = starting_index % period;

  // index of the target
  const int c_index = strchr(CYCLE, c) - CYCLE;

  if (current_index < c_index) {
    // c is after the current index in the cycle
    return c_index - current_index;
  } else {
    // c is before the current index in the cycle, so add the remaining.
    return period - current_index + c_index;
  }
}

int part1(const char *inp) {
  int current_index = 0;
  for (int i = 0; i < strlen(inp); i++) {
    current_index += distance_to(inp[i], current_index);
  }
  return current_index;
}

// Frequencies of letters in inp
// invariant: sum(counts) == len(inp)
int *code_counts(const char *inp) {
  int *counts = calloc(strlen(CYCLE), sizeof(int));
  for (int i = 0; i < strlen(inp); i++) {
    // inefficient to strchr each time, but fine.
    const int c_index = strchr(CYCLE, inp[i]) - CYCLE;
    counts[c_index] += 1;
  }
  return counts;
}

// Greedy.
int part2(const char *inp) {
  int current_index = 0;
  int *counts = code_counts(inp);

  // for entire length of the code
  for (int i = 0; i < strlen(inp); i++) {
    // Find max jump
    int max_distance = 0;
    int chosen_letter_idx = -1;
    for (int j = 0; j < strlen(CYCLE); j++) {
      if (counts[j]) {
        int distance_for_j = distance_to(CYCLE[j], current_index);
        if (distance_for_j > max_distance) {
          max_distance = distance_for_j;
          chosen_letter_idx = j;
        }
      }
    }

    // Add it and use the letter once
    counts[chosen_letter_idx] -= 1;
    current_index += max_distance;
  }

  return current_index;
}

int main(int argc, char **argv) {
  const char *inp;
  if (argc > 1) {
    inp = get_test_input();
  } else {
    inp = get_input();
  }

  int part1_result = part1(inp);
  printf("%d\n", part1_result);

  int part2_result = part2(inp);
  printf("%d\n", part2_result);

  return 0;
}
