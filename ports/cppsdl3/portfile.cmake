vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO mwthinker/CppSdl3
    REF 7699f0d4695627a8ad4f49f5df83ec33c8498f28
    SHA512 dde622ba2053238893813f6c8c1cdc03c75459c274b61e67235e1cf2bd90c25a4b085a0ee4b877ef75c379f020c25e19023fd2ba73c26c8e6d8525e3e8701a2f
    HEAD_REF master
)

vcpkg_cmake_configure(
    SOURCE_PATH ${SOURCE_PATH}
    OPTIONS_RELEASE -DFETCHCONTENT_FULLY_DISCONNECTED=OFF # ImGui is fetched, needs this to be OFF
    OPTIONS_DEBUG -DFETCHCONTENT_FULLY_DISCONNECTED=OFF # ImGui is fetched, needs this to be OFF
)

vcpkg_check_linkage(ONLY_STATIC_LIBRARY) # No export symbols is available in the dll, maybe in the future?

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(
    PACKAGE_NAME CppSdl3
    CONFIG_PATH share/cmake/CppSdl3
)

set(license_dir "${CURRENT_PACKAGES_DIR}/share/doc/CppSdl3")
vcpkg_install_copyright(FILE_LIST
    "${license_dir}/LICENSE.txt"
    "${license_dir}/imgui-license.txt"
)

file(REMOVE_RECURSE
    "${CURRENT_PACKAGES_DIR}/debug/include"
    "${CURRENT_PACKAGES_DIR}/debug/share"
    "${CURRENT_PACKAGES_DIR}/share/doc"
)

file(INSTALL ${CMAKE_CURRENT_LIST_DIR}/usage DESTINATION ${CURRENT_PACKAGES_DIR}/share/${PORT})
