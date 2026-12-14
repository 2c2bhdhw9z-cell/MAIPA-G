#include <gtk/gtk.h>

// Swift cannot call g_signal_connect directly (G_CALLBACK is a cast macro), so these small typed
// wrappers do it. Each is a plain C function that Swift can call.
typedef void (*maipag_activate_fn)(GtkApplication *app, gpointer data);

static inline gulong maipag_on_activate(GtkApplication *app, maipag_activate_fn fn, gpointer data) {
    return g_signal_connect(app, "activate", G_CALLBACK(fn), data);
}

static inline GApplication *maipag_as_application(GtkApplication *app) {
    return G_APPLICATION(app);
}

static inline GtkWindow *maipag_as_window(GtkWidget *widget) {
    return GTK_WINDOW(widget);
}
