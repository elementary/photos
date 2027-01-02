/*
 * SPDX-License-Identifier: LGPL-3.0-or-later
 * SPDX-FileCopyrightText: 2026 elementary, Inc. (https://elementary.io)
 */

class Photos.Widgets.PhotoItem : Granite.Box {
    private unowned PhotoObject photo_obj;

    public PhotoItem (PhotoObject data) {
        Object (
            orientation: VERTICAL,
            child_spacing: Spacing.SINGLE
        );

        photo_obj = data;
    }

    construct {

    }
}
