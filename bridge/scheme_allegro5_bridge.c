#include <allegro5/allegro.h>
#include <allegro5/allegro_primitives.h>

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdbool.h>
#include <assert.h>

bool
albr_init(void)
{
	int ret;

	ret = al_init();
	if(ret) {
		uint32_t version;
		int major, minor, revision, release;
		version = al_get_allegro_version();

		major    = version >> 24;
		minor    = (version >> 16) & 255;
		revision = (version >> 8) & 255;

		printf("Allegro Version: %d.%d.%d\n", major, minor, revision);

	}
	return ret;
}

void
albr_map_rgba(unsigned char r, unsigned char g, unsigned char b, unsigned char a,
		ALLEGRO_COLOR *col) {
	*col = al_map_rgba(r,g,b,a);
}

void
albr_map_rgba_f(float r, float g, float b, float a, ALLEGRO_COLOR *col) {
	*col = al_map_rgba_f(r,g,b,a);
}

void
albr_unmap_rgba(ALLEGRO_COLOR *col, ALLEGRO_COLOR *ret) {
	unsigned char r,g,b,a;
	al_unmap_rgba(*col, &r, &g, &b, &a);
	ret->r = r;
	ret->g = g;
	ret->b = b;
	ret->a = a;
}

void
albr_unmap_rgba_f(ALLEGRO_COLOR *col, ALLEGRO_COLOR *ret) {
	float r,g,b,a;
	al_unmap_rgba_f(*col, &r, &g, &b, &a);
	ret->r = r;
	ret->g = g;
	ret->b = b;
	ret->a = a;
}

void
albr_clear_to_color(ALLEGRO_COLOR *col)
{
	al_clear_to_color(*col);
}

void
albr_draw_pixel(float x, float y, ALLEGRO_COLOR *col)
{
	al_draw_pixel(x, y, *col);
}

/*******************************************************
 *
 * allegro_primitives addon
 *
 ******************************************************/
void
albr_draw_line(float x1, float y1, float x2, float y2, ALLEGRO_COLOR *color, float thickness)
{
	al_draw_line(x1,y1,x2,y2,*color, thickness);
}

void
albr_draw_triangle(float x1, float y1, float x2, float y2, float x3, float y3, ALLEGRO_COLOR *color, float thickness)
{
	al_draw_triangle(x1,y1,x2,y2,x3,y3,*color,thickness);
}

void
albr_draw_rectangle(float x1, float y1, float x2, float y2, ALLEGRO_COLOR *color, float thickness)
{
	al_draw_rectangle(x1,y1,x2,y2,*color,thickness);
}

void
albr_draw_circle(float cx, float cy, float r, ALLEGRO_COLOR *color, float thickness)
{
	al_draw_circle(cx,cy,r,*color,thickness);
}

void
albr_draw_filled_triangle(float x1, float y1, float x2, float y2, float x3, float y3, ALLEGRO_COLOR *color)
{
	al_draw_filled_triangle(x1,y1,x2,y2,x3,y3,*color);
}

void
albr_draw_filled_rectangle(float x1, float y1, float x2, float y2, ALLEGRO_COLOR *color)
{
	al_draw_filled_rectangle(x1,y1,x2,y2,*color);
}

void
albr_draw_filled_circle(float cx, float cy, float r, ALLEGRO_COLOR *color)
{
	al_draw_filled_circle(cx,cy,r,*color);
}

