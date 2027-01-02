project(
    'io.elementary.photos',
    'vala', 'c',
    version: '9.0.0',
    meson_version: '>= 0.58.0'
)

gnome = import('gnome')
i18n = import('i18n')

add_global_arguments('-DGETTEXT_PACKAGE="@0@"'.format (meson.project_name()), language:'c')

config_data = configuration_data()
config_data.set('version', meson.project_version())
config_data.set('app_name', meson.project_name())
config_data.set('gettext_package', meson.project_name())
config_data.set('locale_dir', join_paths(get_option('prefix'), get_option('localedir')))

config_file = configure_file(
    input: 'Config.vala.in',
    output: '@BASENAME@',
    configuration: config_data
)

adw_dep = dependency('libadwaita-1')
granite_dep = dependency('granite-7')
gtk_dep = dependency('gtk4')
tsparql_dep = dependency('tracker-sparql-3.0')

gnome.post_install(glib_compile_schemas: true)

subdir('lib')
subdir('src')
subdir('data')
