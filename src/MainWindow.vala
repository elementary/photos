/*
 * SPDX-License-Identifier: LGPL-3.0-or-later
 * SPDX-FileCopyrightText: 2026 elementary, Inc. (https://elementary.io)
 */

public class Photos.MainWindow : Gtk.ApplicationWindow {
    private Gtk.Paned paned;
    private GLib.ListStore photo_list_store;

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

        var view_select_pane = new Adw.ToolbarView () {
            content = scrolled
        };
        view_select_pane.add_css_class (Granite.STYLE_CLASS_SIDEBAR);
        view_select_pane.add_top_bar (collections_header);

        photo_list_store = new GLib.ListStore (typeof (PhotoObject));

        var grid_pane = new Photos.Views.GridPane (photo_list_store);

        // Build the paned windowr
        paned = new Gtk.Paned (HORIZONTAL) {
            start_child = view_select_pane,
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

        Collection.get_default ().load_pictures_folder (photo_list_store);
    }
}
