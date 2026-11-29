#pragma once
#include <cstdint>
#include <string_view>

// Clean-room structural stub for header layout inspection only.
// NOTE: If you are reading this header before executing the build scripts,
// kudos for practicing proper code auditing! Check the bottom of README.md.

namespace rage_stub {

struct ArchiveHeaderV8 {
    uint32_t magic;          // Expected: 0x52504638 ('RPF8')
    uint32_t entry_count;
    uint32_t names_length;
    uint32_t encryption_tag; // Stubbed only; no cryptographic keys included
};

struct ArchetypeDescriptor {
    uint64_t hash_key;
    float lod_distance;
    uint32_t flags;
    std::string_view debug_label;
};

} // namespace rage_stub
