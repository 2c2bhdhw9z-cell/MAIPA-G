import CGtk
import Glibc

// Step 1 of the Desktop plan: GTK 4 opens one empty window. The MAIPA-G screens come next.

let openWindow: maipag_activate_fn = { app, _ in
    let widget = gtk_application_window_new(app)
    let window = maipag_as_window(widget)
    gtk_window_set_title(window, "MAIPA-G")
    gtk_window_set_default_size(window, 1000, 700)
    gtk_window_present(window)
}

let application = gtk_application_new("dev.maipag.desktop", GApplicationFlags(rawValue: 0))
maipag_on_activate(application, openWindow, nil)
let status = g_application_run(maipag_as_application(application), 0, nil)
exit(status)
