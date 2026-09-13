/*
 * SPDX-License-Identifier: LGPL-3.0-or-later
 * SPDX-FileCopyrightText: 2026 elementary, Inc. (https://elementary.io)
 */

public class Photos.MainWindow : Gtk.ApplicationWindow {
    private Gtk.Paned paned;
    private GLib.ListStore photo_list_store;
    private Tracker.Sparql.Connection tracker_connection;

    ~MainWindow () {
        if (tracker_connection != null) {
            tracker_connection.close ();
        }
    }

    construct {
        var start_window_controls = new Gtk.WindowControls (Gtk.PackType.START);

        var collections_header = new Gtk.HeaderBar () {
            show_title_buttons = false,
            title_widget = new Gtk.Label ("")
        };
        collections_header.add_css_class (Granite.STYLE_CLASS_DEFAULT_DECORATION);
        collections_header.pack_start (start_window_controls);

        var collection_listbox = new Gtk.ListBox () {
            hexpand = true,
            vexpand = true
        };

        var scrolled = new Gtk.ScrolledWindow () {
            child = collection_listbox
        };

        var collection_pane = new Adw.ToolbarView () {
            content = scrolled
        };
        collection_pane.add_css_class (Granite.STYLE_CLASS_SIDEBAR);
        collection_pane.add_top_bar (collections_header);

        photo_list_store = new GLib.ListStore (typeof (PhotoObject));

        var grid_pane = new Photos.GridPane (photo_list_store);

        // Build the paned window
        paned = new Gtk.Paned (HORIZONTAL) {
            start_child = collection_pane,
            end_child = grid_pane
        };

        child = paned;

        // We need to hide the title area for the split headerbar
        var null_title = new Gtk.Grid () {
            visible = false
        };
        set_titlebar (null_title);

        var settings = new Settings ("io.elementary.photos");
        settings.bind ("pane-position", paned, "position", SettingsBindFlags.DEFAULT);

        try {
            tracker_connection = Tracker.Sparql.Connection.bus_new ("org.freedesktop.Tracker3.Miner.Files", null);
            string query = "SELECT ?path { GRAPH tracker:Pictures { ?photoObj a nmm:Photo ; nie:isStoredAs ?path . FILTER(contains(?path, 'Pictures')) }}";
            var stmt = tracker_connection.query_statement (query);
            stmt.bind_string ("name", "DSC");

            int i = 0;
            var cursor = stmt.execute ();
            while (cursor.next () && i <= 1) {
                photo_list_store.append (new PhotoObject(cursor.get_string (0)));
            }
        } catch (Error error) {
            critical ("Tracker Error (%s): %s", error.domain.to_string (), error.message);
        }
    }
}

public class Photos.PhotoObject : Object {
    public string path { get; private set; }

    public PhotoObject (string path) {
        this.path = path;
    }
}
