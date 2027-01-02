photos_core_name = 'photos-core'

photos_core_deps = [
    tsparql_dep
]

photos_core_files = files(
    'Collection.vala',
    'PhotoObject.vala',
)

photos_core_library = shared_library(
    photos_core_name,
    photos_core_files,
    dependencies: [photos_core_deps],
    install: true,
    install_dir: [true, join_paths(get_option('prefix'), get_option('includedir'), photos_core_name), true],
    version: meson.project_version(),
)

photos_core_dep = declare_dependency(
    link_with: photos_core_library,
    include_directories: include_directories('.'),
    dependencies : [ photos_core_deps ],
)
