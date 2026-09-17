/*
 * SPDX-License-Identifier: LGPL-3.0-or-later
 * SPDX-FileCopyrightText: 2026 elementary, Inc. (https://elementary.io)
 */

public class Photos.PhotoObject : Object {
    public string path { get; private set; }

    public PhotoObject (string path) {
        this.path = path;
    }
}
