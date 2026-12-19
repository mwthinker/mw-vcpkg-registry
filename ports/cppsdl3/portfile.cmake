vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO mwthinker/CppSdl3
    REF c011af5b3462fb1dbe46c741ef9bf3ee88f064ad
    SHA512 8eaac223fd5db12bfaabe64e245f7684eb485fbb2e4c0aca4b08f64b3c5c1e14d4570ff55d900b74f9b6f41bd56d87f251f551b326194a98f3a9a7971d2a1768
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
