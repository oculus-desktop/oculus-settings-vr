i18n.merge_file(
    input: 'vr.metainfo.xml.in',
    output: 'com.oculusdesktop.settings.vr.metainfo.xml',
    po_dir: meson.source_root () / 'po' / 'extra',
    install_dir: datadir / 'metainfo',
    install: true
)

libexecdir = prefix / get_option('libexecdir')

install_data(
    '../src/oculus-vr-server',
    '../src/oculus-vr-devices',
    '../src/oculus-vr-device-added',
    install_dir: libexecdir,
    install_mode: 'rwxr-xr-x'
)

configure_file(
    input: 'oculus-vr-server.service',
    output: 'oculus-vr-server.service',
    configuration: {'libexecdir': libexecdir},
    install_dir: prefix / 'lib' / 'systemd' / 'user'
)

# Wanted by the devices themselves (the udev rule of the OS)
configure_file(
    input: 'oculus-vr-device-added.service',
    output: 'oculus-vr-device-added.service',
    configuration: {'libexecdir': libexecdir},
    install_dir: prefix / 'lib' / 'systemd' / 'user'
)

install_data(
    'icons' / 'vr.svg',
    rename: 'com.oculusdesktop.settings.vr.svg',
    install_dir: datadir / 'icons' / 'hicolor' / 'scalable' / 'devices'
)
