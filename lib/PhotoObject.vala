/*
 * SPDX-License-Identifier: LGPL-3.0-or-later
 * SPDX-FileCopyrightText: 2026 elementary, Inc. (https://elementary.io)
 */

public class Photos.PhotoObject : Object {
    public string path { get; construct; }

    public PhotoObject (string path) {
        Object(
            path: path
        );
    }
}
