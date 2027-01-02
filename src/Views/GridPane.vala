/*
 * SPDX-License-Identifier: LGPL-3.0-or-later
 * SPDX-FileCopyrightText: 2026 elementary, Inc. (https://elementary.io)
 */

public class Photos.Views.GridPane : Granite.Box {
    private Gtk.Stack stack;

    public GLib.ListModel list_model { get; construct; }

    public GridPane (GLib.ListModel list_model) {
        Object (
            list_model: list_model,
            orientation: Gtk.Orientation.VERTICAL,
            child_spacing: Spacing.SINGLE
        );
    }

    construct {
        var placeholder = new Granite.Placeholder (_("No Photos in your collection")) {
            description = _("Add photos to your Pictures folder to view and organize them here"),
            icon = new ThemedIcon ("camera-photo")
        };

        var item_factory = new Gtk.SignalListItemFactory ();
        item_factory.setup.connect (setup_factory);
        item_factory.bind.connect (bind_factory);
        item_factory.unbind.connect (unbind_factory);
        var photo_grid = new Gtk.GridView (new Gtk.MultiSelection (list_model), item_factory);

        var grid_scrolled = new Gtk.ScrolledWindow () {
            child = photo_grid,
            propagate_natural_height = true
        };

        stack = new Gtk.Stack ();
        stack.add_named (placeholder, "placeholder");
        stack.add_named (grid_scrolled, "grid");

        var header = new Gtk.HeaderBar () {
            show_title_buttons = false,
            title_widget = new Gtk.Label ("")
        };
        header.add_css_class (Granite.STYLE_CLASS_FLAT);
        header.pack_end (new Gtk.WindowControls (Gtk.PackType.END));

        add_css_class (Granite.STYLE_CLASS_VIEW);
        append (header);
        append (stack);

        list_model.items_changed.connect (on_items_changed);
        on_items_changed ();
    }

    private void setup_factory (Object item) {
        var photo_item = new Gtk.Label ("");
        ((Gtk.ListItem) item).child = photo_item;
    }

    private void bind_factory (Object item) {
        var list_item = (Gtk.ListItem) item;

        var label = (Gtk.Label) list_item.child;
        label.set_text (((PhotoObject) list_item.item).path);
    }

    private void unbind_factory (Object item) {
        var list_item = (Gtk.ListItem) item;

        var label = (Gtk.Label) list_item.child;
        label.set_text ("");
    }

    private void on_items_changed () {
        if (list_model.get_n_items () == 0) {
            stack.visible_child_name = "placeholder";
        } else {
            stack.visible_child_name = "grid";
        }
    }
}
