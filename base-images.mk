# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/wordpress-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:1157f2ccc75d53a82cf12a51bc4c0fb21e47fb2dbfd06d4b5b2018d2e2f489fc
BASE_IMAGE_DIGEST_8.2-r26 := sha256:e7dffc78c87ae9aeee802802aa422ca53c16289c7200ab3e98fb9023b7dc068f
BASE_IMAGE_DIGEST_8.3 := sha256:fd014bf9708e2be7f876fdb46a4c8e835d538976591e23b6cba96f980b1bf9b1
BASE_IMAGE_DIGEST_8.3-r26 := sha256:4418bd7ab795a5d2cb01174947502376aec449bbd94eb9e5bd42084782e23fe3
BASE_IMAGE_DIGEST_8.4 := sha256:33c703bddf116e8be93da9999c8aa31d615f5e82129de4d5a45f3c8b780c9ce7
BASE_IMAGE_DIGEST_8.4-r26 := sha256:cfe96216e52a2fd37d741bcd958732e85fe5fd794bd745b9aa20cbb7853f05f5
BASE_IMAGE_DIGEST_8.5 := sha256:8b2e7934ddf57cd18425b5765a8afce33b9ba8eb5c8bbd3e100ec05505866abf
BASE_IMAGE_DIGEST_8.5-r26 := sha256:57a4dde84c993dcc126feb4e8f8c9d9b17eca6f97c17eed083a981f5afc6b9f1

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
