photos_deps = [
    adw_dep,
    granite_dep,
    gtk_dep,
    photos_core_dep
]

executable(
    meson.project_name(),
    'Application.vala',
    'MainWindow.vala',

    'Views/GridPane.vala',

    config_file,
    dependencies: [
        photos_deps,
    ],
    install: true
)
