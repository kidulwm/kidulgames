// Cairo + time bindings for the display-manager module (src/dm/c.zig).
#include <cairo/cairo.h>
#include <time.h>

// ── FreeType, hand-declared (the c_luks.h pattern: OPAQUE ONLY) ──────────────
// The house face is loaded from the store BY PATH and verified BY SHA (assets law
// §11.3/§11.5) — asking fontconfig for a family name is what let the host and the
// drive paint two different typefaces for a year. Translating the real freetype
// headers would drag every glyph struct into the bindings for four functions, and
// `cairo_ft_font_face_create_for_ft_face` only ever needs the pointer, so the
// declarations below are deliberately the whole surface we use.
typedef struct FT_LibraryRec_* FT_Library;
typedef struct FT_FaceRec_* FT_Face;

extern int FT_Init_FreeType(FT_Library* alibrary);
extern int FT_New_Face(FT_Library library, const char* filepathname, long face_index, FT_Face* aface);
extern void FT_Done_Face(FT_Face face);
extern cairo_font_face_t* cairo_ft_font_face_create_for_ft_face(FT_Face face, int load_flags);
