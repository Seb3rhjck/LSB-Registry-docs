# ERRATA-0003

Status: DRAFT (pending review)
Canonical language: English
Scope: corrections to LSB-RE-20260206-0001-AST-SPEC (REV1) and LSB-RE-20260217-0002-AST-SPEC (REV2).
Original documents are not modified. Corrections are applied in REV3.

## Registry-level

1. REV2 declares "Canonical-Lang: en", but no English version exists. REV2 is non-canonical until translated.
2. REV2 declares SHA3-256. The registry uses SHA-256 (sha256sum). Adopted: SHA-256.
3. Hash-Value and Prev-Hash fields inside documents are placeholders. Hashes are kept in audit/CHAIN.tsv, not in the documents.
4. LSB-RE-20260206-0002-AST-SPEC.md is a draft or expansion of REV1. It has the same ID family as REV2 (0002), which creates ambiguity. It is kept under drafts/ with status DRAFT.
5. The *_hash.txt metadata files do not contain hash values. They list an ID only. They are not part of the chain.
6. The README states that commits are GPG-signed. This is not verified. Remove the claim unless `git log --show-signature` confirms it.

## Technical (REV1 and REV2)

7. REV1 section 5: Angle example "45.5 deg -> 0x00011C3" has seven hex digits and does not fit 24 bits.
8. REV1 section 5: Length example "16px -> 0x010010" does not match the stated [val:20][unit:4] layout.
9. REV1 section 10 and REV2 section 10: type bytes shown as 12, 22, 30 do not match the type|variant encoding (LAYER 0x10, RULE 0x20 | variant, LOOP 0x30).
10. REV2 section 10: node_count=7 is wrong. The compiled mandala has 9 nodes (header bytes 4c 53 42 01 09 00).
11. REV2 section 10: the color node is shown as "22 21 01 FF 00 00". The actual encoding is "21 01 00 FF 00 00": type|variant 0x21, name_id 1 (little-endian), value 0x0000FF (R4).
12. REV2 section 8: LEX_MAP_SIZE is 78. The generator produces 73 unique lexemes.
13. REV2 section 3.2 (BUG-002): the source buffer parameter was removed in the implementation. The parser works on tokens only.

## Pending (not errata; requires decisions)

14. Angle, Length and Percent encodings must be defined in REV3.
15. Variant codes for rule types must be fixed in REV3.
16. License sections 5, 3.1, 7, 8 and 11 require legal review before any commercial license is offered.

## Historical records

18. The bindings and chain JSON files under bindings/ and audit/ are provenance records from the previous repository (see audit/PROVENANCE.tsv). They describe a past state and are not the current status of the compiler. Their component counts and claims must not be read as current.
