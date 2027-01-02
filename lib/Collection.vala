/*
 * SPDX-License-Identifier: LGPL-3.0-or-later
 * SPDX-FileCopyrightText: 2026 elementary, Inc. (https://elementary.io)
 */

public class Photos.Collection : GLib.Object {
    private static Collection? _collection = null;

    private const string load_pictures_folder_query = "SELECT ?path { GRAPH tracker:Pictures { ?photoObj a nmm:Photo ; nie:isStoredAs ?path . FILTER(contains(?path, 'Pictures')) }}";

    private Tracker.Sparql.Connection connection;

    public Collection () {
        try {
            connection = Tracker.Sparql.Connection.bus_new ("org.freedesktop.Tracker3.Miner.Files", null);
        } catch (Error error) {
            critical ("Tracker Error (%s): %s", error.domain.to_string (), error.message);
        }
    }

    ~Collection () {
        if (connection != null) {
            connection.close ();
        }
    }

    public static Collection get_default () {
        if (_collection == null) {
            _collection = new Collection ();
        }

        return _collection;
    }

    public async void load_full_collection (GLib.ListStore list_store) {
        try {
            var stmt = connection.query_statement (load_pictures_folder_query);
            stmt.bind_string ("name", "DSC");

            var cursor = stmt.execute ();

            while (cursor.next () && list_store != null) {
                list_store.append (new PhotoObject(cursor.get_string (0)));

                Idle.add (load_full_collection.callback);
                yield;
            }

            cursor.close ();
        } catch (Error error) {
            critical ("Tracker Error (%s): %s", error.domain.to_string (), error.message);
        }
    }

    public void load_single_picture (string path) {

    }

    public void update_picture_data () {

    }

    public void on_tracker_update () {

    }
}
